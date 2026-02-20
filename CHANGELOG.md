# Changelog

All notable changes to Ralph for Claude Code will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Fixed

#### Bug #9: Session Context Accumulation Causes OOM Kill (2026-02-20)

**Issue**: `CLAUDE_USE_CONTINUE=true` (default) caused all loops to resume the same Claude
session. Research-heavy phases using WebFetch/WebSearch accumulated megabytes of context per
loop. After 4–6 loops the OS OOM-killed the process mid-stream with no graceful exit logged.

**Diagnostic tell**:
- Final loop log ends with `stop_reason: tool_use` + `message_stop` but **no `type: result`**
- No "Completed Loop #N" entry in `ralph.log` — process died inside `execute_claude_code`
- All loops show `Resuming Claude session: <same-id>` — same session accumulated for hours
- Multi-hour silent gap in `ralph.log` (process killed, unable to write cleanup)

**Root cause**: No upper bound on how many times the same session could be resumed.
A session covering 5 research loops with large WebFetch payloads easily exceeds the context
window, causing either a Claude API error or an OOM kill of the streaming pipeline.

**Fix** (`ralph_loop.sh`):

Two new config variables (set in `.ralphrc` or environment):

| Variable | Default | Meaning |
|----------|---------|---------|
| `CB_MAX_SESSION_LOOPS` | `3` | Auto-reset session after N consecutive resumes |
| `MAX_SESSION_OUTPUT_MB` | `2` | Auto-reset if last loop output exceeded N MB |

Auto-reset logic runs each loop before `execute_claude_code`. When triggered:
1. Clears `.ralph/.claude_session_id`
2. Logs `🔄 Auto-resetting Claude session: <reason>`
3. The next loop starts a fresh session

State is preserved in project files (`@fix_plan.md`, `logs/activity.md`, research files),
so no context is lost — Ralph reads these at the start of each loop anyway.

**Configuration**:
```bash
# In .ralphrc — tune for your phase type:
CB_MAX_SESSION_LOOPS=3      # Default: reset after 3 resumes (good for research)
CB_MAX_SESSION_LOOPS=10     # Higher: better for coding tasks with accumulated context
CB_MAX_SESSION_LOOPS=0      # Disable loop-count check (rely on output size only)

MAX_SESSION_OUTPUT_MB=2     # Default: reset if last loop output > 2MB
MAX_SESSION_OUTPUT_MB=0     # Disable output-size check (rely on loop count only)

# Or disable entirely (original behavior, risks OOM):
CLAUDE_USE_CONTINUE=false   # Each loop always starts fresh
```

**Related**: Workaround `CLAUDE_USE_CONTINUE=false` in justice4panda `.ralphrc` (2026-02-20)
**Documented in**: `docs/user-guide/04-troubleshooting.md` — "Loop Stops Silently" section

---

#### Response Analyzer EXIT_SIGNAL Detection Bug (2026-02-16)

**Issue**: Response analyzer failed to correctly extract EXIT_SIGNAL from Claude's RALPH_STATUS output block, causing premature loop continuation or incorrect exit decisions.

**Symptoms**:
- Claude explicitly set `EXIT_SIGNAL: true` in output
- Response analyzer recorded `exit_signal: false` in `.response_analysis`
- Ralph continued looping when it should have exited gracefully

**Root Cause**:
- Multiple lines containing "EXIT_SIGNAL:" in Claude output
- Markdown `**` bold formatting not stripped before parsing
- Grep matched wrong lines (e.g., in explanatory text vs. actual status block)
- No isolation of RALPH_STATUS block before extraction

**Fix Applied** (`lib/response_analyzer.sh` lines 130-159):
1. Extract RALPH_STATUS block first using sed pattern matching
2. Support both `---RALPH_STATUS---` markers and `## RALPH_STATUS` heading formats
3. Strip markdown `**` formatting before parsing
4. Use `head -1` to get first match only
5. Use `awk '{print $1}'` to extract first word cleanly
6. Convert to lowercase for consistency

```bash
# Extract RALPH_STATUS block
if echo "$result_text" | grep -q -- "---RALPH_STATUS---"; then
    ralph_status_block=$(echo "$result_text" | sed -n '/---RALPH_STATUS---/,/---END_RALPH_STATUS---/p')
else
    ralph_status_block=$(echo "$result_text" | sed -n '/## RALPH_STATUS/,+20p')
fi

# Extract EXIT_SIGNAL from block only, strip markdown
embedded_exit_sig=$(echo "$ralph_status_block" | grep -i "^\*\*EXIT_SIGNAL:\|^EXIT_SIGNAL:" | head -1 | sed 's/\*\*//g' | cut -d: -f2 | awk '{print $1}' | tr '[:upper:]' '[:lower:]')
```

**Impact**: Ralph now correctly detects when Claude signals project completion, preventing both premature continuation and incorrect exits.

**Testing**: Verified with real-world Loop #13 data where EXIT_SIGNAL extraction previously failed.

---

### Known Issues

#### Timeout Handler Missing (2026-02-16)

**Status**: Documented, not yet implemented

**Issue**: When a loop exceeds the 15-minute timeout, Ralph kills the Claude Code process without cleanup, logging, or graceful shutdown.

**Symptoms**:
- Ralph log ends abruptly with: `[INFO] 📺 Live output mode enabled - showing Claude Code streaming...`
- No loop completion message
- No exit message or reason
- Process terminates silently
- Partial work may be lost (if not committed)

**Common Scenarios**:
- Creating large expert profiles (15KB+)
- Complex multi-file refactoring
- Extensive WebSearch campaigns (30+ queries)
- Large code generation tasks

**Impact**: Makes debugging difficult as timeout appears like a crash with no error message.

**Current Workaround**:
Increase timeout in `~/.ralph/ralph_loop.sh`:
```bash
# Find line ~200:
timeout 15m npx @anthropic/claude-code ...

# Change to:
timeout 30m npx @anthropic/claude-code ...
```

**Recommended Fix** (not yet implemented):
Add timeout handler in `ralph_loop.sh`:
```bash
trap 'handle_timeout' SIGTERM

handle_timeout() {
    log_status "WARN" "Loop #$loop_count exceeded timeout"
    # Graceful shutdown: save state, log timeout, cleanup
    echo '{"status": "timeout", "timestamp": "..."}' > "$PROGRESS_FILE"
    exit 0
}
```

**Tracking**: See `docs/user-guide/04-troubleshooting.md` for full diagnostic guide.

**Workaround Applied** (2026-02-16):
Users experiencing timeout issues with large tasks (expert profiles 15KB+, complex refactoring, extensive WebSearch) can increase the timeout:

```bash
# Edit ~/.ralph/ralph_loop.sh line 51
CLAUDE_TIMEOUT_MINUTES="${CLAUDE_TIMEOUT_MINUTES:-30}"  # Increased from 15
```

This provides 30 minutes per loop instead of 15 minutes, allowing completion of comprehensive documentation tasks without premature termination.

---

## [0.11.4] - 2024-02-15

### Added
- Initial stable release
- Autonomous development loops
- Intelligent exit detection
- Rate limiting (100 calls/hour)
- Circuit breaker pattern
- JSON output format support
- Session continuity

### Documentation
- User guide
- Quick start guide
- Requirements writing guide

---

## Version History

For versions prior to 0.11.4, see git commit history.
