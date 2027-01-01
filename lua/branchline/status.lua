local quiet = vim.env.STATUSLINE_QUIET == "1"
local cwd = vim.fn.getcwd()
local pipe = io.popen("git -C " .. vim.fn.shellescape(cwd) .. " branch --show-current 2>/dev/null")
local branch = pipe and pipe:read("*l") or ""
if pipe then pipe:close() end
if branch and branch ~= "" then
  print(branch)
elseif not quiet then
  print("no branch")
end