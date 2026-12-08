{ pkgs, ... }:

{
  programs.nixvim = {
    extraPackages = with pkgs; [
      clojure
      clojure-lsp
      jdk
    ];

    extraPlugins = with pkgs.vimPlugins; [
      nvim-parinfer
      nvim-paredit
      parpar-nvim
    ];

    plugins.conjure.enable = true;

    plugins.lsp.servers.clojure_lsp.enable = true;

    extraConfigLua = ''
      local default_paredit_filetypes = require("nvim-paredit.defaults").defaults.filetypes

      require("parpar").setup({
        paredit = {
          indent = { enabled = true },
          filetypes = vim.list_extend(vim.deepcopy(default_paredit_filetypes), { "knave" }),
        },
      })

      vim.api.nvim_create_autocmd("SourcePost", {
        pattern = "*/plugin/parinfer.vim",
        once = true,
        callback = function()
          vim.g.parinfer_filetypes = vim.list_extend(vim.g.parinfer_filetypes, { "knave" })
        end,
      })
    '';
  };
}
