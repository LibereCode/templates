#!/usr/bin/env bash

#INFO: SymLink all directories (excluding .hidden) in `$(dirname script)` to
#   to ../ (backing up existing dir to dir.old OR removing existing links)

cd "$(dirname "${0}")" || return 1
for i in *
do
    if [[ -d "${i}" ]]
    then
        dest="${XDG_CONFIG_HOME:-$HOME/.config}/${i}"
        if [[ -L "${dest}" ]]; then
            rm -v "${dest}"
            # echo "DEBUG: rm -v ${dest}"
        elif [[ -d "${dest}" ]]; then
            mv -v "${dest}"{,.old}
            # echo "DEBUG mv -v" "${dest}"{,.old}
        fi
        ln -sv "${PWD}/${i}" "${dest}"
        # echo "DEBUG: ln -sv ${PWD}/${i} ${dest}"
    fi
done
