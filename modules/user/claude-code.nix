{
  llm-agents,
  system,
  ...
}: {
  programs.claude-code = {
    enable = true;
    # Use llm-agents flake input, which updates faster than nixpkgs
    package = llm-agents.packages.${system}.claude-code;
  };
}
