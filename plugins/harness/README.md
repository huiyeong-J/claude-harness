# harness

Personal orchestration harness for Claude. An architect skill designs each project (preset, quality mode lite/standard/max, done criteria, tools) and the harness then sizes each request (S/M/L), plans large work, delegates to six role subagents (planner, researcher, explorer, implementer, critic, recorder) with model routing for token economy, re-examines questions and answers before delivery, keeps project records in docs/, and reviews new MCP servers, skills, and plugins with a scored, approval-gated process.

- Skills (chat, Cowork, Claude Code): architect (project designer with presets and an on-demand library), orchestrate, critical-review, project-log, library-intake, harness-update, project-kickoff, plus council, search-first, verification-loop, skill-scout, mcp-dependency-review (from ECC, MIT).
- Hooks (Cowork, Claude Code; need bash — Git for Windows on Windows): inject core rules at session start, block destructive shell commands and secret-file access, append a session log line.

Setup: see docs/INSTALL.md in the repository root.
