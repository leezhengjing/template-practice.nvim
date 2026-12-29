return {
  id = "union_find",
  name = "Union Find (Generic Keys)",
  category = "Data Structures",
  filetype = "cpp",
  target_seconds = 120,
  description = "DSU over arbitrary hashable keys (strings, pairs of ints via a hash, ...): iterative path compression, union by size, component count.",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: dynamic connectivity / grouping with no deletions
//   Number of Connected Components, Redundant Connection (unite() == false
//   means a cycle), Accounts Merge (keys = emails), Kruskal's MST,
//   Satisfiability of Equality Equations, Longest Consecutive Sequence,
//   Number of Islands II, Smallest String With Swaps
// Keys are ints 0..n-1? Use the vector-based "dsu" template, it is faster.
// Keys are pairs? give unordered_map a hash, or encode as r * cols + c.
// Keys are created on first sight, so there is no n to declare up front.

template <class T>
struct UnionFind {
  unordered_map<T, T> parent;
  unordered_map<T, int> sz;
  int components = 0;

  // TODO: find (with path compression), unite (by size, false if already
  // connected), same, size - register unseen keys as new components
};
]],
  solution = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: dynamic connectivity / grouping with no deletions
//   Number of Connected Components, Redundant Connection (unite() == false
//   means a cycle), Accounts Merge (keys = emails), Kruskal's MST,
//   Satisfiability of Equality Equations, Longest Consecutive Sequence,
//   Number of Islands II, Smallest String With Swaps
// Keys are ints 0..n-1? Use the vector-based "dsu" template, it is faster.
// Keys are pairs? give unordered_map a hash, or encode as r * cols + c.
// Keys are created on first sight, so there is no n to declare up front.

template <class T>
struct UnionFind {
  unordered_map<T, T> parent;
  unordered_map<T, int> sz;
  int components = 0;

  T find(T x) {
    if (!parent.count(x)) {  // first sight: new singleton component
      parent[x] = x;
      sz[x] = 1;
      components++;
      return x;
    }
    T root = x;
    while (parent[root] != root) root = parent[root];
    while (parent[x] != root) {  // path compression
      T next = parent[x];
      parent[x] = root;
      x = next;
    }
    return root;
  }

  bool unite(T x, T y) {
    T rx = find(x), ry = find(y);
    if (rx == ry) return false;
    if (sz[rx] < sz[ry]) swap(rx, ry);  // union by size
    parent[ry] = rx;
    sz[rx] += sz[ry];
    components--;
    return true;
  }

  bool same(T x, T y) { return find(x) == find(y); }

  int size(T x) { return sz[find(x)]; }
};
]],
}
