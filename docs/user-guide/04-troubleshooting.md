# Troubleshooting Guide

Common issues and solutions when using Ralph for Claude Code.

---

## Exit Detection Issues

### Ralph Continues Looping When Work is Complete

**Symptoms**:
- Claude says "all tasks complete" in output
- Ralph continues to next loop instead of exiting
- `.response_analysis` shows `exit_signal: false` despite completion

**Cause**: Response analyzer failing to extract EXIT_SIGNAL from Claude output.

**Diagnosis**:
```bash
# Check if EXIT_SIGNAL was in Claude's output
grep -i "EXIT_SIGNAL" .ralph/logs/claude_output_YYYY-MM-DD_HH-MM-SS.log

# Check what response analyzer extracted
cat .ralph/.response_analysis | jq '.analysis.exit_signal'
```

**Solution**:
This was a known bug fixed in v0.11.5. Ensure you're using the latest version:
```bash
ralph --version
```

If on an older version, update Ralph:
```bash
cd ~/.ralph
git pull
```

**Workaround** (if update not possible):
Manually set exit signal:
```bash
echo '{"test_only_loops": [], "done_signals": [1, 2], "completion_indicators": [1, 2]}' > .ralph/.exit_signals
```

---

### Ralph Exits Prematurely (Work Not Complete)

**Symptoms**:
- Ralph exits after 2-3 loops
- Tasks in fix_plan.md still marked incomplete
- Exit reason: "completion_signals" or "project_complete"

**Cause**: Format mismatch between PROMPT.md instructions and actual fix_plan.md format.

**Diagnosis**:
```bash
# Check what exit signals were recorded
cat .ralph/.exit_signals

# Check fix_plan.md format
head -50 .ralph/fix_plan.md
```

**Common Issue**: PROMPT.md tells Claude to look for `passes: true/false` fields, but fix_plan.md uses:
- Markdown checkboxes: `[x]` / `[ ]`
- Status indicators: `✅ COMPLETE` / `🔄 IN PROGRESS`
- Progress counters: `"Total: X/Y (Z%)"`

**Solution**:
Update `.ralph/PROMPT.md` to match your actual fix_plan.md format.

**Example Fix**:
```markdown
# Before (incorrect):
**Exit when:** ALL tasks in @fix_plan.md show `passes: true`

# After (correct):
**Exit when:** Phase 1 shows "Total: 150/150 (100%)" in @fix_plan.md
```

**Reset and Relaunch**:
```bash
# Clear old exit signals
echo '{"test_only_loops": [], "done_signals": [], "completion_indicators": []}' > .ralph/.exit_signals

# Relaunch
ralph --monitor
```

---

## Timeout Issues

### Loop Times Out After 15 Minutes

**Symptoms**:
- Ralph log ends abruptly during loop execution
- No completion message or exit message
- Last log entry: "Live output mode enabled - showing Claude Code streaming..."
- Large output files (3+ MB) in `.ralph/logs/`

**Cause**: Task exceeded 15-minute timeout limit.

**Common Scenarios**:
- Creating large expert profiles (15KB+)
- Complex multi-file refactoring
- Extensive WebSearch campaigns
- Large code generation tasks

**Short-term Solution** (increase timeout):
Edit `~/.ralph/ralph_loop.sh` and change:
```bash
# Find this line (around line 200):
timeout 15m npx @anthropic/claude-code ...

# Change to:
timeout 30m npx @anthropic/claude-code ...
```

**Long-term Solution** (implement timeout handler):
Ralph should handle timeouts gracefully. This is tracked as a known issue - see "Known Issues" section below.

---

## Tool Access Issues

### Claude Can't Read/Write Files

**Symptoms**:
- Claude tries to use Read/Write tools
- Gets permission denied errors
- Falls back to using Task tool or Bash workarounds

**Cause**: Project `.ralphrc` file not configured with proper tool permissions.

**Solution**:
Create or update `.ralphrc` in your project root:
```bash
# Ralph Configuration
ALLOWED_TOOLS="Write,Read,Edit,Bash(git *),Bash(npm *),WebSearch,Task"
```

**Verify**:
```bash
# Check if .ralphrc exists
cat .ralphrc

# Check Ralph logs for permission denials
grep -i "permission" .ralph/logs/ralph.log
```

---

## Session Continuity Issues

### Ralph Loses Context Between Loops

**Symptoms**:
- Each loop starts fresh with no memory of previous work
- Claude rediscovers the same information repeatedly
- No session ID in logs

**Cause**: Session continuity disabled or session expired.

**Check Session Status**:
```bash
# Check if session tracking enabled
grep "session" .ralph/logs/ralph.log

# Check stored session ID
cat .ralph/.claude_session_id 2>/dev/null
```

**Solution**:
Ensure session continuity is enabled in `~/.ralph/ralph_loop.sh`:
```bash
CLAUDE_USE_CONTINUE=true
```

**Session Lifespan**: Sessions expire after 24 hours. If Ralph runs across multiple days, sessions will naturally reset.

---

## Performance Issues

### Ralph Running Very Slowly

