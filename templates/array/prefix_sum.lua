return {
  id = "prefix_sum",
  name = "Prefix Sum",
  category = "Array",
  filetype = "cpp",
  target_seconds = 120,
  description = "1-indexed prefix sums for O(1) range sum queries, plus the hash-map trick for counting subarrays with sum K.",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: repeated range-sum queries, or "subarray with sum / count = K"
//   Range Sum Query (immutable), Subarray Sum Equals K, Continuous Subarray Sum
//   (store prefix % k), Contiguous Array (map 0 -> -1), Product of Array Except
//   Self (prefix / suffix products), Pivot Index, Count Nice Subarrays
// Use long long: prefix sums overflow int quickly.
// p has n + 1 entries (p[0] = 0) so no special case for left == 0.
// 2D: p[i + 1][j + 1] = a[i][j] + p[i][j + 1] + p[i + 1][j] - p[i][j].
// With point updates, use a Fenwick tree instead.

// TODO: p[i] = sum of the first i elements
vector<long long> buildPrefixSum(const vector<int> &a) {
}

// TODO: sum of a[left..right] inclusive, in O(1)
long long queryRange(const vector<long long> &p, int left, int right) {
}

// TODO: number of subarrays whose sum equals k (running sum + hash map of seen prefixes)
int subarraySumEqualsK(const vector<int> &a, long long k) {
}
]],
  solution = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: repeated range-sum queries, or "subarray with sum / count = K"
//   Range Sum Query (immutable), Subarray Sum Equals K, Continuous Subarray Sum
//   (store prefix % k), Contiguous Array (map 0 -> -1), Product of Array Except
//   Self (prefix / suffix products), Pivot Index, Count Nice Subarrays
// Use long long: prefix sums overflow int quickly.
// p has n + 1 entries (p[0] = 0) so no special case for left == 0.
// 2D: p[i + 1][j + 1] = a[i][j] + p[i][j + 1] + p[i + 1][j] - p[i][j].
// With point updates, use a Fenwick tree instead.

vector<long long> buildPrefixSum(const vector<int> &a) {
  int n = a.size();
  vector<long long> p(n + 1, 0);
  for (int i = 0; i < n; i++) p[i + 1] = p[i] + a[i];
  return p;
}

long long queryRange(const vector<long long> &p, int left, int right) {
  return p[right + 1] - p[left];
}

int subarraySumEqualsK(const vector<int> &a, long long k) {
  unordered_map<long long, int> seen;
  seen[0] = 1;  // the empty prefix
  long long sum = 0;
  int count = 0;
  for (int x : a) {
    sum += x;
    auto it = seen.find(sum - k);
    if (it != seen.end()) count += it->second;
    seen[sum]++;
  }
  return count;
}
]],
}
