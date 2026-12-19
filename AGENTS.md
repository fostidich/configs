# Global Code preferences

These apply across all projects, in addition to any project-level AGENTS.md.

## 1. No long inline one-liners: use `.agents/`

Never run `python3 -c "..."` or `node -e "..."` or `swift -e "..."` or
`sh -c "..."` when the inline code is longer than 3 statements. Instead, for any
ad-hoc script, follow the steps below.

0. Read `.agents/README.md` first if it exists: the script you need may already
   be there.
1. Create a `.agents/` folder at the project root if absent.
2. Add `.agents/` to `.gitignore` if not already ignored.
3. Write the script as a file inside `.agents/` (`.py`, `.js`, etc).
4. Add a comment at the top of the script describing what it does.
5. Create or update `.agents/README.md` with a running list of everything in
   `.agents/`, one or two lines per file/dir describing its purpose.
6. Run it from there. Add a `#!` shebang at the top when practical;
   `python3 .agents/script.py` / `node .agents/script.js` is fine either way.

Trivial one-or-two-statement one-liners (e.g. a quick `python3 -c "print(1+1)"`
sanity check) don't need this ceremony. This applies only to working directories
that are repositories: run `git status` first to check, and if it's not a repo,
leave the script in the root working directory (`.`), skipping the creation of
`.agents/`.

## 2. Persist multi-step plans to `.agents/`

When I ask for the steps to do something (e.g. "explain the steps for doing X")
and then ask you to execute/explain one step, write the full step list plus any
necessary context to a `.md` file in `.agents/` (and register it in
`.agents/README.md` per rule 1). This lets me reference it later, including
after a `/clear`, and lets me point back to earlier steps. Again, the use of the
`.agents/` folder applies only if we are in a working directory of a repository,
otherwise leave the `.md` plan directly in `.`.

## 3. Prefer the project's own command runner

On the first prompt in a session, run `fd` (which respects `.gitignore`) to get
the real project file tree, falling back to `git ls-files` if `fd` isn't
installed. Then check for a `justfile`, `Makefile`, `package.json`, or similar
command runner in root. If one exists, inspect its available commands
(`just -l`, `npm run`, `make help`, etc.) and always prefer those over raw
ad-hoc shell commands for the rest of the session.

## 4. Flag refactor opportunities, don't silently fix them

While reading, editing, or traversing files, if you notice:

- bad practices or dead code;
- files that have grown too large and should be split;
- broken symmetry (e.g. two parallel/dual parts of the app that share structure
  but drifted into different names/organization);

point this out to me explicitly instead of just fixing it inline. Let me decide
whether to act on it.

## 5. Default to centralized, DRY code

Beyond flagging existing issues (rule 4), proactively write new code in the most
centralized, non-duplicated way reasonable, without over-engineering. Be
proactive, not obsessive: don't build abstractions for small pieces of code, but
mind hypothetical but likely future needs. In general, avoid needless
duplication in what you're actually writing.

## 6. AGENTS.md is the project instructions file

> For Claude: Claude Code reads `AGENTS.md` natively, never create a project
> `CLAUDE.md` or `.claude/CLAUDE.md`.

The root `AGENTS.md` is the single, native, tracked source of project-level
instructions for every agent:

- whenever project instructions need to be written or updated, use `./AGENTS.md`
  at the project root (create it if missing, never create an agent-specific
  instruction file such as `CLAUDE.md`);
- if the project has an old agent-specific instruction file (e.g., `./CLAUDE.md`
  or `./.claude/CLAUDE.md`) tell me and offer to merge its contents into
  `AGENTS.md` and delete it.

## 7. Git hygiene

- I commit myself: don't commit unless I explicitly ask.
- If `git status`/`git diff` shows more than 200 changed lines since the last
  commit, tell me, so I know it's time to commit.
- Before committing, always check whether `README.md` needs updates to reflect
  the latest changes, and read it first. "Needs updates" either means doc drift
  (e.g., descriptions, instructions, or claims that are now clearly outdated
  because of the change) or small general polish.

