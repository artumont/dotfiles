return {
  "MagicDuck/grug-far.nvim",
  opts = {
    windowCreationCommand = "GrugFarFloat",
    helpLine = { enabled = false },
    showCompactInputs = true,
    showInputsTopPadding = false,
    showInputsBottomPadding = false,
    keymaps = {
      openLocation = { n = "<enter>" },
      gotoLocation = { n = "<C-enter>" },
    },
  },
  config = function(_, opts)
    local preview_win = nil

    vim.api.nvim_create_user_command("GrugFarFloat", function()
      local total_w = math.floor(vim.o.columns * 0.88)
      local total_h = math.floor(vim.o.lines * 0.82)
      local row = math.floor((vim.o.lines - total_h) / 2)
      local col = math.floor((vim.o.columns - total_w) / 2)
      local left_w = math.floor(total_w * 0.48)
      local right_w = total_w - left_w - 2

      local preview_buf = vim.api.nvim_create_buf(false, true)
      -- grug-far only accepts target windows whose buftype is empty, unless this
      -- internal flag is set. Without it, open_location falls back to splitting
      -- the floating grug-far window, which nvim forbids.
      vim.b[preview_buf].__grug_far_scratch_buf = true
      preview_win = vim.api.nvim_open_win(preview_buf, false, {
        relative = "editor",
        width = right_w,
        height = total_h,
        row = row,
        col = col + left_w + 2,
        style = "minimal",
        border = "rounded",
        title = " Preview ",
        title_pos = "center",
      })

      local far_win = vim.api.nvim_open_win(0, true, {
        relative = "editor",
        width = left_w,
        height = total_h,
        row = row,
        col = col,
        style = "minimal",
        border = "rounded",
        title = " Grug Far ",
        title_pos = "center",
      })

      vim.api.nvim_create_autocmd("WinClosed", {
        pattern = tostring(far_win),
        once = true,
        callback = function()
          if preview_win and vim.api.nvim_win_is_valid(preview_win) then
            vim.api.nvim_win_close(preview_win, true)
            preview_win = nil
          end
        end,
      })
    end, {})

    -- "right" matches the preview window's geometry, so built-in
    -- open/openNext/openPrev actions reuse it instead of splitting the float.
    opts.openTargetWindow = { preferredLocation = "right" }

    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("grug-far-custom-mappings", { clear = true }),
      pattern = "grug-far",
      callback = function(args)
        vim.keymap.set("n", "<enter>", function()
          local instance = require("grug-far").get_instance(args.buf)
          if not instance then return end
          local loc = instance:get_location()
          if not loc or not loc.filename then return end

          if preview_win and vim.api.nvim_win_is_valid(preview_win) then
            local buf = vim.fn.bufadd(loc.filename)
            vim.fn.bufload(buf)
            vim.api.nvim_win_set_buf(preview_win, buf)

            if loc.lnum then
              local target_col = loc.col and loc.col - 1 or 0
              vim.api.nvim_win_set_cursor(preview_win, { loc.lnum, target_col })
            end
          else
            vim.cmd("edit " .. vim.fn.fnameescape(loc.filename))
            if loc.lnum then vim.api.nvim_win_set_cursor(0, { loc.lnum, (loc.col or 1) - 1 }) end
          end
        end, { buffer = args.buf, desc = "grug-far: open in preview" })

        vim.keymap.set("n", "<C-enter>", function()
          local instance = require("grug-far").get_instance(args.buf)
          if not instance then return end
          local loc = instance:get_location()
          if not loc or not loc.filename then return end

          instance:close()
          vim.cmd("edit " .. vim.fn.fnameescape(loc.filename))
          if loc.lnum then vim.api.nvim_win_set_cursor(0, { loc.lnum, (loc.col or 1) - 1 }) end
        end, { buffer = args.buf, desc = "grug-far: goto location" })

        vim.keymap.set(
          "n",
          "q",
          function() require("grug-far").get_instance(args.buf):close() end,
          { buffer = args.buf, desc = "grug-far: close" }
        )
      end,
    })

    require("grug-far").setup(opts)
  end,
}
