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
#include "task_store.hpp"
#ifndef _WIN32
#include <cstdio>
#endif

namespace fs=std::filesystem;
namespace {
using task_manager::TaskStore;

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
