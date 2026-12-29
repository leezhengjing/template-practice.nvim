return {
  id = "two_pointers_opposite",
  name = "Two Pointers (Opposite Direction)",
  category = "Array",
  filetype = "cpp",
  target_seconds = 90,
  description = "Left and right pointers walk toward each other, moving whichever side the condition says. Shown on two-sum in a sorted array.",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: sorted arrays / symmetric checks / pair-finding
//   Two Sum II (sorted), 3Sum / 4Sum (fix one, then opposite pointers),
//   Container With Most Water, Valid Palindrome, Trapping Rain Water,
//   Reverse String, Squares of a Sorted Array, Boats to Save People
// Why it works: moving the pointer on the "worse" side can only help.
// Skip duplicates after a hit for 3Sum: while (left < right && a[left] == a[left - 1]) left++.
// Unsorted input? sort first (O(n log n)) or use a hash map.

// TODO: return the indices {i, j} (i < j) with a[i] + a[j] == target in a SORTED
// array, or {-1, -1}
pair<int, int> twoSumSorted(const vector<int> &a, int target) {
}
]],
  solution = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: sorted arrays / symmetric checks / pair-finding
//   Two Sum II (sorted), 3Sum / 4Sum (fix one, then opposite pointers),
//   Container With Most Water, Valid Palindrome, Trapping Rain Water,
//   Reverse String, Squares of a Sorted Array, Boats to Save People
// Why it works: moving the pointer on the "worse" side can only help.
// Skip duplicates after a hit for 3Sum: while (left < right && a[left] == a[left - 1]) left++.
// Unsorted input? sort first (O(n log n)) or use a hash map.

pair<int, int> twoSumSorted(const vector<int> &a, int target) {
  int left = 0, right = (int)a.size() - 1;
  while (left < right) {
    long long sum = (long long)a[left] + a[right];  // process current pair
    if (sum == target) return {left, right};
    if (sum < target) {
      left++;  // need a bigger sum
    } else {
      right--;  // need a smaller sum
    }
  }
  return {-1, -1};
}
]],
}
