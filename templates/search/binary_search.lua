return {
  id = "binary_search",
  name = "Binary Search",
  category = "Binary Search",
  filetype = "cpp",
  target_seconds = 90,
  description = "First-true binary search over a monotonic predicate (F F F T T T), on an index range or on the answer.",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: any monotonic predicate  F F F F T T T T  -> find the first T
//   Sorted array: lower_bound / first >= x, first occurrence, insertion pos
//   Rotated array / peak element (feasible(mid) = arr[mid] > arr[mid + 1])
//   Binary search ON THE ANSWER ("minimum X such that it is possible"):
//     Koko Eating Bananas, Ship Packages in D Days, Split Array Largest Sum,
//     Aggressive Cows, Capacity / Speed / Time problems
// Last true instead? flip: if (!feasible(mid)) ans = mid, left = mid + 1.

// TODO: return the first index in arr whose value is >= target, else -1
int binarySearch(const vector<int> &arr, int target) {
}

// TODO: smallest speed k such that all piles are eaten within h hours
int minEatingSpeed(const vector<int> &piles, int h) {
}
]],
  solution = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: any monotonic predicate  F F F F T T T T  -> find the first T
//   Sorted array: lower_bound / first >= x, first occurrence, insertion pos
//   Rotated array / peak element (feasible(mid) = arr[mid] > arr[mid + 1])
//   Binary search ON THE ANSWER ("minimum X such that it is possible"):
//     Koko Eating Bananas, Ship Packages in D Days, Split Array Largest Sum,
//     Aggressive Cows, Capacity / Speed / Time problems
// Last true instead? flip: if (!feasible(mid)) ans = mid, left = mid + 1.

// first index in arr whose value is >= target, else -1
int binarySearch(const vector<int> &arr, int target) {
  int left = 0, right = (int)arr.size() - 1;
  int firstTrueIndex = -1;
  while (left <= right) {
    int mid = left + (right - left) / 2;
    if (arr[mid] >= target) {  // feasible(mid)
      firstTrueIndex = mid;
      right = mid - 1;
    } else {
      left = mid + 1;
    }
  }
  return firstTrueIndex;
}

// smallest speed k such that all piles are eaten within h hours
int minEatingSpeed(const vector<int> &piles, int h) {
  int left = 1, right = *max_element(piles.begin(), piles.end());
  int ans = right;
  while (left <= right) {
    int mid = left + (right - left) / 2;
    long long hours = 0;
    for (int p : piles) hours += (p + mid - 1) / mid;
    if (hours <= h) {  // feasible(mid)
      ans = mid;
      right = mid - 1;
    } else {
      left = mid + 1;
    }
  }
  return ans;
}
]],
}
