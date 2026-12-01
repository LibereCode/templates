% TEST-SCRIPT(1) test-script 1.0 | User Commands

# NAME

pandoc2man - Convert pandoc-markdown to a man-page

# SYNOPSIS

`pandoc` [*NAME*]  [`-s` | `--standalone`]  [`-t` "man" | `--to` "man"] [`-o` *NAME* | `--output` *NAME*]

`pandoc` (`-h` | `--help`)

# DESCRIPTION

**pandoc** can convert way more, but here it is _markdown_ -> _man_

# OPTIONS

`-o` _NAME_, `--output` _NAME_
: Output filename.

`-t` "man", `--to` "man"
: Convert to man.

`-s` _NAME_, `--standalone` _NAME_
: Use pandoc markdown, I think.

`-h`, `--help`
: Display command usage and exit.

# EXAMPLES

Print the default greeting:

    pandoc ./foobar  -s  -t man -o foobar.1
