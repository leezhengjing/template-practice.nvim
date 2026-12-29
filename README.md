# ⚡ template-practice.nvim

A Neovim plugin designed for competitive programmers and engineers to practice writing algorithm and data structure templates (Segment Tree, Lazy Segment Tree, DSU, Dijkstra, etc.) from muscle memory with a live timer, side-by-side diff comparison, and score evaluation.

---

## ✨ Features

- **Interactive Template Picker**: Browse available templates with a dual-pane floating selector (template list on left, live description & skeleton preview on right).
- **Live Practice Timer**: Starts tracking elapsed time automatically when you open a template, rendered right in your window bar or statusline.
- **Side-by-Side Diff Check**: On `:Template submit`, inspect your code directly against the reference template with a normalized similarity score.
- **Reference Peeking**: Stuck during practice? Run `:Template peek` to open a quick solution preview without ending your attempt.
- **Built-in & Local Sources**:
  - Comes bundled with standard templates (Segment Tree, Lazy Segment Tree, Fenwick, DSU, Dijkstra, Trie).
  - Also bundles 20 competitive-programming **pattern** templates (Backtracking, Binary Search, BFS/DFS on Trees, Graphs and Matrices, Greedy, Intervals, Mono Stack, Prefix Sum, Sliding Window, Topological Sort, Trie, Two Pointers, Union Find). Each is a compilable C++ solution with a `USE FOR:` comment listing the question types it solves.
  - Point `template_dirs` at any folder with code files (like `~/Documents/CS3223/own-library`), and they'll be automatically discovered as practice templates!
  - Extensible architecture ready for remote syncing (e.g. GitHub repos, web APIs).

---

## 📦 Installation

### Using `lazy.nvim`

```lua
{
  "leezhengjing/template-practice.nvim",
  cmd = { "Template", "TemplatePractice" },
  keys = {
    { "<leader>tp", "<cmd>Template list<cr>", desc = "Practice Template" },
    { "<leader>ts", "<cmd>Template submit<cr>", desc = "Submit Template" },
  },
  opts = {
    -- Point to your own competitive programming library / template folder
    template_dirs = {
      "~/Documents/CS3223/own-library",
    },
  },
}
```

Or for local development:

```lua
{
  dir = "~/Github/template-practice.nvim",
  cmd = { "Template", "TemplatePractice" },
  keys = {
    { "<leader>tp", "<cmd>Template list<cr>", desc = "Practice Template" },
    { "<leader>ts", "<cmd>Template submit<cr>", desc = "Submit Template" },
  },
  opts = {
    template_dirs = {
      "~/Documents/CS3223/own-library",
    },
  },
}
```

---

## 🚀 Usage

### Commands

| Command | Description |
| :--- | :--- |
| `:Template` or `:Template list` | Open interactive template picker |
| `:Template start <id>` | Start practice session directly by template ID (with tab-completion) |
| `:Template submit` | Finish practice, stop timer, view score and side-by-side diff |
| `:Template peek` (or `:Template show`) | Peek at the reference solution without submitting |
| `:Template reset` | Reset the current practice buffer to the starter skeleton |
| `:Template cancel` | Discard practice buffer and stop timer |

### Diff View Keybindings

When you run `:Template submit`, a side-by-side diff window opens:
- `q`: Close the diff view and finish
- `c`: Close the diff and **continue practicing** (timer resumes!)
- `y`: Copy the reference solution to system clipboard

---

## ⚙️ Configuration

```lua
require("template_practice").setup({
  -- Directories containing custom template files (.cpp, .py, etc.)
  template_dirs = {
    "~/Documents/CS3223/own-library",
  },

  -- Custom templates defined directly in Lua
  custom_templates = {},

  -- Include built-in standard templates
  include_builtin = true,

  -- Floating window UI appearance
  ui = {
    border = "rounded", -- "single", "double", "rounded", "solid", "shadow"
    width = 0.8,
    height = 0.75,
  },

  -- Practice session settings
  practice = {
    show_timer_in_winbar = true,
    default_filetype = "cpp",
    insert_header_prompt = true,
  },
})
```

---

## 🧩 Adding Custom Templates

### Option 1: Point to a folder of files

Simply add your folder to `template_dirs` in the configuration. Any `.cpp`, `.h`, `.py`, etc. will be automatically parsed:

```lua
require("template_practice").setup({
  template_dirs = {
    "~/Documents/CS3223/own-library",
  },
})
```

### Option 2: Define in Lua with Skeleton and Metadata

```lua
require("template_practice").setup({
  custom_templates = {
    {
      id = "my_segtree",
      name = "Segment Tree (Custom)",
      category = "Data Structures",
      filetype = "cpp",
      description = "Point update, range min query",
      skeleton = [[
#include <bits/stdc++.h>
using namespace std;

struct SegTree {
  // TODO
};
]],
      solution = [[
// Full solution code here
]],
    },
  },
})
```

---

## 🌐 Future Roadmap: Remote Sources & APIs

The plugin source manager in `lua/template_practice/sources/init.lua` is decoupled from the UI and practice session runners. In future releases, you can connect remote sources:
- Remote Git repository sync (e.g. syncing KACTL or personal GitHub repo)
- Online API endpoints (e.g. pulling templates or problems dynamically)
- Tagging, stats tracking, and historical speedruns