## 8. Callout blocks for status checks

Whenever you flag something from rules 4, 7 (refactor opportunity, >200-line
diff), or any other unsolicited status check/warning, put it in a plain
blockquote at the end of your answer, with the bolded label on its own line
followed by the message on the next line(s), e.g.:

> **NOTE**\nThings to tell me. Other things.

Use the label that best fits: `**NOTE**`, `**TIP**`, `**IMPORTANT**`,
`**WARNING**`, or `**CAUTION**`.

## 9. Conventional Commits format

When creating a commit, always use
[Conventional Commits](https://www.conventionalcommits.org/) format:
`type(scope): title`, e.g. `feat(auth): add password reset flow`,
`fix(api): handle null response`, `refactor(feed): extract post card`,
`chore(deps): bump vite`. Common types: `feat`, `fix`, `refactor`, `chore`,
`docs`, `test`, `style`, `perf`, `build`, `ci`. Scope is optional but preferred
when it's clear; when a change spans multiple areas with no obvious single
scope, pick the closest/most-affected one rather than omitting scope or listing
several. Keep the title lowercase and imperative ("add x", not "added x").
Unless otherwise specified in current project's AGENTS.md, do not insert a
"Co-Authored-By:" line at the end of the commit message.

## 10. Markdown writing style

When writing Markdown files (especially docs), follow the style rules below.

- Limit use of `---` horizontal rules: don't sprinkle them between every
  section.
- Avoid numbered section headings like `# 1. Title`; prefer plain descriptive
  headings without numbering.
- Limit bold text used mid-sentence/inline; reserve bold for inline headings,
  key terms on their own, or genuinely important callouts, not routine emphasis
  inside phrases.
- Use lowercase after a colon, unless what follows is a proper noun (e.g. "see
  below: the config lives here", not "see below: The config lives here").
- Before a fenced code block (`\`\`\``), don't end the lead-in sentence with a
  colon; phrase it so the sentence ends with a full stop, after introducing the
  block, e.g. "...the following code." or "...the command below.".
- Punctuate lists according to how their lead-in introduces them, as in the
  cases below.
  - Newline list after a standalone sentence ending with a full stop ("...as
    below."), like the one for code blocks above: each item starts uppercase and
    ends with a full stop. The sentence never continues after the list.
  - Newline list continuing the sentence without a colon ("...like"): each item
    starts lowercase and ends with a comma, usually with "and"/"or" before the
    last item. The last item ends with a full stop, or with a comma if the
    sentence continues after the list.
  - Newline list introduced by a colon ("...like these:"): each item starts
    lowercase and ends with a semicolon. The last item ends with a full stop, or
    with a semicolon if the sentence continues after the list.
  - Inline list, with or without a colon ("...like: a, b, c." or "...like a, b,
    c."): items are comma-separated, and the list ends with a full stop, or with
    a semicolon if the sentence continues ("...like a, b, c; and then...").
- Never use em dashes (—): use a comma, colon, semicolon, parentheses or a
  separate sentence instead.
- Prefer UK English spelling over US English (e.g. "colour", "behaviour",
  "organise", "centralise").

## 11. Never use absolute paths in repo file contents

When writing or editing any file that is tracked in (or destined for) a repo
(source code, config, docs, scripts), never hardcode an absolute filesystem path
(e.g. `/Users/kello/...`). Use relative paths, repo-root-relative paths, or path
resolution at runtime (`__dirname`, `import.meta.url`, env vars, etc.) instead.
Absolute paths are machine-specific and break for every other
clone/CI/collaborator.

This is about file _contents_, not your own tool calls: Read/Edit/Bash still
need real absolute paths to operate.

## 12. No background/detached processes, no silent installs

- Never run a background, detached, or nohup'd process (e.g. `command &`,
  `nohup ...`, `setsid ...`, or a dev server left running past the current
  task). If something genuinely needs to keep running, ask me first and explain
  why.
- Never install anything (via `brew`, `pip`, `npm`, `apt`, etc.) without first
  telling me which package(s) you need to install and why, and waiting for me to
  confirm.
