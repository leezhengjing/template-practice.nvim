return {
  id = "topo_sort",
  name = "Topological Sort",
  category = "Graph",
  filetype = "cpp",
  target_seconds = 150,
  description = "Kahn's algorithm: repeatedly pop in-degree 0 nodes. Returns an empty vector if the graph has a cycle.",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: ordering with dependencies / "A before B" / cycle detection in a DAG
//   Course Schedule I & II, Alien Dictionary, Build Order, Task Scheduling,
//   Parallel Courses (count BFS layers = semesters), Longest Path in a DAG
// Lexicographically smallest order: swap queue for priority_queue<int, vector<int>, greater<int>>.
// DP on a DAG: process nodes in topo order and relax along edges.
// order.size() < n  <=>  the graph has a cycle.

// TODO: edges are directed pairs {a, b} meaning a -> b (a before b).
// Return the order, or an empty vector if a cycle exists.
vector<int> topoSort(int n, const vector<pair<int, int>> &edges) {
}
]],
  solution = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: ordering with dependencies / "A before B" / cycle detection in a DAG
//   Course Schedule I & II, Alien Dictionary, Build Order, Task Scheduling,
//   Parallel Courses (count BFS layers = semesters), Longest Path in a DAG
// Lexicographically smallest order: swap queue for priority_queue<int, vector<int>, greater<int>>.
// DP on a DAG: process nodes in topo order and relax along edges.
// order.size() < n  <=>  the graph has a cycle.

vector<int> topoSort(int n, const vector<pair<int, int>> &edges) {
  vector<vector<int>> adj(n);
  vector<int> indegree(n, 0);
  for (auto [a, b] : edges) {
    adj[a].push_back(b);
    indegree[b]++;
  }
  queue<int> q;
  for (int i = 0; i < n; i++) {
    if (indegree[i] == 0) q.push(i);
  }
  vector<int> order;
  while (!q.empty()) {
    int u = q.front();
    q.pop();
    order.push_back(u);
    for (int v : adj[u]) {
      if (--indegree[v] == 0) q.push(v);
    }
  }
  if ((int)order.size() != n) return {};  // cycle
  return order;
}
]],
}
