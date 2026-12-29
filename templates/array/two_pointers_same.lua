return {
  id = "two_pointers_same",
  name = "Two Pointers (Same Direction)",
  category = "Array",
  filetype = "cpp",
  target_seconds = 90,
  description = "Slow (write) and fast (read) pointers both move forward; fast scans, slow marks the kept prefix. Shown on in-place dedup.",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: in-place filtering / compaction / partitioning, O(1) extra space
//   Remove Duplicates from Sorted Array, Remove Element, Move Zeroes,
//   Merge Sorted Array (two arrays, one pointer each), Is Subsequence,
//   Linked List Cycle / Middle of List (fast moves 2 steps), Sort Colors
// slow = next write position, fast = next element to read.
// Everything in a[0, slow) is the finished answer.

// TODO: remove duplicates from a SORTED array in place, return the new length
int removeDuplicates(vector<int> &a) {
}

// TODO: move all zeroes to the end, keep the order of the other elements
void moveZeroes(vector<int> &a) {
}
]],
  solution = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: in-place filtering / compaction / partitioning, O(1) extra space
//   Remove Duplicates from Sorted Array, Remove Element, Move Zeroes,
//   Merge Sorted Array (two arrays, one pointer each), Is Subsequence,
//   Linked List Cycle / Middle of List (fast moves 2 steps), Sort Colors
// slow = next write position, fast = next element to read.
// Everything in a[0, slow) is the finished answer.

int removeDuplicates(vector<int> &a) {
  int slow = 0;
  for (int fast = 0; fast < (int)a.size(); fast++) {
    if (slow == 0 || a[fast] != a[slow - 1]) {  // condition(a[slow], a[fast])
      a[slow] = a[fast];
      slow++;
    }
  }  // fast always moves forward
  return slow;
}

void moveZeroes(vector<int> &a) {
  int slow = 0;
  for (int fast = 0; fast < (int)a.size(); fast++) {
    if (a[fast] != 0) swap(a[slow++], a[fast]);
  }
}
]],
}