**Symptoms**:
- Each loop takes 10+ minutes
- Excessive WebSearch queries
- Large output files (500KB+ per loop)

**Diagnosis**:
```bash
# Check loop durations
grep "Starting Loop" .ralph/logs/ralph.log
grep "Completed Loop" .ralph/logs/ralph.log

# Check API usage
grep "web_search_requests" .ralph/logs/claude_output*.log
```

**Common Causes**:
1. **Too many WebSearch queries** - Claude doing redundant research
2. **Large file reads** - Reading entire codebase repeatedly
3. **Complex reasoning** - Tasks requiring extensive analysis

**Solutions**:
1. **Limit task scope** in fix_plan.md (one focused task per loop)
2. **Provide context** in PROMPT.md to reduce exploration time
3. **Use caching** - Let Claude resume sessions instead of starting fresh

---

## Circuit Breaker Issues

### Circuit Breaker Opens (Ralph Stops)

**Symptoms**:
- Ralph exits with "Circuit breaker OPEN"
- Exit reason: "no_progress" or "repeated_errors"

**Check Circuit Breaker State**:
```bash
cat .ralph/.circuit_breaker_state
```

**Common Triggers**:
- **No progress**: 3+ loops with no file modifications
- **Repeated errors**: 5+ loops with same error message
- **Permission denials**: 2+ loops with tool permission denials

**Solutions**:

**For no progress**:
```bash
# Check what Claude is doing
tail -100 .ralph/logs/claude_output*.log | grep "RALPH_STATUS" -A 10

# If genuinely stuck, update fix_plan.md with clearer tasks
```

**For repeated errors**:
```bash
# Find the error
grep -i "error" .ralph/logs/ralph.log | tail -20

# Fix the underlying issue (missing dependencies, wrong paths, etc.)
```

**For permission denials**:
```bash
# Update .ralphrc with needed tools
echo 'ALLOWED_TOOLS="Write,Read,Edit,Bash(git *),Bash(npm *),WebSearch"' > .ralphrc
```

**Reset Circuit Breaker**:
```bash
ralph --reset-circuit
```

---

## Loop Stops Silently After Several Iterations (OOM / Context Accumulation)

### Symptoms

- Ralph runs 3–6 loops successfully, then stops with no log entry
- `ralph.log` shows the last loop *starting* but no "Completed Loop #N" entry
- The loop log file is very large (3–5 MB) and ends with `message_stop` / `stop_reason: tool_use` but no `type: result`
- An 8-hour (or longer) gap appears in `ralph.log` — the process simply died
- All loops show `Resuming Claude session: <same-id>` in the log

### Root Cause

`CLAUDE_USE_CONTINUE=true` (the default) causes every loop to **resume the same Claude
session**. In research-heavy phases that use WebFetch and WebSearch, each loop appends
large amounts of text (PubMed abstracts, fetched HTML, research findings) to the shared
conversation context. After 4–6 loops the context window is exhausted and/or the process
is killed by the OS OOM (Out of Memory) killer mid-stream.

The diagnostic tell: the final loop log ends with `stop_reason: tool_use` and `message_stop`
but *no* `type: result` — the Claude API session died before it could return a result.

### Fix — Disable Session Continuity

In your project's `.ralphrc`:

```bash
# Prevents context accumulation across loops (Bug #9)
CLAUDE_USE_CONTINUE=false
```

Each loop then starts a **fresh Claude session**. Ralph reads `@fix_plan.md` and
`logs/activity.md` at the start of each loop to restore context from files — no session
memory is needed.

### Alternative: Short Session Expiry

If you need some continuity (e.g., for coding tasks that benefit from shared context),
set a short expiry so sessions don't accumulate across many loops:

```bash
CLAUDE_SESSION_EXPIRY_HOURS=1  # in .ralphrc
```

### Quick Workaround (Without Changing .ralphrc)

Before each relaunch, manually reset the session:

```bash
echo "" > .ralph/.claude_session_id
```

This forces the next loop to start fresh even with `CLAUDE_USE_CONTINUE=true`.

### When to Use Session Continuity

| Phase Type | Recommended Setting |
|------------|-------------------|
| Code development (small files) | `CLAUDE_USE_CONTINUE=true` — context helps |
| Research (WebFetch/WebSearch heavy) | `CLAUDE_USE_CONTINUE=false` — prevents OOM |
| Mixed (code + research) | `CLAUDE_SESSION_EXPIRY_HOURS=1` |

---

## Launching Ralph From Inside Claude Code

### "Cannot be launched inside another Claude Code session" Error

**Symptoms**:
```
Error: Claude Code cannot be launched inside another Claude Code session.
Nested sessions share runtime resources and will crash all active sessions.
To bypass this check, unset the CLAUDECODE environment variable.
```

**Cause**:
Claude Code sets `CLAUDECODE=1` in its environment. All child processes — including tmux sessions created via Bash tool calls — inherit this variable. When Ralph tries to call `claude`, the binary sees `CLAUDECODE=1` and refuses.

