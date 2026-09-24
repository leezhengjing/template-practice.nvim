return {
  id = "lazy_segtree",
  name = "Lazy Segment Tree (Range Update, Range Sum)",
  category = "Data Structures",
  filetype = "cpp",
  target_seconds = 360,
  description = "Segment Tree with lazy propagation supporting range addition updates and range sum queries.",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

struct LazySegTree {
  int n;
  vector<long long> tree, lazy;

  // TODO: implement build, push, update_range, and query_range
};
]],
  solution = [[
#include <bits/stdc++.h>
using namespace std;

struct LazySegTree {
  int n;
  vector<long long> tree, lazy;

  LazySegTree(int n) : n(n), tree(4 * n, 0), lazy(4 * n, 0) {}

  LazySegTree(const vector<long long> &arr) {
    n = arr.size();
    tree.assign(4 * n, 0);
    lazy.assign(4 * n, 0);
    build(arr, 1, 0, n - 1);
  }

  void build(const vector<long long> &arr, int u, int l, int r) {
    if (l == r) {
      tree[u] = arr[l];
      return;
    }
    int mid = (l + r) / 2;
    build(arr, 2 * u, l, mid);
    build(arr, 2 * u + 1, mid + 1, r);
    tree[u] = tree[2 * u] + tree[2 * u + 1];
  }

  void push(int u, int l, int r) {
    if (lazy[u] == 0) return;
    int mid = (l + r) / 2;
    
    // Left child
    tree[2 * u] += lazy[u] * (mid - l + 1);
    lazy[2 * u] += lazy[u];

    // Right child
    tree[2 * u + 1] += lazy[u] * (r - mid);
    lazy[2 * u + 1] += lazy[u];

    lazy[u] = 0;
  }

  void update(int u, int l, int r, int ql, int qr, long long val) {
    if (ql <= l && r <= qr) {
      tree[u] += val * (r - l + 1);
      lazy[u] += val;
      return;
    }
    push(u, l, r);
    int mid = (l + r) / 2;
    if (ql <= mid) update(2 * u, l, mid, ql, qr, val);
    if (qr > mid)  update(2 * u + 1, mid + 1, r, ql, qr, val);
    tree[u] = tree[2 * u] + tree[2 * u + 1];
  }

  long long query(int u, int l, int r, int ql, int qr) {
    if (ql <= l && r <= qr) {
      return tree[u];
    }
    push(u, l, r);
    int mid = (l + r) / 2;
    long long res = 0;
    if (ql <= mid) res += query(2 * u, l, mid, ql, qr);
    if (qr > mid)  res += query(2 * u + 1, mid + 1, r, ql, qr);
    return res;
  }

  void update(int ql, int qr, long long val) { update(1, 0, n - 1, ql, qr, val); }
  long long query(int ql, int qr) { return query(1, 0, n - 1, ql, qr); }
};
]],
}
