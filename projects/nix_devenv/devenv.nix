{
  pkgs,
  lib,
  config,
  ...
}:
{
  # https://devenv.sh/basics/
  env.GREET = "devenv";

  # https://devenv.sh/packages/
  packages = with pkgs; [
    git
    tuxedo
  ];

  # https://devenv.sh/languages/
  languages = {
    nix.enable = true;
    lua.enable = true;
  };

  ## $ devenv up
  ## integrate with `nix flake check` ?
  processes = {
    list_changes.exec = "${lib.getExe pkgs.watchexec} -n -- ls -la";
    git_add = {
      exec = "git add .";
      cwd = "${config.git.root}";
      watch = {
        paths = [ ./modules ];
        extensions = [ "nix" ];
      };
    };
  };

  # https://devenv.sh/services/
  # services.postgres.enable = true;

  files = {
    ".editorconfig" = {
      copyMode = "copy";
      ini = {
        "*" = {
          indent_size = 2;
          indent_type = "space";
        };
        "*.py" = {
          indent_size = 4;
        };
        "*.{json{,c},toml,y{,a}ml}" = {
          charset = "utf-8";
        };
      };
    };
  };

  # https://devenv.sh/scripts/
  scripts.hello.exec = ''
    echo hello from $GREET
  '';

  # https://devenv.sh/basics/
  enterShell = ''
    hello         # Run scripts directly
    git --version # Use packages
  '';

  # https://devenv.sh/tasks/
  ## NOTE Interesting parts:
  ## git_integration ; processes-integration ; execIf ; namespace ; fav-language
  tasks = {
    # "myproj:setup".exec = "mytool build";
    # "devenv:enterShell".after = [ "myproj:setup" ]; # INFO <- `$ devenv shell` hook

    ## INFO Lua experiment
    "lua-experiment:hello" = {
      exec = ''
        print([[Hello (lua-print, btw) Moon! git root == ${config.git.root}]])
      '';
      package = config.languages.lua.package;
      cwd = "${config.git.root}";
    };
    "lua-experiment:cwd" = {
      exec = ''
        os.execute([[echo "This will show PWD (sh-echo inside lua-os.execute, btw): $PWD"]])
      '';
      package = config.languages.lua.package;
      cwd = "${config.git.root}";
    };

    ## TEST rebuild.sh with devenv.nix
    "rebuild-pre:info" = {
      exec = ''
        echo "(rebuild:info, btw) TEST: bin/rebuild.sh, but with devenv.sh ; PWD == $PWD"
      '';
      cwd = "${config.git.root}";
    };
    "rebuild-pre:git-pull" = {
      exec = "git pull";
      cwd = "${config.git.root}";
    };
    "rebuild-pre:treefmt" = {
      exec = "treefmt";
      cwd = "${config.git.root}";
      after = [ "rebuild-pre:git-pull@succeeded" ];
    };
    "rebuild-pre:git" = {
      exec = ''
        timestamp="$(date '+%s')"
        echo $timestamp >> .timestamp.log
        git add .
        git commit -m "_: $timestamp"
        git status
      '';
      cwd = "${config.git.root}";
      after = [ "rebuild-pre:treefmt@succeeded" ];
    };
  };
  scripts.rebuild-pre = {
    exec = /* sh */ ''
      echo "A couple of pre-rebuild(-pre) stuff."
      devenv tasks run rebuild-pre --show-output
      ./bin/rebuild-devenv.sh
    '';
  };

  scripts.sops-update = {
    exec = /* sh */ ''
      cd ${config.git.root} || exit
      ${lib.getExe pkgs.sops} secrets/secrets.yaml
    '';
  };

  # https://devenv.sh/tests/
  enterTest = ''
    echo "Running tests"
    git --version | grep --color=auto "${pkgs.git.version}"
  '';

  #NOTE: First, add these to (devenv)inputs:
  # ```sh
  # devenv inputs add treefmt-nix github:numtide/treefmt-nix
  # devenv inputs add git-hooks github:cachix/git-hooks.nix
  # ```
  treefmt = {
    enable = true;
    config = import ./treefmt.nix; # <- NOTE This is cleaner (See also ./modules/format.nix)
  };
  git-hooks.hooks = {
    treefmt.enable = true;
  };

  # See full reference at https://devenv.sh/reference/options/
}
