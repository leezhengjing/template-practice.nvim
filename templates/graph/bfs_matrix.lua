return {
  id = "bfs_matrix",
  name = "BFS on a Matrix",
  category = "Graph",
  filetype = "cpp",
  target_seconds = 150,
  description = "Multi-source BFS on a grid with 4-direction moves, returning the distance from the nearest source to every cell.",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: shortest path / spreading on a grid (each move costs 1)
//   Shortest Path in Binary Matrix, Rotting Oranges, 01 Matrix,
//   Walls and Gates, Nearest Exit from Maze, Pacific Atlantic (reverse BFS),
//   Number of Islands (BFS flood fill), Minimum Knight Moves
// 8 directions: extend dr / dc. Walls: skip cells where grid[r][c] == 1.
// One start cell = multi-source BFS with a single source.
// Not a BFS: weighted cells -> Dijkstra, obstacles to break -> BFS with state (r, c, k).

// TODO: BFS from all `sources` at once; return dist[r][c] (-1 if unreachable).
// Cells with grid[r][c] == 1 are walls.
vector<vector<int>> bfsGrid(const vector<vector<int>> &grid, const vector<pair<int, int>> &sources) {
}
]],
  solution = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: shortest path / spreading on a grid (each move costs 1)
//   Shortest Path in Binary Matrix, Rotting Oranges, 01 Matrix,
//   Walls and Gates, Nearest Exit from Maze, Pacific Atlantic (reverse BFS),
//   Number of Islands (BFS flood fill), Minimum Knight Moves
// 8 directions: extend dr / dc. Walls: skip cells where grid[r][c] == 1.
// One start cell = multi-source BFS with a single source.
// Not a BFS: weighted cells -> Dijkstra, obstacles to break -> BFS with state (r, c, k).

const int dr[4] = {-1, 0, 1, 0};
const int dc[4] = {0, 1, 0, -1};

vector<vector<int>> bfsGrid(const vector<vector<int>> &grid, const vector<pair<int, int>> &sources) {
  int rows = grid.size(), cols = grid[0].size();
  vector<vector<int>> dist(rows, vector<int>(cols, -1));
  queue<pair<int, int>> q;
  for (auto [r, c] : sources) {
    dist[r][c] = 0;
    q.push({r, c});
  }
  while (!q.empty()) {
    auto [r, c] = q.front();
    q.pop();
    for (int d = 0; d < 4; d++) {
      int nr = r + dr[d], nc = c + dc[d];
      if (nr < 0 || nr >= rows || nc < 0 || nc >= cols) continue;
      if (grid[nr][nc] == 1 || dist[nr][nc] != -1) continue;
      dist[nr][nc] = dist[r][c] + 1;
      q.push({nr, nc});
    }
  }
  return dist;
}
]],
}
