{ lib, osConfig, ... }:

let
  diffColors = osConfig.theme.apps.git;
in
{
  programs = {
    git = {
      enable = true;

      settings = {
        user = {
          name = "Karl Rivest Harnois";
          email = "karlrivestharnois@gmail.com";
        };

        core = {
          editor = "nvim";
          pager = "less -+F -+X";
        };

        alias = {
          w = "worktree";
          wa = "worktree add";
          wr = "worktree remove";
          aa = "add --all";
          b = "branch";
          c = "commit";
          co = "checkout";
          ds = "diff --staged";
          fp = "push origin HEAD --force-with-lease";
          p = "push origin HEAD";
          s = "status";
        };

        rebase.autosquash = true;

        url."git@github.com:".pushInsteadOf = "https://github.com/";

        color.diff = lib.mkIf (diffColors != null) {
          new = diffColors.added.hex;
          old = diffColors.removed.hex;
        };
      };
    };

    gh = {
      enable = true;
      settings.git_protocol = "ssh";
    };

    lazygit.enable = true;
  };
}
