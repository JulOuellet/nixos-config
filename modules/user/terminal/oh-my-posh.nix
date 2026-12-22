{...}: {
  programs.oh-my-posh = {
    enable = true;
    enableZshIntegration = true;

    settings = {
      version = 3;
      final_space = true;

      transient_prompt = {
        background = "transparent";
        foreground = "#a5adce";
        template = "· ";
      };

      blocks = [
        {
          type = "prompt";
          alignment = "left";
          segments = [
            {
              type = "text";
              style = "plain";
              foreground = "#81c8be";
              template = "{{ if .Env.IN_NIX_SHELL }}nix {{ end }}";
            }
            {
              type = "path";
              style = "plain";
              foreground = "#8caaee";
              template = "{{ .Path }}";
              options = {
                style = "agnoster_short";
                max_depth = 3;
              };
            }
            {
              type = "git";
              style = "plain";
              foreground = "#ca9ee6";
              foreground_templates = [
                "{{ if .Working.Changed }}#e5c890{{ end }}"
                "{{ if .Staging.Changed }}#a6d189{{ end }}"
              ];
              template = "  {{ .HEAD }}{{ if gt .Ahead 0 }} <#81c8be>↑{{ .Ahead }}</>{{ end }}{{ if gt .Behind 0 }} <#81c8be>↓{{ .Behind }}</>{{ end }}{{ if .Working.Changed }} <#e5c890>{{ .Working.String }}</>{{ end }}{{ if .Staging.Changed }} <#a6d189>{{ .Staging.String }}</>{{ end }}";
              options = {
                branch_icon = "";
                fetch_status = true;
              };
            }
            {
              type = "status";
              style = "plain";
              foreground = "#a6d189";
              foreground_templates = ["{{ if .Error }}#e78284{{ end }}"];
              template = " ❯";
              options.always_enabled = true;
            }
          ];
        }
      ];
    };
  };
}
