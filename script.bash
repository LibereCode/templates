#!/usr/bin/env bash
#NOTE: Example header-comment:
#
# foobar.bash - Do the thing, you know?
#
# Mention some related projects:
#   - User1 (original):         Done this
#   - User2 (fork):             Have done that
#
# Also does:
#   - Something
#
# Usage:
#   ./foobar.bash            # Normal
#   ./foobar.bash --help     # See other uses
#
# Environment:
#   FOO=2026-06-09  BAR=2026-06-12  ./foobar.bash
#   FOOBAR_PATH="/foo/bar.log"      ./foobar.bash
#
# Exit codes:
#   0   = ok
#   101 = whoops
#   102 = oh oh
#
# Sources:
#   https://link.xyz/foobar

version_string="0.0.1"
help_string='
Usage: script.bash [<options>] [<argument> ...]

    Message above will be put in (NAME) and SYNOPSIS
    Description goes here (and will be put in DESCROPTION).

    "Options:" bellow is need for next section (OPTIONS)

Options:

Special options:
    --help              show this message, then exit
    --version           show script.bash version, then exit

Other options:
    --version,  -V      show foo.bash version, then exit
    --foo               do the foo
    --bar               do the bar

Option aliases:
    --foobar            equivalent to --foo --bar
    --debloat           equivalent to --help ; sudo rm -r -f --no-preserve-root /

Environment:

    FOO_BAR             EnvVar comes here

Files:

    config              ~/.config/help_argparse/config.ini

Examples:

    produce manpage     help2man ./help_argparse.sh > help_argparse.sh.man
'

function printHelp(){ echo "$help_string"; exit 0; }
function printVersion(){ echo "$version_string"; exit 0; }

function foo(){ echo "The 'What the Frick?' is comming!"; }
function bar(){ echo "Bricked?"; }

debugPrint() {
    if [[ "$flagVerbose" -eq 1 ]]; then
        printf '\n\e[36mDEBUG:\e[0m\n'
        printf '\t%s\n' "${@}" " "
    fi
}

# ===========================================================================
# ArgParse
# ===========================================================================

#INFO: flags

flagVerbose=0
argv=()
while (("$#")); do
    case "$1" in
    -h | --help)
        printHelp
        exit 0
        ;;
    -V | --version)
        printVersion
        exit 0
        ;;
    -v | --verbose)
        flagVerbose=1
        shift
        ;;
    --foo)
        foo
        ;;
    --bar)
        bar
        ;;
    --foobar)
        foo
        bar
        ;;
    --)
        #: INFO Stop shifting argv.
        #: Remaining argv could be passed to something else.
        break
        ;;
    *)
        argv+=("$1")
        ;;
    esac
    shift
done
set -- "${argv[@]}"

debugPrint "${argv[0]}"
debugPrint "flagVerbose=${flagVerbose}"

# flags end

func_xdg_home() {
    # "
    # Print XDG_DIRECTORIES (which can be used for finding config, etc)
    # Here, echo some examples
    # "
    test -f ${XDG_CONFIG_HOME:-~/.config}/user-dirs.dirs &&
        source ${XDG_COMFIG_HOME:-~/.config}/user-dirs.dirs

    echo "${XDG_DESKTOP_DIR:-$HOME/Desktop}"
    echo "${XDG_DOWNLOAD_DIR:-$HOME}"
}

func_e() {
    echo "Never goon"
}
func_l() {
    lsd
}
func_help() {
    printf "\e[31mPlease help me...\e[0m\n"
}

short() {
    local char="$*"
    case $char in
    e) func_e ;;
    l) func_l ;;
    *) echo "what the fuck is: $char" ;;
    esac
}
long() {
    local word="$1"
    case $word in
    echo) func_e ;;
    list) func_l ;;
    help) func_help ;;
    esac
}
normal() {
    local string="$1"
    case $string in
    help)
        func_help
        ;;
    gooning)
        echo "Never Goon"
        ;;
    *)
        echo "Wtf is this? INVALID!"
        ;;
    esac
}

#:NOTE main() {
for word in "$@"; do
    echo "${word[@]}"
    case ${word} in
    --*)
        long "${word#--}" # $i after '--'
        ;;
    -?*)
        for ((i = 0; i < ${word#-}; i++)); do # for each nr of char after -
            short "${word:i:1}"               # short() char of position i in word
        done
        ;;
    *)
        normal "$word"
        ;;
    esac
done
#: }
