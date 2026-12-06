#include <algorithm>
#include <charconv>
#include <cerrno>
#include <chrono>
#include <cstdlib>
#include <cwchar>
#include <filesystem>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <climits>
#include <limits>
#include <sstream>
#include <stdexcept>
#include <string>
#include <vector>
#include "../../common/console_utf8.hpp"
#ifndef _WIN32
#include <cstdio>
#endif

namespace fs=std::filesystem;
namespace {
constexpr std::size_t max_title_bytes=240,max_db_bytes=10*1024*1024,max_tasks=10000,max_line_bytes=4096,max_log_bytes=1024*1024;
struct Task { unsigned long long id; bool done; std::string title; };

void replace_file(const fs::path& temp,const fs::path& target){
#ifdef _WIN32
    if(!MoveFileExW(temp.c_str(),target.c_str(),MOVEFILE_REPLACE_EXISTING|MOVEFILE_WRITE_THROUGH))throw std::system_error(static_cast<int>(GetLastError()),std::system_category(),"replace database");
#else
    if(std::rename(temp.c_str(),target.c_str())!=0)throw std::system_error(errno,std::generic_category(),"replace database");
#endif
}
class TaskStore {
public:
    explicit TaskStore(fs::path db):db_(std::move(db)),log_(db_){log_+=".log";load();}
    const std::vector<Task>& tasks()const{return tasks_;}
    unsigned long long add(std::string title){
        if(title.empty()||title.size()>max_title_bytes)throw std::invalid_argument("标题必须为 1 至 240 字节");
        if(title.find_first_of("\r\n\0",0,3)!=std::string::npos)throw std::invalid_argument("标题不能包含换行或 NUL 字符");
        if(tasks_.size()>=max_tasks)throw std::length_error("任务数量达到上限");
        if(next_id_==std::numeric_limits<unsigned long long>::max())throw std::length_error("任务 ID 达到上限");
        const auto id=next_id_++;tasks_.push_back({id,false,std::move(title)});save();log("add",id);return id;
    }
    void mark_done(unsigned long long id){auto& t=by_id(id);t.done=true;save();log("done",id);}
    void remove(unsigned long long id){auto it=std::find_if(tasks_.begin(),tasks_.end(),[&](const Task&t){return t.id==id;});if(it==tasks_.end())throw std::invalid_argument("未找到该任务");tasks_.erase(it);save();log("remove",id);}
private:
    Task& by_id(unsigned long long id){auto it=std::find_if(tasks_.begin(),tasks_.end(),[&](const Task&t){return t.id==id;});if(it==tasks_.end())throw std::invalid_argument("未找到该任务");return *it;}
    void load(){
        std::error_code ec;if(fs::exists(db_,ec)&&!ec){const auto size=fs::file_size(db_,ec);if(ec||size>max_db_bytes)throw std::runtime_error("数据库文件超出大小限制或无法读取");}
        std::ifstream in(db_,std::ios::binary);if(!in){if(!fs::exists(db_))return;throw std::runtime_error("无法打开数据库");}
        std::string line;while(std::getline(in,line)){if(line.size()>max_line_bytes||tasks_.size()>=max_tasks)throw std::runtime_error("数据库行或记录数超限");
            std::istringstream row(line);Task t{};int done=0;if(!(row>>t.id>>done>>std::quoted(t.title))||done<0||done>1||t.id==0||t.title.empty()||t.title.size()>max_title_bytes)throw std::runtime_error("数据库格式损坏");
            row>>std::ws;if(!row.eof())throw std::runtime_error("数据库存在额外字段");
            if(t.id==std::numeric_limits<unsigned long long>::max())throw std::runtime_error("数据库 ID 超出范围");
            if(std::any_of(tasks_.begin(),tasks_.end(),[&](const Task& old){return old.id==t.id;}))throw std::runtime_error("数据库 ID 重复");
            t.done=done!=0;next_id_=std::max(next_id_,t.id+1);tasks_.push_back(std::move(t));
        }
        if(in.bad())throw std::runtime_error("读取数据库失败");
    }
    void save()const{
        fs::path temp=db_;temp+=".tmp";std::ofstream out(temp,std::ios::binary|std::ios::trunc);if(!out)throw std::runtime_error("无法创建临时数据库");
        for(const auto&t:tasks_)out<<t.id<<' '<<(t.done?1:0)<<' '<<std::quoted(t.title)<<'\n';
        out.flush();if(!out)throw std::runtime_error("写入临时数据库失败");out.close();if(!out)throw std::runtime_error("关闭临时数据库失败");replace_file(temp,db_);
    }
    void log(const char* action,unsigned long long id)const{
        std::error_code ec;auto size=fs::file_size(log_,ec);
        if(!ec&&size>max_log_bytes){fs::path rotated=log_;rotated+=".1";fs::remove(rotated,ec);ec.clear();fs::rename(log_,rotated,ec);}
        std::ofstream out(log_,std::ios::app);if(out)out<<action<<" id="<<id<<'\n';
    }
    fs::path db_,log_;std::vector<Task>tasks_;unsigned long long next_id_=1;
};

unsigned long long parse_id(const std::string& text){unsigned long long id=0;auto r=std::from_chars(text.data(),text.data()+text.size(),id);if(r.ec!=std::errc{}||r.ptr!=text.data()+text.size()||id==0)throw std::invalid_argument("ID 必须是正整数");return id;}
fs::path environment_database_path(){
#ifdef _WIN32
    const DWORD required=GetEnvironmentVariableW(L"TASKS_DB",nullptr,0);
    if(required==0)return{};
    std::wstring value(required,L'\0');
    const DWORD written=GetEnvironmentVariableW(L"TASKS_DB",value.data(),required);
    if(written==0||written>=required)return{};
    value.resize(written);
    return fs::path(value);
#else
    const char* value=std::getenv("TASKS_DB");
    return value&&*value?fs::path(value):fs::path{};
#endif
}
std::string join_args(int argc,char**argv,int first){std::string s;for(int i=first;i<argc;++i){if(!s.empty())s+=' ';s+=argv[i];}return s;}
void usage(){std::cout<<"task_manager [--db PATH] add <标题> | list | done <ID> | remove <ID>\n";}
int self_test(){const auto stamp=std::chrono::steady_clock::now().time_since_epoch().count();const auto dir=fs::temp_directory_path()/("cpp_task_manager_test_"+std::to_string(stamp));std::error_code ec;fs::create_directories(dir);const auto db=dir/"tasks.db";
    {TaskStore s(db);auto id=s.add("复习 C++ \"RAII\"");if(id!=1||s.tasks().size()!=1)throw std::runtime_error("add self-test");s.mark_done(id);}
    {TaskStore s(db);if(s.tasks().size()!=1||!s.tasks()[0].done||s.tasks()[0].title!="复习 C++ \"RAII\"")throw std::runtime_error("persistence self-test");s.remove(1);if(!s.tasks().empty())throw std::runtime_error("remove self-test");}
    bool bad_title=false;try{TaskStore s(db);(void)s.add("bad\nrow");}catch(const std::invalid_argument&){bad_title=true;}if(!bad_title)throw std::runtime_error("newline title must be rejected");
    {std::ofstream bad(db);bad<<"corrupt row\n";}bool rejected=false;try{TaskStore bad(db);}catch(const std::runtime_error&){rejected=true;}if(!rejected)throw std::runtime_error("corrupt input must be rejected");fs::remove_all(dir,ec);
    std::cout<<"任务管理器自测通过：增删改、重启持久化、引号标题、损坏输入拒绝。\n";return 0;}
}
fs::path path_from_utf8(const std::string& value);
int run_task_manager(int argc,char**argv){
try{
    if(argc==2&&std::string(argv[1])=="--self-test")return self_test();
    if(argc<2){usage();return 2;}
    int base=1;fs::path db="tasks.db";if(std::string(argv[1])=="--db"){if(argc<4){usage();return 2;}db=path_from_utf8(argv[2]);base=3;}else{auto env=environment_database_path();if(!env.empty())db=std::move(env);}
    TaskStore store(db);const std::string command=argv[base];
    if(command=="add"){auto title=join_args(argc,argv,base+1);auto id=store.add(std::move(title));std::cout<<"已添加任务 "<<id<<'\n';}
    else if(command=="list"){for(const auto&t:store.tasks())std::cout<<t.id<<" ["<<(t.done?'x':' ')<<"] "<<t.title<<'\n';if(store.tasks().empty())std::cout<<"暂无任务\n";}
    else if(command=="done"&&argc>base+1){auto id=parse_id(argv[base+1]);store.mark_done(id);std::cout<<"已完成 "<<id<<'\n';}
    else if(command=="remove"&&argc>base+1){auto id=parse_id(argv[base+1]);store.remove(id);std::cout<<"已删除 "<<id<<'\n';}
    else{usage();return 2;}return 0;
}catch(const std::exception&e){std::cerr<<"错误: "<<e.what()<<'\n';return 1;}}

