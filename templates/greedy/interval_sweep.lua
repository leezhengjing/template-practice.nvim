return {
  id = "interval_sweep",
  name = "Interval (Sort by Start, Sweep)",
  category = "Greedy",
  filetype = "cpp",
  target_seconds = 150,
  description = "Sort intervals by start and sweep: merge overlapping ones, and a +1/-1 event sweep for the maximum overlap.",
  skeleton = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: anything about ranges on a line
//   Merge Intervals, Insert Interval, Meeting Rooms I & II, Employee Free Time,
//   Interval List Intersections, Car Pooling, My Calendar, Remove Covered Intervals
// Overlap test (closed): next.start <= last.end. Half-open [s, e): next.start < last.end.
// Max simultaneous overlap: +1 at start, -1 at end, sweep sorted events.
//   (min-heap of end times also works for Meeting Rooms II)

// TODO: sort by start; extend the last kept interval when overlapping,
// otherwise start a new one
vector<vector<int>> mergeIntervals(vector<vector<int>> &intervals) {
}

// TODO: most intervals [start, end) alive at the same moment, via events
int maxOverlap(const vector<vector<int>> &intervals) {
}
]],
  solution = [[
#include <bits/stdc++.h>
using namespace std;

// USE FOR: anything about ranges on a line
//   Merge Intervals, Insert Interval, Meeting Rooms I & II, Employee Free Time,
//   Interval List Intersections, Car Pooling, My Calendar, Remove Covered Intervals
// Overlap test (closed): next.start <= last.end. Half-open [s, e): next.start < last.end.
// Max simultaneous overlap: +1 at start, -1 at end, sweep sorted events.
//   (min-heap of end times also works for Meeting Rooms II)

vector<vector<int>> mergeIntervals(vector<vector<int>> &intervals) {
  // 1. sort by start time
  sort(intervals.begin(), intervals.end());
  vector<vector<int>> res;
  for (auto &iv : intervals) {
    // 2. overlaps the last kept interval: extend its end
    if (!res.empty() && iv[0] <= res.back()[1]) {
      res.back()[1] = max(res.back()[1], iv[1]);
    } else {
      // 3. no overlap: keep as a new interval
      res.push_back(iv);
    }
  }
  return res;
}

int maxOverlap(const vector<vector<int>> &intervals) {
  vector<pair<int, int>> events;
  for (auto &iv : intervals) {
    events.push_back({iv[0], 1});
    events.push_back({iv[1], -1});
  }
  sort(events.begin(), events.end());  // at equal time -1 sorts first: [s, e) half-open
  int cur = 0, best = 0;
  for (auto [time, delta] : events) {
    cur += delta;
    best = max(best, cur);
  }
  return best;
}
]],
}
