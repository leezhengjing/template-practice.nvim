local M = {}

--- Format seconds into MM:SS or HH:MM:SS
---@param seconds integer
---@return string
function M.format_time(seconds)
  local hrs = math.floor(seconds / 3600)
  local mins = math.floor((seconds % 3600) / 60)
  local secs = seconds % 60
  if hrs > 0 then
    return string.format("%02d:%02d:%02d", hrs, mins, secs)
  else
    return string.format("%02d:%02d", mins, secs)
  end
end

--- Normalize code lines for similarity comparison
--- Strips trailing whitespaces, leading indentation, and empty lines
---@param lines string[]
---@param ignore_comments? boolean
---@return string[]
function M.normalize_lines(lines, ignore_comments)
  local result = {}
  for _, line in ipairs(lines) do
    local trimmed = line:gsub("^%s+", ""):gsub("%s+$", "")
    if ignore_comments then
      trimmed = trimmed:gsub("//.*$", ""):gsub("/%*.-%*/", "")
      trimmed = trimmed:gsub("^%s+", ""):gsub("%s+$", "")
    end
    if trimmed ~= "" then
      table.insert(result, trimmed)
    end
  end
  return result
end

--- Calculate similarity percentage between two lists of lines using Levenshtein distance on normalized text
---@param user_lines string[]
---@param ref_lines string[]
---@return number, integer, integer -- percentage (0-100), matching_lines, total_lines
function M.calculate_similarity(user_lines, ref_lines)
  local u_norm = M.normalize_lines(user_lines, true)
  local r_norm = M.normalize_lines(ref_lines, true)

  if #r_norm == 0 then
    return 100, 0, 0
  end

  local u_text = table.concat(u_norm, "\n")
  local r_text = table.concat(r_norm, "\n")

  if u_text == r_text then
    return 100, #r_norm, #r_norm
  end

  -- Fast line-based Jaccard similarity for quick estimation
  local u_set = {}
  for _, line in ipairs(u_norm) do
    u_set[line] = (u_set[line] or 0) + 1
  end

  local matches = 0
  local temp_set = vim.deepcopy(u_set)
  for _, line in ipairs(r_norm) do
    if temp_set[line] and temp_set[line] > 0 then
      matches = matches + 1
      temp_set[line] = temp_set[line] - 1
    end
  end

  local total = math.max(#u_norm, #r_norm)
  local pct = math.floor((matches / total) * 100)
  return pct, matches, total
end

--- Evaluate full score report including grade, speed rating, and feedback
---@param user_lines string[]
---@param ref_lines string[]
---@param elapsed_seconds integer
---@param target_seconds? integer
---@return table
function M.evaluate_score(user_lines, ref_lines, elapsed_seconds, target_seconds)
  local pct, matches, total = M.calculate_similarity(user_lines, ref_lines)
  local target = target_seconds or 240 -- default 4 minutes

  local grade, grade_icon, feedback
  if pct >= 95 then
    grade = "S"
    grade_icon = "🏆 Grade S (Mastery)"
    feedback = "Flawless reproduction! Template is committed to muscle memory."
  elseif pct >= 85 then
    grade = "A"
    grade_icon = "⭐ Grade A (Excellent)"
    feedback = "Solid implementation with only minor syntactic or naming differences."
  elseif pct >= 70 then
    grade = "B"
    grade_icon = "👍 Grade B (Proficient)"
    feedback = "Good grasp of core logic, but some methods or edge cases differ."
  else
    grade = "C"
    grade_icon = "⚠️ Grade C (Needs Practice)"
    feedback = "Significant differences from reference template. Check diff and retry!"
  end

  local speed_icon
  if elapsed_seconds <= math.floor(target * 0.75) then
    speed_icon = "⚡ Blazing Fast"
  elseif elapsed_seconds <= target then
    speed_icon = "🎯 On Target"
  else
    speed_icon = "🐢 Over Target Time"
  end

  return {
    pct = pct,
    matches = matches,
    total = total,
    grade = grade,
    grade_icon = grade_icon,
    speed_icon = speed_icon,
    time_str = M.format_time(elapsed_seconds),
    target_str = M.format_time(target),
    feedback = feedback,
  }
end

--- Create a centered floating window
---@param width_ratio number
---@param height_ratio number
---@param title? string
---@param border? string
---@return integer, integer -- bufnr, winid
function M.create_float(width_ratio, height_ratio, title, border)
  local screen_w = vim.o.columns
  local screen_h = vim.o.lines

  local width = math.floor(screen_w * width_ratio)
  local height = math.floor(screen_h * height_ratio)

  local row = math.floor((screen_h - height) / 2)
  local col = math.floor((screen_w - width) / 2)

  local buf = vim.api.nvim_create_buf(false, true)
  local win_opts = {
    relative = "editor",
    width = width,
    height = height,
    row = row,
    col = col,
    style = "minimal",
    border = border or "rounded",
    title = title and (" " .. title .. " ") or nil,
    title_pos = "center",
  }

  local win = vim.api.nvim_open_win(buf, true, win_opts)
  return buf, win
end

return M