The naive fix `env -u CLAUDECODE ralph --monitor` **does not work** because `ralph --monitor` internally spawns additional tmux panes via `tmux new-session` + `tmux send-keys`. Those panes are created by the **tmux server**, which still has `CLAUDECODE=1` in scope from when it was originally started.

**Solution — Create Your Own tmux Session + Use `--live`:**

Instead of using `ralph --monitor` (which spawns tmux children), create the tmux session yourself and run `ralph --live` (same shell, no child tmux spawning):

```bash
# Launch Ralph in a clean tmux session
tmux new-session -d -s ralph-live \
  -c /path/to/your/project \
  "bash --norc --noprofile -c 'unset CLAUDECODE; unset CLAUDE_CODE_ENTRYPOINT; ralph --live --calls 50 --timeout 30'"

# Optionally add a monitor pane alongside it
tmux split-window -h -t "ralph-live" \
  -c /path/to/your/project \
  "bash --norc --noprofile -c 'unset CLAUDECODE; ralph-monitor'"

# Attach to watch it run
tmux attach -t ralph-live
```

**Why `--live` instead of `--monitor`**:
- `--monitor` calls `tmux new-session` + `tmux send-keys` internally, re-inheriting `CLAUDECODE=1` from the tmux server
- `--live` runs the loop in the same shell where you already did `unset CLAUDECODE`, so the env stays clean all the way down to the `claude` subprocess

**Flags explained**:
- `--norc --noprofile` — prevents bash from re-reading `~/.bashrc` or `~/.bash_profile` which might re-export the variable
- `unset CLAUDE_CODE_ENTRYPOINT` — clears a secondary env var also set by Claude Code CLI

**Verify it works**:
```bash
# Check CLAUDECODE inside tmux (should be empty)
bash -c "unset CLAUDECODE && claude --version"
# → 2.x.xx (Claude Code)  ← success
```

**Reset state before launch** (recommended):
```bash
echo "" > .ralph/.claude_session_id
echo '{"test_only_loops":[],"done_signals":[],"completion_indicators":[]}' > .ralph/.exit_signals
```

**Permanent Fix** (upstream Ralph issue):
`ralph_loop.sh`'s `setup_tmux_session()` should prepend `unset CLAUDECODE;` to the `ralph_cmd` sent via `tmux send-keys`. Until that is merged, use the workaround above.

---

## Known Issues

### Issue #1: Timeout Handler Missing

**Status**: Documented, not yet implemented

**Description**: When a loop exceeds the 15-minute timeout, Ralph kills the process without logging, cleanup, or user notification. This makes debugging difficult.

**Workaround**: Increase timeout manually (see "Timeout Issues" above)

**Tracked**: See CHANGELOG.md for implementation status

---

### Issue #2: Response Analyzer EXIT_SIGNAL Bug

**Status**: ✅ FIXED in v0.11.5

**Description**: Response analyzer failed to extract EXIT_SIGNAL from Claude output when markdown formatting present.

**Fixed**: 2026-02-16 - Update to latest version

---

## Debugging Tips

### Enable Verbose Logging

```bash
# Set debug mode (if available in your version)
export RALPH_DEBUG=1
ralph --monitor
```

### Check All Logs

```bash
# Main Ralph log
tail -f .ralph/logs/ralph.log

# Latest Claude output
tail -f .ralph/logs/claude_output_$(ls -t .ralph/logs/claude_output*.log | head -1 | xargs basename)

# Live streaming output
tail -f .ralph/live.log
```

### Verify Ralph Configuration

```bash
# Check installed version
ralph --version

# Check project configuration
cat .ralphrc

# Check PROMPT.md instructions
head -50 .ralph/PROMPT.md

# Check fix_plan.md format
head -50 .ralph/fix_plan.md
```

### Clean Slate Restart

```bash
# Reset all state files
rm -f .ralph/.exit_signals
rm -f .ralph/.circuit_breaker_state
rm -f .ralph/.claude_session_id
echo '{"test_only_loops": [], "done_signals": [], "completion_indicators": []}' > .ralph/.exit_signals

# Relaunch
ralph --monitor
```

---

## Getting Help

If you encounter issues not covered here:

1. **Check logs**: `.ralph/logs/ralph.log` for Ralph behavior, `claude_output*.log` for Claude responses
2. **Search issues**: [GitHub Issues](https://github.com/frankbria/ralph-claude-code/issues)
3. **Report bugs**: Include Ralph version, logs, and steps to reproduce
4. **Ask questions**: Tag @FrankBria18044 on X/Twitter

---

## Diagnostic Checklist

Before reporting an issue, collect this information:

```bash
# Ralph version
ralph --version

# Recent logs
tail -100 .ralph/logs/ralph.log > ralph_debug.log

# Configuration
cat .ralphrc > ralphrc_debug.txt
cat .ralph/PROMPT.md > prompt_debug.md
head -100 .ralph/fix_plan.md > fixplan_debug.md

# State files
cat .ralph/.exit_signals
cat .ralph/.circuit_breaker_state
cat .ralph/.response_analysis | jq '.'
```

This information helps maintainers quickly diagnose and fix issues.
