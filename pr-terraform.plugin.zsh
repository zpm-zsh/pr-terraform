#!/usr/bin/env zsh

0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

: ${PR_TERRAFORM_SYMBOL:='󱁢'}

if (( $+functions[zpm] )); then zpm load zpm-zsh/colors; fi

typeset -g pr_terraform=''

function _pr_terraform() {
  pr_terraform=''

  # Nearest .terraform directory up the tree; TF_WORKSPACE wins over its environment file.
  local dir=$PWD workspace=default
  while [[ ! -d $dir/.terraform && $dir != / ]]; do
    dir=${dir:h}
  done
  [[ -d $dir/.terraform ]] || return 0
  if [[ -n $TF_WORKSPACE ]]; then
    workspace=$TF_WORKSPACE
  elif [[ -r $dir/.terraform/environment ]]; then
    workspace=${"$(<$dir/.terraform/environment)"//$'\n'/}
    [[ -n $workspace ]] || workspace=default
  fi

  pr_terraform=" %{${c[magenta]}${c[bold]}%}${PR_TERRAFORM_SYMBOL//\%/%%}%{${c[reset]}%} %{${c[magenta]}${c[bold]}%}${workspace//\%/%%}%{${c[reset]}%}"
}

autoload -Uz add-zsh-hook
add-zsh-hook chpwd _pr_terraform
add-zsh-hook precmd _pr_terraform
_pr_terraform
