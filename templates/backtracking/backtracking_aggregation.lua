return {
  id = "backtracking_aggregation",
  name = "Backtracking - Aggregation",
  category = "Backtracking",
  filetype = "cpp",
  target_seconds = 150,
  description = "DFS over a string/array that aggregates (count / sum / min / max) over every valid way to split it. Memoize on startIndex to get top-down DP.",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: "count / sum / min / max over all ways to build X" where each
// step consumes a variable-length piece starting at startIndex.
//   Word Break (count), Decode Ways, Palindrome Partitioning (min cuts),
//   Coin Change (ways / min coins), Target Sum, Climbing Stairs variants
// Add memo[startIndex] when different paths reach the same startIndex.

// TODO: implement dfs - base case is "reached the end" (valid, return 1),
// loop over each choice (piece length), skip invalid ones, aggregate
// the result of dfs(startIndex + length) with the running answer
long long dfs(int startIndex, const string &s, const unordered_set<string> &dict, vector<long long> &memo) {
}

// number of ways to split s into words from dict
long long countWays(const string &s, const vector<string> &words) {
}
]],
  solution = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: "count / sum / min / max over all ways to build X" where each
// step consumes a variable-length piece starting at startIndex.
//   Word Break (count), Decode Ways, Palindrome Partitioning (min cuts),
//   Coin Change (ways / min coins), Target Sum, Climbing Stairs variants
// Add memo[startIndex] when different paths reach the same startIndex.

long long dfs(int startIndex, const string &s, const unordered_set<string> &dict, vector<long long> &memo) {
  int n = s.size();
  if (startIndex == n) return 1;  // isValid: consumed the whole string
  if (memo[startIndex] != -1) return memo[startIndex];
  long long ans = 0;  // identity of aggregate: 0 for sum, INF for min, -INF for max
  for (int len = 1; startIndex + len <= n; len++) {  // getEdges
    if (!dict.count(s.substr(startIndex, len))) continue;
    // update(extra state) here if the choice changes some state
    ans += dfs(startIndex + len, s, dict, memo);  // aggregate: +, min, max, ...
    // revert(extra state) here, if it was updated
  }
  return memo[startIndex] = ans;
}

// number of ways to split s into words from dict
long long countWays(const string &s, const vector<string> &words) {
  unordered_set<string> dict(words.begin(), words.end());
  vector<long long> memo(s.size() + 1, -1);
  return dfs(0, s, dict, memo);
}
]],
}
