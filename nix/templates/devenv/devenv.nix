{
  pkgs,
  # lib,
  # config,
  # inputs,
  ...
}:

{
  packages = with pkgs; [ git ]; # : <https://devenv.sh/packages/>

  # languages.rust.enable = true; # : <https://devenv.sh/languages/>

  env.GREET = "devenv"; # : <https://devenv.sh/basics/>
  scripts.hello.exec = "echo hello from $GREET "; # : <https://devenv.sh/scripts/>
  enterShell = /* sh */ ''
    # : <https://devenv.sh/basics/>
    hello         # Run scripts directly
    git --version # Use packages
  '';

  # processes.dev.exec = "${lib.getExe pkgs.watchexec} -n -- ls -la"; # : <https://devenv.sh/processes/>

  # tasks = {
  #   # : <https://devenv.sh/tasks/>
  #   "myproj:setup".exec = "mytool build";
  #   "devenv:enterShell".after = [ "myproj:setup" ];
  # };
  enterTest = /* sh */ ''
    # : <https://devenv.sh/tests/>
    echo "Running tests"; git --version | grep --color=auto "${pkgs.git.version}"
  '';

  # git-hooks.hooks.shellcheck.enable = true; # : <https://devenv.sh/git-hooks/>

  # See full reference at <https://devenv.sh/reference/options/>
}
