return {
  id = "greedy_sort_one_pass",
  name = "Greedy (Sort, then One Pass)",
  category = "Greedy",
  filetype = "cpp",
  target_seconds = 120,
  description = "Sort by the greedy key, then scan once taking every item that stays feasible. Shown on activity selection (sort by end time).",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: "maximum number of X you can pick / schedule" with a conflict rule
//   Activity Selection / Non-overlapping Intervals (sort by END),
//   Minimum Arrows to Burst Balloons, Assign Cookies (sort both by size),
//   Job Scheduling with Deadlines (sort by deadline + min-heap of profits),
//   Fractional Knapsack (sort by value / weight), Gas Station, Jump Game
// Pick the key, then prove it with an exchange argument:
//   "swapping my choice for the optimal's first choice never makes things worse".
//   Sort by START instead of END and this problem breaks.

// TODO: max number of non-overlapping intervals {start, end} (touching is ok)
int maxNonOverlapping(vector<vector<int>> &items) {
}
]],
  solution = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: "maximum number of X you can pick / schedule" with a conflict rule
//   Activity Selection / Non-overlapping Intervals (sort by END),
//   Minimum Arrows to Burst Balloons, Assign Cookies (sort both by size),
//   Job Scheduling with Deadlines (sort by deadline + min-heap of profits),
//   Fractional Knapsack (sort by value / weight), Gas Station, Jump Game
// Pick the key, then prove it with an exchange argument:
//   "swapping my choice for the optimal's first choice never makes things worse".
//   Sort by START instead of END and this problem breaks.

int maxNonOverlapping(vector<vector<int>> &items) {
  // 1. sort by the greedy key: earliest end time first
  sort(items.begin(), items.end(), [](const vector<int> &a, const vector<int> &b) { return a[1] < b[1]; });
  int count = 0;
  long long lastEnd = LLONG_MIN;
  for (auto &item : items) {
    // 2. take it only if it fits after the last chosen one
    if (item[0] >= lastEnd) {
      count++;
      lastEnd = item[1];
    }
  }
  return count;
}
]],
}
