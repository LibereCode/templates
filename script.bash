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

printHelp() {
    printf "%s\n" \
        "Usage: $0 [OPTIONS]" \
        " OPTIONS:" \
        " --verbose, -v             Verbose output" \
        " --version, -V             Print Version (and exit)" \
        " --help,    -h             Show this help (and exit)"
}

printVersion() {
    foobarVersion="v1.0"
    printf "%s\n" \
        "$0 Version:" \
        "$foobarVersion"
}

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
    *)
        argv+=("$1")
        shift
        ;;
    esac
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

main() {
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
}

main "$@"
