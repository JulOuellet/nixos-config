{
  llm-agents,
  system,
  ...
}: {
  programs.codex = {
    enable = true;
    # Use llm-agents flake input, which updates faster than nixpkgs
    package = llm-agents.packages.${system}.codex;
  };
}
