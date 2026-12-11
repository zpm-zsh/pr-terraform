#!/usr/bin/env zsh
source "${PROMPT_BUILDER:?set PROMPT_BUILDER to a zpm-zsh/prompt-builder checkout}/ci/harness.zsh"

load_plugin colors

local root="$(mktemp -d)"
trap 'command rm -rf "$root"' EXIT
mkdir -p "$root/proj/.terraform" "$root/proj/sub/dir" "$root/plain"

cd "$root/plain"
load_plugin pr-terraform

run_hooks
assert_eq '' "$pr_terraform" 'hidden without a .terraform directory'

cd "$root/proj"
run_hooks
assert_match 'default' "$(plain "$pr_terraform")" 'default workspace without an environment file'
assert_match '^ ' "$pr_terraform" 'segment starts with one space'

print staging >| "$root/proj/.terraform/environment"
run_hooks
assert_match 'staging' "$(plain "$pr_terraform")" 'workspace read from .terraform/environment'

cd "$root/proj/sub/dir"
run_hooks
assert_match 'staging' "$(plain "$pr_terraform")" 'found from a subdirectory'

PR_TERRAFORM_SYMBOL='%'
run_hooks
assert_eq 0 "$(plain "$pr_terraform" | grep -c '%{')" 'a literal % does not open a prompt escape'
PR_TERRAFORM_SYMBOL=X
run_hooks
assert_match 'X staging' "$(plain "$pr_terraform")" 'symbol set after load takes effect'

export TF_WORKSPACE=fromenv
run_hooks
assert_match 'fromenv' "$(plain "$pr_terraform")" 'TF_WORKSPACE wins over the environment file'
unset TF_WORKSPACE

harness_finish
