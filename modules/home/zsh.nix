# Zsh configuration
# Exports: flake.modules.homeManager.zsh
{ ... }:
{
  flake.modules.homeManager.zsh =
    { ... }:
    {
      programs.zsh.enable = true;

      # Ownership standard (see AGENTS.md): kusold/dotfiles (chezmoi) owns the
      # shell bootstrap files. Its ~/.zshenv sets ZDOTDIR and sources
      # hm-session-vars.sh itself, so zsh then reads $ZDOTDIR/.zshrc and
      # $ZDOTDIR/.zprofile — home-manager never writes ~/.zshenv or ~/.zshrc.
      home.file."./.zshenv".enable = false;
      home.file."./.zshrc".enable = false;
    };
}
