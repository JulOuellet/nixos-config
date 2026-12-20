{...}: {
  programs.oh-my-posh = {
    enable = true;
    enableZshIntegration = true;

    settings = {
      version = 3;
      final_space = false;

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
              template = "{{ if .Env.IN_NIX_SHELL }} nix {{ end }}";
            }
            {
              type = "path";
              style = "diamond";
              leading_diamond = "";
              trailing_diamond = " ";
              foreground = "#303446";
              background = "#8caaee";
              template = "  {{ .Path }} ";
              options = {
                style = "agnoster_short";
                max_depth = 3;
              };
            }
            {
              type = "git";
              style = "diamond";
              leading_diamond = "";
              trailing_diamond = " ";
              foreground = "#303446";
              background = "#ca9ee6";
              background_templates = [
                "{{ if .Working.Changed }}#e5c890{{ end }}"
                "{{ if .Staging.Changed }}#a6d189{{ end }}"
              ];
              template = " {{ .HEAD }}{{ if gt .Ahead 0 }} ↑{{ .Ahead }}{{ end }}{{ if gt .Behind 0 }} ↓{{ .Behind }}{{ end }}{{ if .Working.Changed }}  {{ .Working.String }}{{ end }}{{ if .Staging.Changed }}  {{ .Staging.String }}{{ end }} ";
              options = {
                branch_icon = " ";
                fetch_status = true;
              };
            }
            {
              type = "executiontime";
              style = "diamond";
              leading_diamond = "";
              trailing_diamond = " ";
              foreground = "#303446";
              background = "#81c8be";
              template = "  {{ .FormattedMs }} ";
              options = {
                threshold = 1000;
                style = "roundrock";
              };
            }
            {
              type = "status";
              style = "diamond";
              leading_diamond = "";
              trailing_diamond = " ";
              foreground = "#303446";
              background = "#e78284";
              template = " {{ .Code }} ";
            }
          ];
        }
      ];
    };
  };
}
