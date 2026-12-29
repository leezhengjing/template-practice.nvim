return {
  id = "sliding_window_fixed",
  name = "Sliding Window (Fixed Size)",
  category = "Array",
  filetype = "cpp",
  target_seconds = 90,
  description = "Window of exactly k elements: add the new right element, drop the old left one, update the best answer.",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: "every subarray / substring of length exactly k"
//   Maximum Average Subarray I, Max Sum of Subarray of Size K,
//   Permutation in String / Find All Anagrams (window of counts),
//   Sliding Window Maximum (window = monotonic deque),
//   Number of Distinct Elements in Every Window, Contains Duplicate II
// Window state is updated in O(1): add a[right], remove a[right - k].
// Check k > n first if the input can be shorter than the window.

// TODO: maximum sum over all windows of size k (assume 1 <= k <= a.size())
long long maxSumWindow(const vector<int> &a, int k) {
}
]],
  solution = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: "every subarray / substring of length exactly k"
//   Maximum Average Subarray I, Max Sum of Subarray of Size K,
//   Permutation in String / Find All Anagrams (window of counts),
//   Sliding Window Maximum (window = monotonic deque),
//   Number of Distinct Elements in Every Window, Contains Duplicate II
// Window state is updated in O(1): add a[right], remove a[right - k].
// Check k > n first if the input can be shorter than the window.

long long maxSumWindow(const vector<int> &a, int k) {
  long long window = 0;
  for (int i = 0; i < k; i++) window += a[i];  // first window
  long long ans = window;
  for (int right = k; right < (int)a.size(); right++) {
    int left = right - k;
    window -= a[left];  // remove the element leaving the window
    window += a[right];  // append the element entering the window
    ans = max(ans, window);
  }
  return ans;
}
]],
}
