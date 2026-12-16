{
  lib,
  osConfig,
  pkgs,
  ...
}:

let
  inherit (osConfig) theme;

  trimTrailingWhitespaceOnSave = {
    event = "BufWritePre";
    pattern = "*";
    command = ''%s/\s\+$//e'';
  };

  reloadFileChangedOutside = {
    event = [
      "FocusGained"
      "TermClose"
      "TermLeave"
    ];
    pattern = "*";
    command = "if &buftype !=# 'nofile' | checktime | endif";
  };

  searchCommandLines = "[/?]";

  highlightMatchesWhileSearching = {
    event = "CmdlineEnter";
    pattern = searchCommandLines;
    command = "set hlsearch";
  };

  clearMatchesAfterSearch = {
    event = "CmdlineLeave";
    pattern = searchCommandLines;
    command = "set nohlsearch";
  };

  colorschemePlugin =pkgs.vimUtils.buildVimPlugin {
    name = "colorscheme";
    src = theme.apps.neovim.plugin;
  };
in
{
  imports = [
    ./blink-cmp.nix
    ./checkmate.nix
    ./clojure.nix
    ./knave.nix
    ./lsp.nix
    ./lualine.nix
    ./mini.nix
    ./neo-tree.nix
    ./noice.nix
    ./snacks.nix
    ./treesitter.nix
  ];

  programs.nixvim = {
    enable = true;
    defaultEditor = true;

    globals.mapleader = " ";

    clipboard = {
      register = "unnamedplus";
      providers.wl-copy.enable = true;
    };

    opts = {
      confirm = true;
      showmode = false;
      showcmd = false;
      number = true;
      relativenumber = false;
      cursorline = true;
      shiftwidth = 2;
      tabstop = 2;
      expandtab = true;
      fillchars.eob = " ";
      signcolumn = "yes";
      wrap = false;
      hlsearch = false;
    };

    plugins.gitsigns.enable = true;

    extraPlugins = [ colorschemePlugin ];

    extraConfigLuaPre = theme.apps.neovim.setup;

    extraFiles = lib.optionalAttrs theme.apps.neovim.transparentBackground {
      "plugin/after/transparency.lua".source = ./transparency.lua;
    };

    autoCmd = [
      trimTrailingWhitespaceOnSave
      reloadFileChangedOutside
      highlightMatchesWhileSearching
      clearMatchesAfterSearch
    ];

    keymaps = [
      {
        mode = "i";
        key = "jj";
        action = "<Esc>";
      }
      {
        mode = "n";
        key = "<cr>";
        action = "o<Esc>";
      }
      {
        mode = "n";
        key = "<C-h>";
        action = "<C-w>h";
        options.desc = "Go to left window";
      }
      {
        mode = "n";
        key = "<C-j>";
        action = "<C-w>j";
        options.desc = "Go to lower window";
      }
      {
        mode = "n";
        key = "<C-k>";
        action = "<C-w>k";
        options.desc = "Go to upper window";
      }
      {
        mode = "n";
        key = "<C-l>";
        action = "<C-w>l";
        options.desc = "Go to right window";
      }
      {
        mode = [
          "n"
          "i"
          "v"
          "c"
        ];
        key = "<F1>";
        action = "<Nop>";
        options.desc = "Leave F1 to Voxtype push-to-talk";
      }
    ];
  };

  xdg.desktopEntries.nvim = {
    name = "Neovim";
    exec = "nvim %F";
    terminal = true;
    noDisplay = true;
  };
}
