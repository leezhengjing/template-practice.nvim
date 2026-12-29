return {
  id = "bfs_graph",
  name = "BFS on Graphs",
  category = "Graph",
  filetype = "cpp",
  target_seconds = 100,
  description = "BFS on an adjacency-list graph giving shortest distance (in edges) from a source. Mark visited when pushing.",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: unweighted shortest path / fewest steps / "minimum moves"
//   Shortest Path in Unweighted Graph, Word Ladder, Open the Lock,
//   Bipartite Check (2-colour), Clone Graph, Minimum Genetic Mutation
// Implicit graph (states, strings, numbers): generate neighbours on the fly,
//   keep visited in a set / map instead of a vector.
// Multi-source: push every source at distance 0 before the loop.
// Edge weights 0 / 1 only: 0-1 BFS with a deque. Other weights: Dijkstra.

// TODO: return dist[v] = fewest edges from src to v, or -1 if unreachable
vector<int> bfs(int src, const vector<vector<int>> &adj) {
}
]],
  solution = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: unweighted shortest path / fewest steps / "minimum moves"
//   Shortest Path in Unweighted Graph, Word Ladder, Open the Lock,
//   Bipartite Check (2-colour), Clone Graph, Minimum Genetic Mutation
// Implicit graph (states, strings, numbers): generate neighbours on the fly,
//   keep visited in a set / map instead of a vector.
// Multi-source: push every source at distance 0 before the loop.
// Edge weights 0 / 1 only: 0-1 BFS with a deque. Other weights: Dijkstra.

vector<int> bfs(int src, const vector<vector<int>> &adj) {
  vector<int> dist(adj.size(), -1);  // dist[v] != -1 doubles as visited
  queue<int> q;
  dist[src] = 0;
  q.push(src);
  while (!q.empty()) {
    int u = q.front();
    q.pop();
    for (int v : adj[u]) {
      if (dist[v] != -1) continue;
      dist[v] = dist[u] + 1;  // mark visited when pushing, not when popping
      q.push(v);
    }
  }
  return dist;
}
]],
}
