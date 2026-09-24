return {
  id = "segtree",
  name = "Segment Tree (Point Update, Range Sum)",
  category = "Data Structures",
  filetype = "cpp",
  target_seconds = 240,
  description = "Segment Tree supporting O(N) build, O(log N) point update, and O(log N) range sum queries.",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

struct SegTree {
  int n;
  vector<long long> tree;

  // TODO: implement merge, build, point update, and range query
};
]],
  solution = [[
#include <bits/stdc++.h>
using namespace std;

struct SegTree {
  int n;
  vector<long long> tree;

  long long merge(long long a, long long b) {
    return a + b; // Change to min(a, b), max(a, b), gcd, etc.
  }

  SegTree(const vector<int> &arr) {
    n = arr.size();
    tree.assign(4 * n, 0);
    build(arr, 1, 0, n - 1);
  }

  // 1. O(N) Build
  void build(const vector<int> &arr, int u, int l, int r) {
    if (l == r) {
      tree[u] = arr[l];
      return;
    }
    int mid = (l + r) / 2;
    build(arr, 2 * u, l, mid);
    build(arr, 2 * u + 1, mid + 1, r);
    tree[u] = merge(tree[2 * u], tree[2 * u + 1]);
  }

  // 2. Point Update: arr[pos] = val
  void update(int u, int l, int r, int pos, int val) {
    if (l == r) {
      tree[u] = val;
      return;
    }
    int mid = (l + r) / 2;
    if (pos <= mid)
      update(2 * u, l, mid, pos, val);
    else
      update(2 * u + 1, mid + 1, r, pos, val);
    tree[u] = merge(tree[2 * u], tree[2 * u + 1]);
  }

  // 3. Range Query: [ql, qr]
  long long query(int u, int l, int r, int ql, int qr) {
    if (ql <= l && r <= qr)
      return tree[u]; // Fully inside
    if (r < ql || l > qr)
      return 0; // Fully outside (identity: 0 for sum, INF for min)
    int mid = (l + r) / 2;
    return merge(query(2 * u, l, mid, ql, qr),
                 query(2 * u + 1, mid + 1, r, ql, qr));
  }

  // --- Clean public wrappers ---
  void update(int pos, int val) { update(1, 0, n - 1, pos, val); }
  long long query(int ql, int qr) { return query(1, 0, n - 1, ql, qr); }
};
]],
}
