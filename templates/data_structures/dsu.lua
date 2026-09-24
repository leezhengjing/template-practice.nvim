return {
  id = "dsu",
  name = "Disjoint Set Union (DSU / Union-Find)",
  category = "Data Structures",
  filetype = "cpp",
  target_seconds = 90,
  description = "DSU with path compression and size-based union finding in near O(1) amortized time.",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

struct DSU {
  vector<int> parent, sz;

  // TODO: implement constructor, find, and unite
};
]],
  solution = [[
#include <bits/stdc++.h>
using namespace std;

struct DSU {
  vector<int> parent, sz;

  DSU(int n) {
    parent.resize(n);
    iota(parent.begin(), parent.end(), 0);
    sz.assign(n, 1);
  }

  int find(int i) {
    if (parent[i] == i)
      return i;
    return parent[i] = find(parent[i]);
  }

  bool unite(int i, int j) {
    int root_i = find(i);
    int root_j = find(j);
    if (root_i != root_j) {
      if (sz[root_i] < sz[root_j])
        swap(root_i, root_j);
      parent[root_j] = root_i;
      sz[root_i] += sz[root_j];
      return true;
    }
    return false;
  }

  bool same(int i, int j) {
    return find(i) == find(j);
  }

  int size(int i) {
    return sz[find(i)];
  }
};
]],
}
