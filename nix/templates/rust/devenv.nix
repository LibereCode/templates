{
  pkgs,
  lib,
  # config,
  # inputs,
  ...
}:
let
  indent_size = 4;
  # editorconfig = fromTOML ./.editorconfig;
  # inherit (editorconfig."*.{rs}") indent_size;
in
{
  packages = with pkgs; [
    # : <https://devenv.sh/packages/>
    git
    bacon
  ];

  # https://devenv.sh/languages/
  languages.rust = {
    enable = true;
    # channel = "nightly";
    components = [
      "rustc"
      "cargo"
      "rustfmt"
      "rust-analyzer"

      "clippy"
      # "miri"
    ];
  };

  files = {
    # : <https://devenv.sh/creating-files/>
    ".editorconfig" = {
      ini = {
        "*.{rs}" = {
          inherit indent_size;
          indent_type = "space";
        };
      };
      copyMode = "copy";
    };
    ".test.sh" = {
      text = /* sh */ ''
        #!/bin/sh
        cargo test
      '';
      copyMode = "copy";
    };
  };

  #env.GREET = "devenv"; # : <https://devenv.sh/basics/>
  enterShell = /* sh */ "git --version # Use packages/scripts"; # : <https://devenv.sh/basics/>

  enterTest = /* sh */ ''
    # : <https://devenv.sh/tests/>
    # : 1. Run below; 2. Run ./.test.sh
    echo "Running tests"; git --version | grep --color=auto "${pkgs.git.version}"
  '';
  processes = {
    # : https://devenv.sh/processes/
    dev.exec = "${lib.getExe pkgs.watchexec} -n -- ls -la";
    clippy.exec = "cargo clippy";
    clippy-pedantic.exec = "${lib.getExe pkgs.watchexec} -n -- clippy-pedantic";
  };
  scripts.clippy-pedantic.exec = "cargo clippy -- -W clippy::pedantic";
  tasks = {
    # : <https://devenv.sh/tasks/>
    # "devenv:enterShell".after = [ "myproj:setup" ];
    "checks:cargo".exec = "cargo check"; # TEST
  };

  /*
    TODO Add treefmt and git-hook to devenv-inputs
    ```sh
    devenv inputs add git-hooks github:cachix/git-hooks.nix
    devenv inputs add treefmt-nix github:numtide/treefmt-nix
    ```
  */
  treefmt = {
    enable = true;
    config = {
      programs = {
        nixfmt.enable = true;
        # nixfmt.indent = indent_size;
        rustfmt.enable = true;
        # zizmore.enable = true; # Static Analyzer for GitHub-Actions
      };
    };
  };
  # https://devenv.sh/git-hooks/
  git-hooks.hooks = {
    treefmt.enable = true;
    clippy.enable = true;
  };

  # See full reference at <https://devenv.sh/reference/options/>
}
