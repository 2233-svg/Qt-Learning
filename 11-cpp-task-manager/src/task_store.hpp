#pragma once

#include "../../common/console_utf8.hpp"

#include <algorithm>
#include <cerrno>
#include <cstdio>
#include <filesystem>
#include <fstream>
#include <iomanip>
#include <limits>
#include <sstream>
#include <stdexcept>
#include <string>
#include <system_error>
#include <utility>
#include <vector>

namespace task_manager {
namespace fs = std::filesystem;
inline constexpr std::size_t max_title_bytes=240,max_db_bytes=10*1024*1024,max_tasks=10000,max_line_bytes=4096,max_log_bytes=1024*1024;
struct Task { unsigned long long id; bool done; std::string title; };

inline void replace_file(const fs::path& temp,const fs::path& target){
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

} // namespace task_manager
