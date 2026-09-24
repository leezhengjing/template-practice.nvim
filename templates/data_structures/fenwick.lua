return {
  id = "fenwick",
  name = "Fenwick Tree / Binary Indexed Tree",
  category = "Data Structures",
  filetype = "cpp",
  target_seconds = 120,
  description = "Fenwick Tree supporting 1-based point additions and prefix sum queries in O(log N).",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

struct FenwickTree {
  int n;
  vector<long long> tree;

  // TODO: implement constructor, add, and query
};
]],
  solution = [[
#include <bits/stdc++.h>
using namespace std;

struct FenwickTree {
  int n;
  vector<long long> tree;

  FenwickTree(int n) : n(n), tree(n + 1, 0) {}

  void add(int i, long long delta) {
    for (; i <= n; i += i & -i) {
      tree[i] += delta;
    }
  }

  long long query(int i) {
    long long sum = 0;
    for (; i > 0; i -= i & -i) {
      sum += tree[i];
    }
    return sum;
  }

  long long query(int l, int r) {
    return query(r) - query(l - 1);
  }
};
]],
}
