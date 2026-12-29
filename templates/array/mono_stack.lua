return {
  id = "mono_stack",
  name = "Mono Stack",
  category = "Array",
  filetype = "cpp",
  target_seconds = 90,
  description = "Monotonic stack of indices giving the next strictly greater element for every position in O(n).",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: "next / previous greater / smaller element" in O(n)
//   Next Greater Element I & II, Daily Temperatures, Stock Span,
//   Largest Rectangle in Histogram, Maximal Rectangle, Trapping Rain Water,
//   Sum of Subarray Minimums, Remove K Digits, Online Stock Span
// Next SMALLER: flip the comparison. PREVIOUS greater: scan from the right
//   (or read stack.back() right before pushing).
// Circular array: loop i in [0, 2n) and use i % n.
// Stack holds indices; values on the stack are monotonic (decreasing here).

// TODO: res[i] = index of the next strictly greater element to the right of i, else -1
vector<int> nextGreater(const vector<int> &a) {
}
]],
  solution = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: "next / previous greater / smaller element" in O(n)
//   Next Greater Element I & II, Daily Temperatures, Stock Span,
//   Largest Rectangle in Histogram, Maximal Rectangle, Trapping Rain Water,
//   Sum of Subarray Minimums, Remove K Digits, Online Stock Span
// Next SMALLER: flip the comparison. PREVIOUS greater: scan from the right
//   (or read stack.back() right before pushing).
// Circular array: loop i in [0, 2n) and use i % n.
// Stack holds indices; values on the stack are monotonic (decreasing here).

vector<int> nextGreater(const vector<int> &a) {
  int n = a.size();
  vector<int> res(n, -1);
  vector<int> stack;
  for (int i = 0; i < n; i++) {
    while (!stack.empty() && a[stack.back()] < a[i]) {
      res[stack.back()] = i;  // a[i] is the answer for the popped index
      stack.pop_back();
    }
    stack.push_back(i);
  }
  return res;
}
]],
}
