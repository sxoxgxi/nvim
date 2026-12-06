return {
  'nvim-treesitter/nvim-treesitter',
  build = ':TSUpdate',
  main = 'nvim-treesitter.configs',
  opts = {
    ensure_installed = {
      'bash',
      'c',
      'diff',
      'html',
      'lua',
      'luadoc',
      'markdown',
      'markdown_inline',
      'query',
      'vim',
      'vimdoc',
    },
    auto_install = true,
    -- LaTeX/BibTeX highlighting comes from VimTeX's own syntax engine; the
    -- tree-sitter grammars also fail to build here (tree-sitter CLI too old),
    -- so stop auto_install from trying on every .tex/.bib buffer.
    ignore_install = { 'latex', 'bibtex' },
    highlight = {
      enable = true,
      additional_vim_regex_highlighting = { 'ruby' },
    },
    indent = { enable = true, disable = { 'ruby' } },
  },
}
