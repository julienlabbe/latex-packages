#!/usr/bin/env sh
#
# extract list index entries for altsubsup package
#
# Copyright (C) 2023-2026 by Julien Labbé <Julien.Labbe@univ-grenoble-alpes.fr>
#
# This file may be distributed and/or modified under the conditions of the
# LaTeX Project Public License (LPPL), either version 1.3c of this license or
# (at your option) any later version. The latest version of this license is in
# the file https://www.latex-project.org/lppl.txt
#
# Reminder: command awk '!line[$0]++' remove duplicate lines

name=altsubsup
dir=..

## List of package options

rg -o -N --multiline --multiline-dotall '\\keys_define:nn.*\\ProcessKeyOptions' ${dir}/${name}.sty \
    | grep ',.*\.' -o \
    | sed 's/,\([[:alnum:]-]*\).*/\1/' \
    | sort \
    | uniq \
    > list-of-options.txt

## List of commands

rg --no-filename -oN '^[[:blank:]]*\\(New|Renew|Declare|Provide)\w*Command\s*\{\s*\\\w+' ${dir}/${name}.sty ${dir}/${name}-*.code.tex \
    | rg -o '\\\w+$' \
    | sed 's/^\\//' \
    > list-of-commands.txt

rg --no-filename -oN '\\altsubsup_[\w_:]+' ${dir}/${name}.sty ${dir}/${name}-*.code.tex \
    | sed 's/^\\//' \
    | sort \
    | uniq \
    >> list-of-commands.txt

## List of internal commands and variables

rg --no-filename -oN '\w*__altsubsup_[\w:_]+'  ${dir}/${name}.sty ${dir}/${name}-*.code.tex \
    | sort \
    | uniq \
    | rg -vN '_$' \
    | sed 's/__altsubsup/@@@@/' \
    > list-of-internals.txt

## List of keys

rg --no-filename -oN ',[\w-]+\s*\.[\w:]+\s*=' ${dir}/${name}.sty ${dir}/${name}-*.code.tex \
    | sed "s/,\([[:alnum:]-]*\).*/${name}\/\1/" \
    | sort \
    | uniq \
    > list-of-keys.txt
