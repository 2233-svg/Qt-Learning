#include "demos.hpp"
#include "check.hpp"

#include <functional>
#include <iostream>
#include <limits>
#include <queue>
#include <utility>
#include <vector>

namespace {
std::vector<int> topo(const std::vector<std::vector<int>>& g){
    std::vector<int> indegree(g.size());for(const auto& edges:g)for(int v:edges)++indegree.at(static_cast<std::size_t>(v));
    std::queue<int> q;for(std::size_t i=0;i<g.size();++i)if(indegree[i]==0)q.push(static_cast<int>(i));
    std::vector<int> order;while(!q.empty()){int u=q.front();q.pop();order.push_back(u);for(int v:g[static_cast<std::size_t>(u)])if(--indegree[static_cast<std::size_t>(v)]==0)q.push(v);}
    if(order.size()!=g.size())throw std::runtime_error("graph contains a cycle");return order;
}
std::vector<long long> dijkstra(const std::vector<std::vector<std::pair<int,int>>>& g,int start){
    constexpr auto inf=std::numeric_limits<long long>::max()/4;
    std::vector<long long>d(g.size(),inf);using Item=std::pair<long long,int>;std::priority_queue<Item,std::vector<Item>,std::greater<Item>> q;
    d.at(static_cast<std::size_t>(start))=0;q.push({0,start});
    while(!q.empty()){auto [dist,u]=q.top();q.pop();if(dist!=d[static_cast<std::size_t>(u)])continue;
        for(auto [v,w]:g[static_cast<std::size_t>(u)]){if(w<0)throw std::invalid_argument("Dijkstra requires nonnegative weights");auto candidate=dist+w;if(candidate<d[static_cast<std::size_t>(v)]){d[static_cast<std::size_t>(v)]=candidate;q.push({candidate,v});}}
    }return d;
}
void demo(std::ostream& out){
    auto order=topo({{2,3},{3,4},{4},{5},{5},{}});std::vector<int> pos(6);for(std::size_t i=0;i<order.size();++i)pos[static_cast<std::size_t>(order[i])]=static_cast<int>(i);
    const std::vector<std::vector<int>> dag{{2,3},{3,4},{4},{5},{5},{}};for(std::size_t u=0;u<dag.size();++u)for(int v:dag[u])CHECK(pos[u]<pos[static_cast<std::size_t>(v)]);
    bool cycle=false;try{(void)topo({{1},{0}});}catch(const std::runtime_error&){cycle=true;}CHECK(cycle);
    std::vector<std::vector<std::pair<int,int>>> g(5);auto edge=[&](int a,int b,int w){g[static_cast<std::size_t>(a)].push_back({b,w});};
    edge(0,1,10);edge(0,2,3);edge(2,1,4);edge(1,3,2);edge(2,3,8);edge(3,4,1);
    auto d=dijkstra(g,0);CHECK((d==std::vector<long long>{0,7,3,9,10}));
    out<<"拓扑排序（含环检测）与非负权 Dijkstra 通过；Dijkstra O((V+E)log V)。\n";
}
}
namespace dsa { void demo_graph_advanced(std::ostream& o){demo(o);} }
