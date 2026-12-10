vim.diagnostic.config({
  underline = true,

  virtual_text = false,
  virtual_lines = false,

  severity_sort = true,
  update_in_insert = false,
})

vim.keymap.set("n", "gl", function()
  local mini_icons = require("mini.icons")
  local icon, hl = mini_icons.get("file", vim.fn.expand("%:t"))
  local filename = vim.fn.expand("%:t")
  local diags = vim.diagnostic.get(0)
  local bufnr, winid = vim.diagnostic.open_float({
    source = false,
    border = "solid",
    scope = "line",
    header = { " " .. icon .. " " .. filename, "Title" },
    focus = false,

    prefix = function(diagnostic)
      local icons = { ERROR = "E", WARN = "W", INFO = "I", HINT = "H" }
      local severity = vim.diagnostic.severity[diagnostic.severity]
      return "   " .. icons[severity] .. " ", "DiagnosticSign" .. severity:sub(1, 1) .. severity:sub(2):lower()
    end,

    suffix = function(diagnostic)
      local source = diagnostic.source and (" " .. diagnostic.source) or ""
      local code = diagnostic.code and (" (" .. diagnostic.code .. ")") or ""
      local pos = string.format(" [%d, %d]", diagnostic.lnum + 1, diagnostic.col + 1)
      return source .. code .. pos .. " ", "NonText"
    end,
  })

  if bufnr and winid then
    local ns = vim.api.nvim_create_namespace("diagnostic_float_hl")
    local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)

    for lnum, line in ipairs(lines) do
      if lnum == 1 then
        vim.api.nvim_buf_set_extmark(bufnr, ns, 0, 1, {
          end_col = 1 + #icon,
          hl_group = hl,
        })
        vim.api.nvim_buf_set_extmark(bufnr, ns, 0, 2 + #icon, {
          end_col = 2 + #icon + #filename,
          hl_group = "Title",
        })
      end

      -- highlight "info:" prefix
      local info_s, info_e = line:find("info")
      if info_s and line:sub(1, info_s - 1):match("^%s*$") then
        vim.api.nvim_buf_set_extmark(bufnr, ns, lnum - 1, info_s - 1, {
          end_col = info_e,
          hl_group = "DiagnosticInfo",
        })
      end

      -- source + code: literal search using actual diagnostic data
      for _, diag in ipairs(diags) do
        if diag.source then
          local src_s, src_e = line:find(diag.source, 1, true)
          if src_s then
            local before = src_s == 1 or not line:sub(src_s - 1, src_s - 1):match("%w")
            local after = src_e == #line or not line:sub(src_e + 1, src_e + 1):match("%w")
            if before and after then
              vim.api.nvim_buf_set_extmark(bufnr, ns, lnum - 1, src_s - 1, {
                end_col = src_e,
                hl_group = "Comment",
              })
            end
          end
        end
        if diag.code then
          local code_str = "(" .. tostring(diag.code) .. ")"
          local code_s, code_e = line:find(code_str, 1, true)
          if code_s then
            vim.api.nvim_buf_set_extmark(bufnr, ns, lnum - 1, code_s - 1, {
              end_col = code_e,
              hl_group = "Special",
            })
          end
        end
      end

      for _, pattern in ipairs({ "`[^`]+`", "'[^']+'", '"[^"]+"' }) do
        local search = line
        local offset = 0
        while true do
          local s, e = search:find(pattern)
          if not s then
            break
          end
          vim.api.nvim_buf_set_extmark(bufnr, ns, lnum - 1, offset + s - 1, {
            end_col = offset + e,
            hl_group = "@string",
          })
          offset = offset + e
          search = search:sub(e + 1)
        end
      end
    end
  end
end)
