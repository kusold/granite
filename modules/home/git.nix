# Git/GitHub tools configuration
# Exports: flake.modules.homeManager.git
{ ... }:
{
  flake.modules.homeManager.git =
    { ... }:
    {
      programs.gh.enable = true;
      # kusold/dotfiles (chezmoi) owns gh's config.yml so it works without home-manager.
      # hosts.yml is left to `gh auth login`: it is per-machine login state.
      xdg.configFile."gh/config.yml".enable = false;
      programs.gh-dash.enable = true;
    };
}
