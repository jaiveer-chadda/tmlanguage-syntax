#!/usr/bin/env zsh

function () {
  local -r NL=$'\n' HT=$'\t'

  # the project root (i.e. `$CS/VS_Code/grammars/tmlanguage-syntax`)
  local -r root="${${(%):-%x}:a:h:h}"

  local -ra jsonc_files=( "$root"/source/*/tmLanguage.jsonc )

  local jsonc json contents
  for jsonc in "${(@)jsonc_files}"; {
    # remove all comments and trailing commas
    contents="$( npx strip-json-comments-cli "$jsonc" )" || return $?

    # remove trailing spaces & excess newlines
    contents="${(*)contents//[ $HT]##($NL|(#e))/$NL}"
    contents="${(*)${(*)contents//$NL(#c3,)/$NL$NL}/#$NL##}"

    # convert `"$root"/source/···/tmLanguage.jsonc`
    #   to    `"$root"/build/···.tmLanguage.json`
    json="${jsonc:h:h:h}/build/${jsonc:h:t}.${${jsonc:t}%c}"

    echo -nE - "$contents" >| "$json"
  }
}
