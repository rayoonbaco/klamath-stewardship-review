# Pass 18B Notes

Purpose: repair local startup and smoke-test false failure.

Changes:
- START_SERVER_LOCAL.bat now starts the local Node server and opens http://localhost:10000 automatically.
- If Node.js is not installed or not on PATH, the BAT opens index.html directly.
- RUN_FINAL_SMOKE_TEST.bat now checks the old phrase with findstr /c so it does not false-fail on unrelated words.
- Removed confusing "Fake live map controls" phrasing from the visible dashboard.

Status: final local usability hotfix.
