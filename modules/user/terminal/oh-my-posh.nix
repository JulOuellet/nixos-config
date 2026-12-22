{...}: {
  programs.oh-my-posh = {
    enable = true;
    enableZshIntegration = true;

    settings = {
      version = 4;
      final_space = true;

      transient_prompt = {
        background = "transparent";
        foreground = "#a5adce";
        template = "{{ if eq .AbsolutePWD .Env.HOME }}~{{ else }}{{ .Folder }}{{ end }} · ";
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
              template = " {{ if .Segments.Git.RepoName }}{{ .Folder }}{{ else }}{{ .Path }}{{ end }}";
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
              template = "  {{ if .UpstreamIcon }}{{ .UpstreamIcon }} {{ end }}{{ .HEAD }}{{ if .BranchStatus }} <#81c8be>{{ .BranchStatus }}</>{{ end }}{{ if .Working.Changed }} <#e5c890> {{ .Working.String }}</>{{ end }}{{ if .Staging.Changed }} <#a6d189> {{ .Staging.String }}</>{{ end }}";
              options = {
                branch_icon = "";
                fetch_status = true;
                fetch_upstream_icon = true;
              };
            }
            {
              type = "root";
              style = "plain";
              foreground = "#e78284";
              template = " ";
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
        {
          type = "rprompt";
          alignment = "right";
          segments = [
            {
              type = "node";
              style = "plain";
              foreground = "#a6d189";
              template = " ";
              options = {
                display_mode = "files";
                fetch_package_manager = false;
                home_enabled = false;
              };
            }
            {
              type = "go";
              style = "plain";
              foreground = "#8caaee";
              template = " ";
            }
            {
              type = "python";
              style = "plain";
              foreground = "#e5c890";
              template = " ";
              options = {
                display_mode = "files";
                fetch_virtual_env = false;
              };
            }
            {
              type = "shell";
              style = "plain";
              foreground = "#a5adce";
              template = "{{ .Name }}  ";
            }
            {
              type = "time";
              style = "plain";
              foreground = "#a5adce";
              template = ''{{ .CurrentDate | date "15:04:05" }}'';
            }
          ];
        }
      ];
    };
  };
}
