{
  pkgs,
  ...
}:
{
  projectRootFile = "flake.nix";
  programs = {
    ## Formatters
    nixfmt = {
      # enable = pkgs.lib.meta.availableOn pkgs.stdenv.buildPlatform pkgs.nixfmt-rfc-style.compiler;
      # package = pkgs.nixfmt-rfc-style;
      enable = true;
      package = pkgs.nixfmt-rs;
      indent = 2;
    };
    stylua = {
      enable = true;
      settings = {
        indent_width = 2;
        indent_type = "Spaces";
        collapse_simple_statement = "Always"; # TEST
        call_parentheses = "Always";
      };
    };
    prettier = {
      enable = true;
      settings.editorconfig = true;
    };
    shfmt = {
      enable = true;
      useEditorConfig = true;
    };

    ## Linters
    ruff = {
      check = true;
      format = true;
    };
    ## (processes = {}; ? Can run in backgound and lint on file-change)

    # autocorrect = {}; # TODO: Seems interesting...?
    # typos = {};       ## another similar

    deadnix = {
      enable = true;
      no-lambda-arg = true;
      no-lambda-pattern-names = true;
    };

    ## WARN Works... finnically
    # nixf-diagnose = {
    #   enable = true;
    #   autoFix = false;
    # };

    shellcheck.enable = true;
  };

  settings = {
    excludes = [ "secrets/*" ];
    formatter = {
      shellcheck.options = [
        "-s"
        "bash"
      ];
      ruff-check.priority = 1;
      ruff-format.priority = 2;
      nixfmt.excludes = [ "_*" ];
    };
  };
}