#ifdef _WIN32
std::string wide_to_utf8(const wchar_t* value){
    if(value==nullptr||*value==L'\0')return{};
    const int length=static_cast<int>(std::wcslen(value));
    const int size=WideCharToMultiByte(CP_UTF8,WC_ERR_INVALID_CHARS,value,length,nullptr,0,nullptr,nullptr);
    if(size<=0)throw std::runtime_error("命令行参数不是有效的 Unicode 文本");
    std::string result(static_cast<std::size_t>(size),'\0');
    if(WideCharToMultiByte(CP_UTF8,WC_ERR_INVALID_CHARS,value,length,result.data(),size,nullptr,nullptr)!=size)
        throw std::runtime_error("命令行参数 UTF-8 转换失败");
    return result;
}

fs::path path_from_utf8(const std::string& value){
    if(value.empty())return{};
    if(value.size()>static_cast<std::size_t>(INT_MAX))throw std::length_error("数据库路径过长");
    const int length=static_cast<int>(value.size());
    const int size=MultiByteToWideChar(CP_UTF8,MB_ERR_INVALID_CHARS,value.data(),length,nullptr,0);
    if(size<=0)throw std::invalid_argument("数据库路径不是有效的 UTF-8");
    std::wstring result(static_cast<std::size_t>(size),L'\0');
    if(MultiByteToWideChar(CP_UTF8,MB_ERR_INVALID_CHARS,value.data(),length,result.data(),size)!=size)
        throw std::invalid_argument("数据库路径 UTF-8 转换失败");
    return fs::path(result);
}

int wmain(int argc,wchar_t**wide_argv){
    console_utf8::configure();
    try{
        std::vector<std::string> storage;
        storage.reserve(static_cast<std::size_t>(argc));
        for(int i=0;i<argc;++i)storage.push_back(wide_to_utf8(wide_argv[i]));
        std::vector<char*> argv;
        argv.reserve(storage.size());
        for(auto&arg:storage)argv.push_back(arg.data());
        return run_task_manager(argc,argv.data());
    }catch(const std::exception&e){std::cerr<<"错误: "<<e.what()<<'\n';return 1;}
}
#else
fs::path path_from_utf8(const std::string& value){return fs::path(value);}
int main(int argc,char**argv){console_utf8::configure();return run_task_manager(argc,argv);}
#endif
