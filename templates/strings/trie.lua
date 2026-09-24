return {
  id = "trie",
  name = "Trie (Prefix Tree)",
  category = "Strings",
  filetype = "cpp",
  target_seconds = 180,
  description = "Standard 26-lowercase character Trie supporting insert, search, and prefix matching.",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

struct TrieNode {
  TrieNode *children[26];
  bool is_end;
  TrieNode() {
    is_end = false;
    for (int i = 0; i < 26; i++) children[i] = nullptr;
  }
};

struct Trie {
  TrieNode *root;
  Trie() { root = new TrieNode(); }

  // TODO: implement insert, search, and starts_with
};
]],
  solution = [[
#include <bits/stdc++.h>
using namespace std;

struct TrieNode {
  TrieNode *children[26];
  bool is_end;
  TrieNode() {
    is_end = false;
    for (int i = 0; i < 26; i++) children[i] = nullptr;
  }
};

struct Trie {
  TrieNode *root;
  Trie() { root = new TrieNode(); }

  void insert(const string &word) {
    TrieNode *curr = root;
    for (char c : word) {
      int idx = c - 'a';
      if (!curr->children[idx]) {
        curr->children[idx] = new TrieNode();
      }
      curr = curr->children[idx];
    }
    curr->is_end = true;
  }

  bool search(const string &word) {
    TrieNode *curr = root;
    for (char c : word) {
      int idx = c - 'a';
      if (!curr->children[idx]) return false;
      curr = curr->children[idx];
    }
    return curr->is_end;
  }

  bool starts_with(const string &prefix) {
    TrieNode *curr = root;
    for (char c : prefix) {
      int idx = c - 'a';
      if (!curr->children[idx]) return false;
      curr = curr->children[idx];
    }
    return true;
  }
};
]],
}
