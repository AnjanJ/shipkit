---
description: "Run the change: start this Rails app on a free port, make one request, stop it, and report the script's line. TRIGGER when: a task or the user asks to check a change in the running app. DO NOT TRIGGER when: only tests were asked for, or the project has no Rails server."
user-invocable: true
argument-hint: "<path, e.g. /up>"
---

# /verify — run the change

Path: $ARGUMENTS (the path the task names).

1. The script is `<plugin root>/scripts/verify-run.sh`. The root is in this session's
   `shipkit: plugin root is …` line, or in `~/.claude/shipkit/plugin-root`.
2. Run `sh "<root>/scripts/verify-run.sh" --start 'bin/rails server -b 127.0.0.1 -p "$PORT"'
   --request <path> --env RAILS_ENV=<env> --timeout 60`, where `<env>` is the environment the
   task names, `test` when it names none. Add any other `--env` the task names.
3. Rails takes the port from `-p`; a project whose `config/puma.rb` binds a fixed port reads
   `NOT-READY` or `EXITED`. Report that line and the config line. Do not edit config to make it
   run.
4. Report the script's first line as printed, with the lines under it. `RAN` is not a pass:
   read the status and the body. On `NOT-READY` or `EXITED`, report that line and the output
   under it, and do not say the change was checked. Never report a run you did not make.
