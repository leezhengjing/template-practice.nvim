return {
  id = "trie_pool",
  name = "Trie (Index Pool, Prefix Count)",
  category = "Strings",
  filetype = "cpp",
  target_seconds = 150,
  description = "Trie stored in a vector pool (no new / delete): insert, search, starts_with and how many words share a prefix.",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: many strings + prefix questions
//   Implement Trie, Word Search II (walk the trie during DFS), Autocomplete /
//   Search Suggestions, Longest Common Prefix, Replace Words, Add and Search
//   Words (DFS on '.'), Count Pairs with Prefix, Palindrome Pairs
// Binary trie for max XOR: alphabet 2, insert bits 30..0 of each number.
// Big alphabet: swap array<int, 26> for map<char, int>.
// Node 0 is the root and 0 also means "no child" (the root is never a child).

struct Trie {
  vector<array<int, 26>> next;
  vector<int> passCount, endCount;

  // TODO: constructor creating the root, newNode, insert, search,
  // starts_with and countPrefix (how many inserted words start with prefix)
};
]],
  solution = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: many strings + prefix questions
//   Implement Trie, Word Search II (walk the trie during DFS), Autocomplete /
//   Search Suggestions, Longest Common Prefix, Replace Words, Add and Search
//   Words (DFS on '.'), Count Pairs with Prefix, Palindrome Pairs
// Binary trie for max XOR: alphabet 2, insert bits 30..0 of each number.
// Big alphabet: swap array<int, 26> for map<char, int>.
// Node 0 is the root and 0 also means "no child" (the root is never a child).

struct Trie {
  vector<array<int, 26>> next;
  vector<int> passCount, endCount;

  Trie() { newNode(); }

  int newNode() {
    next.push_back({});  // all children = 0 = none
    passCount.push_back(0);
    endCount.push_back(0);
    return next.size() - 1;
  }

  void insert(const string &word) {
    int cur = 0;
    passCount[cur]++;  // the root is passed by every word
    for (char ch : word) {
      int c = ch - 'a';
      if (!next[cur][c]) {
        int node = newNode();  // newNode may reallocate: assign after the call
        next[cur][c] = node;
      }
      cur = next[cur][c];
      passCount[cur]++;
    }
    endCount[cur]++;
  }

  // node reached after walking s, or -1 if the path breaks
  int walk(const string &s) {
    int cur = 0;
    for (char ch : s) {
      cur = next[cur][ch - 'a'];
      if (!cur) return -1;
    }
    return cur;
  }

  bool search(const string &word) {
    int node = walk(word);
    return node != -1 && endCount[node] > 0;
  }

  bool starts_with(const string &prefix) { return walk(prefix) != -1; }

  int countPrefix(const string &prefix) {
    int node = walk(prefix);
    return node == -1 ? 0 : passCount[node];
  }
};
]],
}
