local M = {}
function M.summary(db_path)
  local cmd = { "sqlite3", db_path, "SELECT count(*) FROM items WHERE read=0;" }
  local count = vim.trim(vim.fn.system(cmd))
  local utc = os.date("!%Y-%m-%dT%H:%M:%SZ")
  return string.format("utc=%s unread=%s", utc, count)
end
return M