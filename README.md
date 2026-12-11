# Plugin for ZSH who display Terraform workspace

Plugin creates a global variable `pr_terraform` with the current Terraform workspace. It is shown in a directory that has a `.terraform` directory in it or in any parent. The workspace is read from `.terraform/environment` without running terraform; when the file is missing the workspace is `default`.

### Example

```sh
PROMPT='$pr_terraform ...REST OF PROMPT'
```

## Settings

Set these before the prompt is drawn; they are read on every prompt.

| Variable | Default | Description |
|---|---|---|
| `PR_TERRAFORM_SYMBOL` | `󱁢` | Symbol before the workspace name (nf-md-terraform, U+F1062) |

## Installation

### This plugin depends on [zsh-helpers](https://github.com/zpm-zsh/helpers) and [zsh-colors](https://github.com/zpm-zsh/colors)

If you use [zpm](https://github.com/zpm-zsh/zpm) you don't need to do anything.

### If you use my [ZPM](https://github.com/zpm-zsh/zpm)

* Add `zpm load zpm-zsh/pr-terraform` into your `.zshrc`
