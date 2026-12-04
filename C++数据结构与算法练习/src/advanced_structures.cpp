#include "demos.hpp"
#include "check.hpp"

#include <iostream>
#include <algorithm>
#include <cstdlib>
#include <functional>
#include <memory>
#include <algorithm>
#include <cstdlib>
#include <functional>
#include <memory>
#include <optional>
#include <string>
#include <utility>
#include <vector>

namespace {
// 教学用线性探测表：不支持删除；负载因子达到 0.7 时扩容。平均 O(1)，最坏 O(n)。
class StringIntMap {
    struct Slot { std::string key; int value = 0; bool used = false; };
public:
    StringIntMap() : slots_(8) {}
    void insert(std::string key, int value) {
        if ((size_ + 1) * 10 >= slots_.size() * 7) rehash(slots_.size() * 2);
        put(std::move(key), value);
    }
    std::optional<int> find(const std::string& key) const {
        auto i = std::hash<std::string>{}(key) % slots_.size();
        for (std::size_t probes = 0; probes < slots_.size(); ++probes, i = (i + 1) % slots_.size()) {
            if (!slots_[i].used) return std::nullopt;
            if (slots_[i].key == key) return slots_[i].value;
        }
        return std::nullopt;
    }
    std::size_t size() const { return size_; }
private:
    void put(std::string key, int value) {
        auto i = std::hash<std::string>{}(key) % slots_.size();
        for (std::size_t probes = 0; probes < slots_.size(); ++probes, i = (i + 1) % slots_.size()) {
            if (!slots_[i].used) { slots_[i] = {std::move(key), value, true}; ++size_; return; }
            if (slots_[i].key == key) { slots_[i].value = value; return; }
        }
        throw std::runtime_error("hash table unexpectedly full");
    }
    void rehash(std::size_t capacity) {
        auto old = std::move(slots_); slots_.assign(capacity, {}); size_ = 0;
        for (auto& s : old) if (s.used) put(std::move(s.key), s.value);
    }
    std::vector<Slot> slots_; std::size_t size_ = 0;
};

class MinHeap {
public:
    void push(int x) { data_.push_back(x); for (auto i=data_.size()-1; i>0;) { auto p=(i-1)/2; if(data_[p]<=data_[i])break; std::swap(data_[p],data_[i]);i=p;} }
    int pop() {
        if(data_.empty()) throw std::runtime_error("empty heap");
        int result=data_.front(); data_.front()=data_.back(); data_.pop_back();
        for(std::size_t i=0; i<data_.size();) { auto l=2*i+1,r=l+1,m=i; if(l<data_.size()&&data_[l]<data_[m])m=l; if(r<data_.size()&&data_[r]<data_[m])m=r; if(m==i)break;std::swap(data_[i],data_[m]);i=m; }
        return result;
    }
    bool empty() const { return data_.empty(); }
private: std::vector<int> data_;
};

struct AvlNode { int key; int height=1; std::unique_ptr<AvlNode> left,right; explicit AvlNode(int k):key(k){} };
int h(const std::unique_ptr<AvlNode>& n){return n?n->height:0;}
void fix(AvlNode& n){n.height=1+std::max(h(n.left),h(n.right));}
std::unique_ptr<AvlNode> rotate_right(std::unique_ptr<AvlNode> y){auto x=std::move(y->left);y->left=std::move(x->right);fix(*y);x->right=std::move(y);fix(*x);return x;}
std::unique_ptr<AvlNode> rotate_left(std::unique_ptr<AvlNode> x){auto y=std::move(x->right);x->right=std::move(y->left);fix(*x);y->left=std::move(x);fix(*y);return y;}
std::unique_ptr<AvlNode> avl_insert(std::unique_ptr<AvlNode> n,int key){
    if(!n)return std::make_unique<AvlNode>(key);
    if(key<n->key)n->left=avl_insert(std::move(n->left),key); else if(key>n->key)n->right=avl_insert(std::move(n->right),key);else return n;
    fix(*n);const int b=h(n->left)-h(n->right);
    if(b>1){if(key>n->left->key)n->left=rotate_left(std::move(n->left));return rotate_right(std::move(n));}
    if(b< -1){if(key<n->right->key)n->right=rotate_right(std::move(n->right));return rotate_left(std::move(n));}
    return n;
}
void inorder(const std::unique_ptr<AvlNode>& n,std::vector<int>& out){if(n){inorder(n->left,out);out.push_back(n->key);inorder(n->right,out);}}
void demo(std::ostream& out){
    StringIntMap map;for(int i=0;i<100;++i)map.insert("key"+std::to_string(i),i);map.insert("key10",999);
    CHECK(map.size()==100&&map.find("key10")==999&& !map.find("missing"));
    MinHeap heap;for(int v:{7,2,9,1,5})heap.push(v);std::vector<int> sorted;while(!heap.empty())sorted.push_back(heap.pop());CHECK((sorted==std::vector<int>{1,2,5,7,9}));
    std::unique_ptr<AvlNode> root;for(int v:{30,20,10,25,28,27,5,40,50})root=avl_insert(std::move(root),v);
    std::vector<int> keys;inorder(root,keys);CHECK((keys==std::vector<int>{5,10,20,25,27,28,30,40,50}));CHECK(std::abs(h(root->left)-h(root->right))<=1);
    out<<"哈希表、最小堆、AVL 插入和有序遍历通过。\n";
}
}
namespace dsa { void demo_hash(std::ostream& o){demo(o);} void demo_heap_avl(std::ostream& o){demo(o);} }
