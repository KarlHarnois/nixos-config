{ lib, pkgs, ... }:

let
  toml = pkgs.formats.toml { };

  claudeAgent = {
    name = "claude-personal";
    command = "claude";
    args = [
      "--name"
      "{name}"
    ];
    env = [ "ANTHROPIC_API_KEY" ];
    set_env = {
      CLAUDE_CODE_NATIVE_CURSOR = "1";
      KNAVE_BUILD_SLOTS = "4";
    };
    prompt_args = [ "{prompt}" ];
    plan_args = [
      "--permission-mode"
      "plan"
    ];
    resume_args = [ "--continue" ];
    startup_input = [ "/color" ];
    rename_input = [ "/rename {name}" ];
  };

  claudeWorkAgent = lib.recursiveUpdate claudeAgent {
    name = "claude-work";
    set_env.CLAUDE_CONFIG_DIR = "~/.claude-work";
  };

  opencodeAgent = {
    name = "opencode";
    command = "opencode";
    env = [ "OPENAI_API_KEY" ];
    prompt_args = [ "--prompt={prompt}" ];
    plan_args = [
      "--agent"
      "plan"
    ];
    resume_args = [ "--continue" ];
  };

  settings.agents = [
    claudeAgent
    claudeWorkAgent
    opencodeAgent
  ];
in
{
  xdg.configFile."ringleader/config.toml" = {
    force = true;
    source = toml.generate "ringleader-config.toml" settings;
  };
}
