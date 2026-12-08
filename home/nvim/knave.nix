{
  programs.nixvim = {
    filetype.extension.knv = "knave";

    extraConfigLua = ''
      vim.treesitter.language.register("clojure", "knave")
    '';
  };
}
