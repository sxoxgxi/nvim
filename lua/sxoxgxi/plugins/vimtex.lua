return {
  'lervag/vimtex',
  lazy = false, -- we don't want to lazy load VimTeX
  -- tag = "v2.15", -- uncomment to pin to a specific release
  init = function()
    -- tectonic is installed to ~/.local/bin; add it to PATH so compiles also
    -- work when Neovim is started from a desktop entry instead of a login shell
    local local_bin = vim.fn.expand '~/.local/bin'
    if not vim.env.PATH:find(local_bin, 1, true) then
      vim.env.PATH = local_bin .. ':' .. vim.env.PATH
    end

    -- Compile with Tectonic: one self-contained binary, no TeX Live/latexmk.
    -- VimTeX runs `tectonic --keep-logs --synctex --outdir=<root> <file>`, so
    -- the PDF is written next to main.tex and --synctex feeds forward search.
    -- See :help g:vimtex_compiler_tectonic
    vim.g.vimtex_compiler_method = 'tectonic'
    vim.g.vimtex_compiler_tectonic = {
      options = { '--keep-logs', '--synctex' },
      -- out_dir = '_build', -- set this to keep aux files out of the repo root
    }

    vim.g.vimtex_view_method = 'zathura'
  end,
}
