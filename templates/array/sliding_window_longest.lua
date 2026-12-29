return {
  id = "sliding_window_longest",
  name = "Sliding Window Flexible - Longest",
  category = "Array",
  filetype = "cpp",
  target_seconds = 120,
  description = "Grow right every step, shrink left while the window is invalid; record the length when valid. Shown on longest substring without repeats.",
  skeleton = [=[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: "LONGEST subarray / substring such that <condition>"
//   Longest Substring Without Repeating Characters, Longest Repeating Character
//   Replacement, Max Consecutive Ones III, Fruit Into Baskets,
//   Longest Substring with At Most K Distinct, Longest Subarray with Sum <= K
// Needs a condition that only gets WORSE as the window grows (monotonic).
//   Negative numbers break it: use prefix sums + hash map instead.
// Answer is recorded AFTER the while loop (window is valid there).
// "Exactly K" = atMost(K) - atMost(K - 1).

// TODO: length of the longest substring of s with no repeated character
int longestUnique(const string &s) {
}
]=],
  solution = [=[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: "LONGEST subarray / substring such that <condition>"
//   Longest Substring Without Repeating Characters, Longest Repeating Character
//   Replacement, Max Consecutive Ones III, Fruit Into Baskets,
//   Longest Substring with At Most K Distinct, Longest Subarray with Sum <= K
// Needs a condition that only gets WORSE as the window grows (monotonic).
//   Negative numbers break it: use prefix sums + hash map instead.
// Answer is recorded AFTER the while loop (window is valid there).
// "Exactly K" = atMost(K) - atMost(K - 1).

int longestUnique(const string &s) {
  vector<int> cnt(256, 0);  // window state: count of each character
  int left = 0, ans = 0;
  for (int right = 0; right < (int)s.size(); right++) {
    cnt[(unsigned char)s[right]]++;  // append s[right] to the window
    while (cnt[(unsigned char)s[right]] > 1) {  // invalid(window)
      cnt[(unsigned char)s[left]]--;  // remove s[left] from the window
      left++;
    }
    ans = max(ans, right - left + 1);  // window is guaranteed valid here
  }
  return ans;
}
]=],
}
