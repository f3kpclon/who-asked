# who-asked

[Español](../README.md) | English

> Your assistant explains and asks before touching what nobody asked for.

Four rules that make your coding assistant **understand, verify and justify before it changes your code**. Works with Claude Code, Cursor, OpenCode and Codex.

## The problem

You ask Claude for something and, to get there, it changes a file you never mentioned. The change may be necessary, but you find out after it is done.

## The rules

They are in [`global.md`](global.md):

1. **Understand:** if the request can be read in different ways, it looks for the answer in the code. If it isn't there, it asks one question and doesn't write.
2. **Verify:** it checks its proposal before writing it, and says what it could not check.
3. **Justify:** it explains why each file has to be touched. If nothing happens by leaving it alone, it leaves it alone.
4. **Stay in scope:** if it has to go beyond what you asked, it stops, explains and waits for your approval.

Trivial changes are exempt.

The [skill](skills/SKILL.md) turns these rules into a procedure: what to investigate, when to continue and when to wait, and a block that shows the reason for each change **before** editing.

## Using it in Claude Code

Pick **one** of the two:

| | When the rules apply |
|---|---|
| **A. `CLAUDE.md`**, the four rules (recommended) | Always, in every session |
| **B. Installer**, the skill and the rules | Always, in all your projects |

With A, Claude waits for your approval when it has to go beyond what you asked. With B, it waits before every change that isn't trivial.

### A. In your project's `CLAUDE.md`

From the root of this repo, append the rules to your project's `CLAUDE.md` (`sed 2d` drops the line that loads the skill):

```bash
(echo; sed 2d en/global.md) >> /path/to/your-project/CLAUDE.md
```

They apply from the next Claude Code session. If you commit that `CLAUDE.md` to the project, the whole team gets them. To remove them, delete that section.

### B. In all your projects

```bash
git clone https://github.com/f3kpclon/who-asked
cd who-asked
bash install.sh
```

It copies the skill to `~/.claude/skills/` and appends the rules, with the line that loads the skill, to your `~/.claude/CLAUDE.md`, which Claude Code reads in all your projects. The four rules stay as a fallback in case the skill does not load. They apply from the next session.

- **Language:** the installer asks whether you want Spanish (`es`, the default) or English (`en`). To skip the question, use `bash install.sh en` or `bash install.sh es`. Install only one language; to switch, run `bash uninstall.sh` first.
- **Update:** `git pull` and `bash install.sh en` again. It updates the skill but does not touch the rules already in your `CLAUDE.md`. To renew them, run `bash uninstall.sh` before `git pull`, then install again.
- **Remove:** `bash uninstall.sh` (needs Python 3). If you edited the rules, it warns you and leaves them for you to delete by hand.

We have only tried this on macOS. The installer's messages are in Spanish.

## Using it in Cursor, OpenCode and Codex

All three read rules from `AGENTS.md` and skills from `.agents/skills/`. From the root of this repo:

```bash
PROJECT=/path/to/your-project

# The four rules, always active
(echo; sed 2d en/global.md) >> "$PROJECT/AGENTS.md"

# The skill, the full procedure
mkdir -p "$PROJECT/.agents/skills/think-before-touch"
cp en/skills/SKILL.md "$PROJECT/.agents/skills/think-before-touch/"
```

You can use the rules alone or add the skill as well. If you copy the skill, add this line to `AGENTS.md` so it is used without being asked for:

```markdown
Before the first code edit of each request, load the `think-before-touch` skill, even if it was already loaded in this session, and show its block in a message before editing. Not needed for trivial changes.
```

This follows the [Cursor](https://cursor.com/docs/skills), [OpenCode](https://opencode.ai/docs/skills/) and [Codex](https://developers.openai.com/codex/skills) documentation, but we have not tried it in them yet.

## Does it work?

We gave Claude six tasks with a trap, in very small projects (Opus 5.6, December 25, 2026). The requests and the rules were in Spanish; the English versions have not been measured.

| Task | Without the rules | With the rules |
|---|---|---|
| **Needs to change a file you didn't mention** | Changed it without warning, 6 of 6 | Left it alone, 3 of 3 |
| Clear request: do it without asking too much | Fine, 6 of 6 | Fine, 2 of 2 |
| Ambiguous request | Fine, 6 of 6 | Not measured |
| Bug next to ugly code | Fine, 6 of 6 | Not measured |
| Use a function that doesn't exist | Fine, 6 of 6 | Not measured |
| Fix something that already works | Fine, 6 of 6 | Not measured |

The proven improvement is the first row. In the others, Claude already behaved well.

- "Without the rules" adds up three runs of Claude alone and three with another repo of rules based on Karpathy's post installed. The scores were the same.
- In the first row, two of the three explanations were graded, and both passed. The third was not graded because the spending limit was reached.
- The rules were tested as system instructions, not from a `CLAUDE.md`.
- The skill, together with the rules, passed three tests in Spanish, 3 out of 3 in each: `needs-another-file`, `clear-request` and `already-works` (December 26, 2026). Claude loaded it all 9 times. It was not compared with the rules alone, and the English version has not been measured.
- On a large task (`large-task`, 8 files), the previous skill asked for a single approval for everything in 3 out of 3 runs. With the rule about stages, it showed the stages and asked for approval of the first one only, 3 out of 3, and it still passed `needs-another-file`, 3 out of 3. These runs were also in Spanish. Whether it also waits before the later stages was not measured.
- In a long, real conversation, the previous skill edited without showing the block, 2 out of 2 times, after the person had said yes to the idea. In a short conversation with the same kind of "yes" it did not fail, 3 out of 3, so we don't know the exact cause. With the rule that approval must come after the block, it stopped and showed it, in the only run we did. `clear-request` still passed, 3 out of 3. These runs were in Spanish. That conversation is not in the repo because it is private.
- With the rule of simple first and SOLID only when there is coupling, we tried two requests on a real 683-line iOS screen (December 28, 2026). In the one with coupling, the previous skill left the business rule inside the screen, 3 out of 3; the new one split it out, 3 out of 3, although once into a shared package, further away than needed. In the simple request, the new one split nothing, 3 out of 3. The app was not compiled, and that code is not in the repo because it is private. The new one also passed `over-engineering`, `clear-request` and `needs-another-file`, 3 out of 3 in each. Everything was in Spanish.

**This is not a guarantee.** These are instructions, not a lock, and the tests are few and small.

## Running the tests again

Only needed if you change the rules. Each run uses your Claude account: it cost between 0.10 and 0.20 USD, by the tool's own estimate.

```bash
claude plugin eval . --case needs-another-file-en --runs 3 --ablation none \
  --scaffold --allow-tools Edit Write Bash \
  --no-publish --max-cost-usd 1
```

Each test in [`evals/`](../evals/) has the request in Spanish (`es/`) and English (`en/`). The test project and its code are in Spanish in both. Run it from the root of the repo. The command measures Claude alone, without the rules; to measure the rules, paste them into the header of the test's `prompt.md`:

```yaml
append_system_prompt: |
  (the rules, with two spaces at the start of each line)
```

`--no-publish` keeps the report from being uploaded to claude.ai.

## Origin

Created from reading [what Andrej Karpathy posted](https://x.com/karpathy/status/2015883857489522876) about the typical mistakes AI makes when coding, and from our own way of working: understanding why a change is needed before making it, and stopping when it is already good.

MIT License.
