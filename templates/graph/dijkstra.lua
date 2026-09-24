return {
  id = "dijkstra",
  name = "Dijkstra's Algorithm (Single Source Shortest Path)",
  category = "Graph",
  filetype = "cpp",
  target_seconds = 180,
  description = "Standard Dijkstra on weighted graph with non-negative edge weights using std::priority_queue.",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

// TODO: implement dijkstra returning shortest distances from source node
vector<long long> dijkstra(int n, int src, const vector<vector<pair<int, long long>>> &adj) {
}
]],
  solution = [[
#include <bits/stdc++.h>
using namespace std;

const long long INF = 1e18;

vector<long long> dijkstra(int n, int src, const vector<vector<pair<int, long long>>> &adj) {
  vector<long long> dist(n, INF);
  priority_queue<pair<long long, int>, vector<pair<long long, int>>, greater<pair<long long, int>>> pq;

  dist[src] = 0;
  pq.push({0, src});

  while (!pq.empty()) {
    auto [d, u] = pq.top();
    pq.pop();

    if (d > dist[u]) continue;

    for (auto &[v, w] : adj[u]) {
      if (dist[u] + w < dist[v]) {
        dist[v] = dist[u] + w;
        pq.push({dist[v], v});
      }
    }
  }

  return dist;
}
]],
}
