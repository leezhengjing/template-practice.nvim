return {
  id = "sliding_window_shortest",
  name = "Sliding Window Flexible - Shortest",
  category = "Array",
  filetype = "cpp",
  target_seconds = 120,
  description = "Grow right every step; while the window is valid, record its length and shrink left. Shown on minimum size subarray sum.",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: "SHORTEST / minimum length subarray / substring such that <condition>"
//   Minimum Size Subarray Sum, Minimum Window Substring, Smallest Range
//   Covering Elements, Shortest Subarray with Sum >= K (non-negative values)
// Needs a condition that only gets BETTER as the window grows (monotonic).
//   Negative numbers break it: use prefix sums + monotonic deque instead.
// Answer is recorded INSIDE the while loop (window is valid there).
// Return 0 / -1 when no valid window ever existed.

// TODO: minimum length of a subarray with sum >= target (all a[i] > 0), else 0
int minSubArrayLen(long long target, const vector<int> &a) {
}
]],
  solution = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: "SHORTEST / minimum length subarray / substring such that <condition>"
//   Minimum Size Subarray Sum, Minimum Window Substring, Smallest Range
//   Covering Elements, Shortest Subarray with Sum >= K (non-negative values)
// Needs a condition that only gets BETTER as the window grows (monotonic).
//   Negative numbers break it: use prefix sums + monotonic deque instead.
// Answer is recorded INSIDE the while loop (window is valid there).
// Return 0 / -1 when no valid window ever existed.

int minSubArrayLen(long long target, const vector<int> &a) {
  int n = a.size(), left = 0;
  int ans = INT_MAX;
  long long window = 0;  // window state: sum of a[left..right]
  for (int right = 0; right < n; right++) {
    window += a[right];  // append a[right] to the window
    while (window >= target) {  // valid(window)
      ans = min(ans, right - left + 1);  // window is guaranteed valid here
      window -= a[left];  // remove a[left] from the window
      left++;
    }
  }
  return ans == INT_MAX ? 0 : ans;
}
]],
}
