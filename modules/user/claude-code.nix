{
  claude-code,
  system,
  ...
}: {
  programs.claude-code = {
    enable = true;
    # Use claude-code-nix flake input, which updates faster than nixpkgs
    package = claude-code.packages.${system}.default;
  };
}
