return {
  id = "dfs_graph",
  name = "DFS on Graphs",
  category = "Graph",
  filetype = "cpp",
  target_seconds = 110,
  description = "Recursive DFS with a visited array, used to count connected components of an undirected graph.",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: reachability / components / "explore everything connected"
//   Number of Connected Components, Number of Provinces, Clone Graph,
//   Course Schedule (cycle check), All Paths Source to Target, Flood fill,
//   Is Graph a Tree, Find if Path Exists, Redundant Connection
// Directed cycle detection: 3 states (0 = new, 1 = on stack, 2 = done);
//   hitting a state-1 node means a cycle.
// n ~ 2e5 chain graph can overflow the stack: use an explicit stack or DSU.

// TODO: mark u visited, then recurse into every unvisited neighbour
void dfs(int u, const vector<vector<int>> &adj, vector<bool> &visited) {
}

// TODO: count connected components, starting a fresh dfs from each unvisited node
int countComponents(int n, const vector<vector<int>> &adj) {
}
]],
  solution = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: reachability / components / "explore everything connected"
//   Number of Connected Components, Number of Provinces, Clone Graph,
//   Course Schedule (cycle check), All Paths Source to Target, Flood fill,
//   Is Graph a Tree, Find if Path Exists, Redundant Connection
// Directed cycle detection: 3 states (0 = new, 1 = on stack, 2 = done);
//   hitting a state-1 node means a cycle.
// n ~ 2e5 chain graph can overflow the stack: use an explicit stack or DSU.

void dfs(int u, const vector<vector<int>> &adj, vector<bool> &visited) {
  visited[u] = true;
  for (int v : adj[u]) {
    if (visited[v]) continue;
    // do something with the edge / node if required
    dfs(v, adj, visited);
  }
}

int countComponents(int n, const vector<vector<int>> &adj) {
  vector<bool> visited(n, false);
  int components = 0;
  for (int u = 0; u < n; u++) {
    if (visited[u]) continue;
    components++;
    dfs(u, adj, visited);
  }
  return components;
}
]],
}
