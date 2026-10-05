return {
  id = "quick_sort",
  name = "Quick Sort",
  category = "Sorting",
  filetype = "cpp",
  target_seconds = 150,
  description = "In-place O(n log n) average divide-and-conquer sort: partition around a pivot with two pointers, then recurse on each side.",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

// TODO: implement quick sort on the half-open interval [start, end) -
// partition around the pivot (last element of the interval) using two
// pointers, swap the pivot into its final position, then recurse on
// both sides
void sort_list_interval(vector<int> &unsorted_list, int start, int end) {
}

vector<int> sort_list(vector<int> &unsorted_list) {
  sort_list_interval(unsorted_list, 0, unsorted_list.size());
  return unsorted_list;
}
]],
  solution = [[
#include <bits/stdc++.h>
using namespace std;

void sort_list_interval(vector<int> &unsorted_list, int start, int end) {
  // Base condition: if segment size is 0 or 1
  if (end - start <= 1) return;

  // Use the last element as pivot
  int pivot = unsorted_list[end - 1];
  int start_ptr = start;
  int end_ptr = end - 1;

  // Partitioning process
  while (start_ptr < end_ptr) {
    // Find the next element from the left that is larger than or equal to the pivot
    while (unsorted_list[start_ptr] < pivot && start_ptr < end_ptr) {
      start_ptr++;
    }
    // Find the next element from the right that is smaller than the pivot
    while (unsorted_list[end_ptr] >= pivot && start_ptr < end_ptr) {
      end_ptr--;
    }
    // If the pointers meet, break out of the loop
    if (start_ptr == end_ptr) break;

    // Swap elements at start_ptr and end_ptr
    swap(unsorted_list[start_ptr], unsorted_list[end_ptr]);
  }

  // Swap the pivot to its correct position
  swap(unsorted_list[start_ptr], unsorted_list[end - 1]);

  // Recursively sort segments before and after the pivot
  sort_list_interval(unsorted_list, start, start_ptr);
  sort_list_interval(unsorted_list, start_ptr + 1, end);
}

vector<int> sort_list(vector<int> &unsorted_list) {
  sort_list_interval(unsorted_list, 0, unsorted_list.size());
  return unsorted_list;
}
]],
}
