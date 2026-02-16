# Changelog

All notable changes to Ralph for Claude Code will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Fixed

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
