#!/usr/bin/env zsh

0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

: ${PR_TERRAFORM_SYMBOL:='󱁢'}

if (( $+functions[zpm] )); then
  zpm load zpm-zsh/colors
  zpm load zpm-zsh/helpers
fi

typeset -g pr_terraform=''

function _pr_terraform() {
  pr_terraform=''

  is-recursive-exist .terraform || return 0

  # Nearest .terraform directory up the tree; its environment file holds the workspace.
  local dir=$PWD workspace=default
  while [[ ! -d $dir/.terraform && $dir != / ]]; do
    dir=${dir:h}
  done
  [[ -d $dir/.terraform ]] || return 0
  if [[ -r $dir/.terraform/environment ]]; then
    workspace=${"$(<$dir/.terraform/environment)"//$'\n'/}
    [[ -n $workspace ]] || workspace=default
  fi

  pr_terraform=" %{${c[magenta]}${c[bold]}%}${PR_TERRAFORM_SYMBOL//\%/%%}%{${c[reset]}%} %{${c[magenta]}${c[bold]}%}${workspace//\%/%%}%{${c[reset]}%}"
}

autoload -Uz add-zsh-hook
add-zsh-hook chpwd _pr_terraform
add-zsh-hook precmd _pr_terraform
_pr_terraform
