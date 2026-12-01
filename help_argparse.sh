#!/usr/bin/env bash

#INFO: This is compatible with help2man:
## $ help2man ./help_argparse.sh

version_string="0.0.1"
help_string='
Usage: foo.bash [<options>] [<argument> ...]

    Message above will be put in (NAME) and SYNOPSIS
    Description goes here (and will be put in DESCROPTION).

    "Options:" bellow is need for next section (OPTIONS)

Options:

Special options:
    --help              show this message, then exit
    --version           show foo.bash version, then exit

Other options:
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

function help(){ echo "$help_string"; exit 0; }
function version(){ echo "$version_string"; exit 0; }
function foo(){ echo "The 'What the Frick?' is comming!"; }
function bar(){ echo "Bricked?"; }

function argparse(){
    [ ! -n "$*" ] && help && exit 0
    while [ -n "$1" ]; do
        case "$1" in
            --help|-h) help ;;
            --version|-V) version ;;
            --foo|-f) foo ;;
            --bar|-b) bar ;;
            --foobar)
                foo
                bar
                ;;
            --debloat)
                echo "Just no"
                exit 101
                ;;
            --)
                #INFO: Stop shifting argv.
                ## Remaining argv could be passed to something else.
                break
                ;;
            *) echo "$1" ;;
        esac
        shift 1
    done
}

argparse "$@"
