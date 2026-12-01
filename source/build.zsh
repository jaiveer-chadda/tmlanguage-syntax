#!/usr/bin/env zsh

function () {
  # the project root (i.e. `$CS/VS_Code/grammars/tmlanguage-syntax`)
  local -r root="${${(%):-%x}:a:h:h}"
  local -r NL=$'\n' HT=$'\t'

  local -r jsonc_file="$root/source/tmlanguage.tmLanguage.jsonc"
  local -r  json_file="$root/build/tmlanguage.tmLanguage.json"

  local output_file=  # remove all comments and trailing commas
  output_file="$( npx strip-json-comments-cli "$jsonc_file" )" || return $?

  # remove trailing spaces & excess newlines
  output_file="${(*)output_file//[ $HT]##($NL|(#e))/$NL}"
  output_file="${(*)output_file//$NL(#c3,)/$NL$NL}"

  echo -nE - "$output_file" >| "$json_file"
}
