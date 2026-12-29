return {
  id = "dfs_tree",
  name = "DFS on Tree",
  category = "Tree",
  filetype = "cpp",
  target_seconds = 120,
  description = "Recursive DFS on a binary tree: early-return search, and post-order return-value + global answer (diameter).",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

struct TreeNode {
  int val;
  TreeNode *left, *right;
  TreeNode(int v) : val(v), left(nullptr), right(nullptr) {}
};

// USE FOR: search / path / subtree questions
//   Search (early return, BST search), Max Depth, Path Sum, Lowest Common
//   Ancestor, Validate BST, Balanced Tree, Diameter, Max Path Sum,
//   Count Good Nodes, Serialize / Deserialize
// Pre-order: pass info DOWN as parameters (depth, current sum, lo / hi bounds)
// Post-order: return info UP, update a global answer on the way
// N-ary / CP tree: void dfs(int u, int parent) { for (int v : adj[u]) if (v != parent) dfs(v, u); }
// Skewed tree with n ~ 1e5+ can overflow the stack: use an explicit stack.

// TODO: return the node holding target, or nullptr (stop as soon as found)
TreeNode *dfs(TreeNode *root, int target) {
}

// TODO: return the height of root (nullptr = 0) and update best with the
// longest path (in edges) passing through each node
int height(TreeNode *root, int &best) {
}

int diameter(TreeNode *root) {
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

// USE FOR: search / path / subtree questions
//   Search (early return, BST search), Max Depth, Path Sum, Lowest Common
//   Ancestor, Validate BST, Balanced Tree, Diameter, Max Path Sum,
//   Count Good Nodes, Serialize / Deserialize
// Pre-order: pass info DOWN as parameters (depth, current sum, lo / hi bounds)
// Post-order: return info UP, update a global answer on the way
// N-ary / CP tree: void dfs(int u, int parent) { for (int v : adj[u]) if (v != parent) dfs(v, u); }
// Skewed tree with n ~ 1e5+ can overflow the stack: use an explicit stack.

TreeNode *dfs(TreeNode *root, int target) {
  if (!root) return nullptr;
  if (root->val == target) return root;
  TreeNode *left = dfs(root->left, target);
  if (left) return left;  // early return: don't visit the right side
  return dfs(root->right, target);
}

int height(TreeNode *root, int &best) {
  if (!root) return 0;
  int left = height(root->left, best);
  int right = height(root->right, best);
  best = max(best, left + right);  // path through this node
  return 1 + max(left, right);  // value handed up to the parent
}

int diameter(TreeNode *root) {
  int best = 0;
  height(root, best);
  return best;
}
]],
}
