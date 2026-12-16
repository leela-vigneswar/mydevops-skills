---
name: shell-script
description: Write or fix Linux shell scripts in the JoinDevOps (DAWS 90s) style. Use for any .sh file, server setup or install automation, log cleanup, systemd service setup, or AWS CLI instance scripts.
---

# Shell scripts, JoinDevOps style

## Templates (in `templates/`)
| Task | Read |
|---|---|
| Multi-component project (preferred) | `project/common.sh`, then the closest `project/NN-component.sh` |
| One self-contained script | `standalone-component.sh` |
| Housekeeping (old logs, loops over files) | `utility-script.sh` |
| Create or delete EC2 + Route53 records | `project/roboshop-v2.sh` |
| systemd unit, yum repo, nginx | `project/*.service`, `*.repo`, `nginx.conf` |

## Layout
Flat folder: `common.sh`, `01-mongodb.sh` ... `10-frontend.sh` (two-digit prefix gives run order), with `.service`, `.repo` and `.conf` files beside them.

## Rules
- `#!/bin/bash`, 4-space indent.
- `LOGS_FOLDER="/var/log/<project>"`, `LOGS_FILE="$LOGS_FOLDER/$0.log"`, `SCRIPT_DIR=$PWD`, `USERID=$(id -u)`, colours `R G Y N`, `TIMESTAMP`.
- Root check first. Every important command is followed by `VALIDATE $? "message"`. Command output goes to the log with `&>>$LOGS_FILE`.
- No `set -e` or `trap` in component scripts.
- Globals `UPPER_SNAKE`; functions `lower_snake(){` (`VALIDATE` is the exception).
- Re-runnable: check before creating users or loading schema, and print `SKIPPING`.
- A component script in the common.sh style is short: set `app_name`, `source ./common.sh`, `check_root`, call the setup functions, `print_total_time`.

## Running scripts that need a password
The script asks for the password with `read -r -s -p`, so nothing is stored in the file. Run it as `sudo sh 03-mysql.sh` and type the password when asked.

## Known gaps in the class code (do not spread them)
- `VALIDATE` only checks the last command before it; place it right after the command that matters.
- `TIMESTAMP` is set once at start, so every log line shows the start time.

## How to work
Every template is a Markdown file named after the real file plus `.md` (for example `common.sh.md` holds `common.sh`). The code is inside the code block. Name the files you write without `.md` and without the code fence.

1. Find the closest file in `${CLAUDE_PLUGIN_ROOT}/skills/shell-script/templates/` and **read it before writing**. Copy its structure, naming, ordering, indentation and comment voice. Change only what the task needs.
2. Write only what was asked. Do not add features, folders, tools or "best practice" extras the templates do not have. If something is genuinely risky, mention it in one line after the code.
3. If the templates do not cover the task, say so, then follow the conventions below as closely as possible.

## Placeholders and secrets (always)
- `<NAME>` (or `YOUR_NAME` inside shell scripts) marks a value the student must fill in: domain, zone ID, AWS account ID, region, AMI, Git org, state bucket, registry. Never invent a value. After writing code, list the placeholders used.
- Never write a real password, token or key into code. Use a prompt, a placeholder, a `sensitive` variable, SSM Parameter Store or CI secrets, as shown in the templates.
- The class repos hardcode some of these for lab convenience. When you use the safer form, tell the student in one line what differs from class.
