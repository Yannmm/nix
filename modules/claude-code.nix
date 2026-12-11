{ config, pkgs, ... }:

{
  home.packages = [
    pkgs.claude-code
  ];

  # ~/.claude/settings.json is owned by CC Switch (providers, plugins,
  # marketplaces, MCP, skills). Don't manage it here, or every rebuild
  # and every provider switch will clobber each other.

  home.file.".claude/agents".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/.config/nix/dotfiles/claude/agents";
}