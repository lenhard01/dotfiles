vim.bo.bufhidden = "delete"

local bufnr = vim.api.nvim_get_current_buf()
local ns = vim.api.nvim_create_namespace("lenhard.dir.icons")
local group = vim.api.nvim_create_augroup("lenhard.dir." .. bufnr, { clear = true })
local trash_dir = vim.fn.stdpath("data") .. "/trash"
vim.fn.mkdir(trash_dir, "p")

local last_deleted = nil -- { trash_path, original_path }

local function render_icons()
  vim.api.nvim_buf_clear_namespace(bufnr, ns, 0, -1)

  local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, true)
  for row, name in ipairs(lines) do
    if name ~= "" then
      local is_dir = name:sub(-1) == "/"
      local icon, hl
      if is_dir then
        icon, hl = require("mini.icons").get("directory", name:sub(1, -2))
      else
        icon, hl = require("mini.icons").get("file", name)
      end

      vim.api.nvim_buf_set_extmark(bufnr, ns, row - 1, 0, {
        virt_text = { { icon .. "  ", hl } },
        virt_text_pos = "inline"
      })
      vim.api.nvim_buf_set_extmark(bufnr, ns, row - 1, 0, {
        end_col = #name
        -- hl_group = hl
      })
    end
  end
end

vim.api.nvim_create_autocmd("User", {
  pattern = "DirReadPost",
  group = group,
  callback = function (args)
    if args.buf ~= bufnr then
      return
    end
    if not vim.b[bufnr].dir_show_hidden then
      vim.cmd([[silent keeppatterns g/^\./d _]])
    end
    vim.cmd([[silent keeppatterns sort n /\/$/]])
    vim.schedule(render_icons)
  end
})

vim.keymap.set("n", "g.", function ()
  vim.b.dir_show_hidden = not vim.b.dir_show_hidden
  vim.cmd("normal R") -- re-trigger the buffer's built-in reload, refires DirReadPost
end, { buffer = true, desc = "Toggle hidden files" }
)

vim.keymap.set("n", "r", function ()
  local line = vim.api.nvim_get_current_line()
  if line == "" then
    return
  end

  local dir = vim.api.nvim_buf_get_name(bufnr)
  local old_name = line:gsub("/$", "") -- strip trailing slash for the actual fs name
  local old_path = vim.fs.joinpath(dir, old_name)

  vim.ui.input({ prompt = "Rename: ", default = old_name }, function (new_name)
    if not new_name or new_name == "" or new_name == old_name then
      return -- cancelled, or no change
    end

    local new_path = vim.fs.joinpath(dir, new_name)

    local ok, err = vim.uv.fs_rename(old_path, new_path)
    if not ok then
      vim.notify("Rename failed: " .. (err or "unknown error"), vim.log.levels.ERROR)
      return
    end

    vim.cmd("normal R") -- refresh listing (no bang — see earlier fix)
  end)
end, { buffer = true, desc = "Rename file/directory under cursor" }
)

vim.keymap.set("n", "i", function ()
  local dir = vim.api.nvim_buf_get_name(bufnr)

  vim.ui.input({ prompt = "New (end with / for dir): " }, function (name)
    if not name or name == "" then
      return -- cancelled
    end

    local is_new_dir = name:sub(-1) == "/"
    local path = vim.fs.joinpath(dir, is_new_dir and name:sub(1, -2) or name)

    local ok, err
    if is_new_dir then
      ok, err = vim.uv.fs_mkdir(path, 493) -- 0755 in decimal
    else
      -- create parent dirs if the name includes nested path segments
      vim.fn.mkdir(vim.fs.dirname(path), "p")
      local fd
      fd, err = vim.uv.fs_open(path, "wx", 420) -- 0644, 'wx' = write, fail if exists
      if fd then
        vim.uv.fs_close(fd)
        ok = true
      end
    end

    if not ok then
      vim.notify("Create failed: " .. (err or "already exists?"), vim.log.levels.ERROR)
      return
    end

    vim.cmd("normal R")
  end)
end, { buffer = true, desc = "Create file or directory" }
)

vim.keymap.set("n", "D", function ()
  local line = vim.api.nvim_get_current_line()
  if line == "" then
    return
  end

  local dir = vim.api.nvim_buf_get_name(bufnr)
  local name = line:gsub("/$", "")
  local path = vim.fs.joinpath(dir, name)
  local is_dir_entry = line:sub(-1) == "/"

  local prompt = string.format('Delete %s "%s"?', is_dir_entry and "directory" or "file", name)
  local choice = vim.fn.confirm(prompt, "&Yes\n&No", 2)
  if choice ~= 1 then
    return
  end

  -- unique trash name to avoid collisions with previous deletes of the same name
  local trash_path = vim.fs.joinpath(trash_dir, name .. "." .. os.time())

  local ok, err = vim.uv.fs_rename(path, trash_path)
  if not ok then
    vim.notify("Delete failed: " .. (err or "unknown error"), vim.log.levels.ERROR)
    return
  end

  last_deleted = { trash_path = trash_path, original_path = path }
  vim.notify('Deleted "' .. name .. '" (press u to undo)')
  vim.cmd("normal R")
end, { buffer = true, desc = "Delete file or directory under cursor" }
)

vim.keymap.set("n", "u", function ()
  if not last_deleted then
    vim.cmd("normal! u") -- no pending delete, behave like normal undo
    return
  end

  local ok, err = vim.uv.fs_rename(last_deleted.trash_path, last_deleted.original_path)
  if not ok then
    vim.notify("Restore failed: " .. (err or "unknown error"), vim.log.levels.ERROR)
    return
  end

  vim.notify('Restored "' .. vim.fs.basename(last_deleted.original_path) .. '"')
  last_deleted = nil
  vim.cmd("normal R")
end, { buffer = true, desc = "Undo last delete, or normal undo" }
)
