return {
  id = "merge_sort",
  name = "Merge Sort",
  category = "Sorting",
  filetype = "cpp",
  target_seconds = 120,
  description = "Stable O(n log n) divide-and-conquer sort: split in half, recurse, merge the two sorted halves with a two-pointer scan.",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

// TODO: implement merge sort - split the list in half, sort each half
// recursively, then merge the two sorted halves with a two-pointer scan
vector<int> sort_list(const vector<int> &unsorted_list) {
}
]],
  solution = [[
#include <bits/stdc++.h>
using namespace std;

vector<int> sort_list(const vector<int> &unsorted_list) {
  int n = unsorted_list.size();
  // Base case: A list of size 1 or 0 is already sorted
  if (n <= 1) return unsorted_list;

  // Split the list into left and right halves
  int mid = n / 2;
  vector<int> left_list = sort_list(vector<int>(unsorted_list.begin(), unsorted_list.begin() + mid));
  vector<int> right_list = sort_list(vector<int>(unsorted_list.begin() + mid, unsorted_list.end()));

  vector<int> res;
  int left = 0;
  int right = 0;

  // Merge the sorted left and right lists with two pointers
  while (left < mid || right < n - mid) {
    if (left == mid) { // If left list is empty, append element from right
      res.push_back(right_list[right]);
      right++;
    } else if (right == n - mid) { // If right list is empty, append element from left
      res.push_back(left_list[left]);
      left++;
    } else if (left_list[left] <= right_list[right]) { // Append smaller element from left
      res.push_back(left_list[left]);
      left++;
    } else { // Append smaller element from right
      res.push_back(right_list[right]);
      right++;
    }
  }

  return res;
}
]],
}
