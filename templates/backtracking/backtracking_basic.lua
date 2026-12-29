return {
  id = "backtracking_basic",
  name = "Backtracking - Basic",
  category = "Backtracking",
  filetype = "cpp",
  target_seconds = 120,
  description = "Choose / explore / un-choose DFS that builds every candidate in `path` and copies it into `res` at the leaf. Shown on permutations.",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: "return ALL subsets / permutations / combinations / valid strings"
//   Permutations, Subsets, Combination Sum, Generate Parentheses,
//   Letter Combinations of a Phone Number, N-Queens, Sudoku, Word Search
// Subsets / combinations: pass a `start` index and recurse with i + 1
//   (no `used` array needed). Subsets record `path` at EVERY node.
// Duplicates in input: sort first, then
//   if (i > start && nums[i] == nums[i - 1]) continue;

// TODO: implement dfs - leaf check, copy path into res, loop over choices,
// push choice, recurse, then undo (pop + revert any extra state)
void dfs(const vector<int> &nums, vector<int> &path, vector<bool> &used, vector<vector<int>> &res) {
}

vector<vector<int>> permutations(const vector<int> &nums) {
}
]],
  solution = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: "return ALL subsets / permutations / combinations / valid strings"
//   Permutations, Subsets, Combination Sum, Generate Parentheses,
//   Letter Combinations of a Phone Number, N-Queens, Sudoku, Word Search
// Subsets / combinations: pass a `start` index and recurse with i + 1
//   (no `used` array needed). Subsets record `path` at EVERY node.
// Duplicates in input: sort first, then
//   if (i > start && nums[i] == nums[i - 1]) continue;

void dfs(const vector<int> &nums, vector<int> &path, vector<bool> &used, vector<vector<int>> &res) {
  if (path.size() == nums.size()) {  // isLeaf
    res.push_back(path);  // push a COPY of the path
    return;
  }
  for (int i = 0; i < (int)nums.size(); i++) {  // getEdges
    if (used[i]) continue;
    path.push_back(nums[i]);  // choose
    used[i] = true;  // update extra state
    dfs(nums, path, used, res);
    used[i] = false;  // revert extra state
    path.pop_back();  // un-choose
  }
}

vector<vector<int>> permutations(const vector<int> &nums) {
  vector<vector<int>> res;
  vector<int> path;
  vector<bool> used(nums.size(), false);
  dfs(nums, path, used, res);
  return res;
}
]],
}
