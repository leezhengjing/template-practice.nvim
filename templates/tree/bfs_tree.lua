return {
  id = "bfs_tree",
  name = "BFS on Tree",
  category = "Tree",
  filetype = "cpp",
  target_seconds = 90,
  description = "Level-order BFS on a binary tree, processing one whole level per iteration.",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

struct TreeNode {
  int val;
  TreeNode *left, *right;
  TreeNode(int v) : val(v), left(nullptr), right(nullptr) {}
};

// USE FOR: anything "level by level" or "shortest / minimum depth"
//   Level Order Traversal, Zigzag, Right Side View, Average of Levels,
//   Minimum Depth (return depth at first leaf), Largest Value per Row,
//   Connect Next Pointers, Maximum Width
// Early exit: return as soon as is_goal(node) - BFS finds the shallowest first.

// TODO: implement level-order BFS; process exactly q.size() nodes per level
vector<vector<int>> levelOrder(TreeNode *root) {
}
]],
  solution = [[
#include <bits/stdc++.h>
using namespace std;

struct TreeNode {
  int val;
  TreeNode *left, *right;
  TreeNode(int v) : val(v), left(nullptr), right(nullptr) {}
};

// USE FOR: anything "level by level" or "shortest / minimum depth"
//   Level Order Traversal, Zigzag, Right Side View, Average of Levels,
//   Minimum Depth (return depth at first leaf), Largest Value per Row,
//   Connect Next Pointers, Maximum Width
// Early exit: return as soon as is_goal(node) - BFS finds the shallowest first.

vector<vector<int>> levelOrder(TreeNode *root) {
  vector<vector<int>> levels;
  if (!root) return levels;
  queue<TreeNode *> q;
  q.push(root);
  while (!q.empty()) {
    int sz = q.size();  // freeze the size: nodes in the current level
    vector<int> level;
    for (int i = 0; i < sz; i++) {
      TreeNode *node = q.front();
      q.pop();
      level.push_back(node->val);
      if (node->left) q.push(node->left);
      if (node->right) q.push(node->right);
    }
    levels.push_back(level);
  }
  return levels;
}
]],
}
