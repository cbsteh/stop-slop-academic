# stop-slop-academic

A Claude Code plugin that detects and rewrites AI-sounding prose in academic, scientific and technical writing: journal manuscripts, theses, reports and grant text.

This repository replaces the older `anti-ai-writing` skill. See [Migrating from anti-ai-writing](#migrating-from-anti-ai-writing).

---

## What it does

The plugin contains one skill, `stop-slop-academic`. It finds 14 categories of AI-style prose and proposes edits:

1. Hollow transition openers ("Furthermore," "Moreover," "It is worth noting that")
2. Hedge-stacking ("may potentially suggest")
3. Overclaiming ("proves," "conclusively demonstrates")
4. Vague quantifiers ("many studies," "various factors")
5. AI vocabulary ("delve," "underscore," "pivotal")
6. Inflated significance
7. Vague attribution ("Studies have shown" with no citation; flagged for the author, not rewritten)
8. Empty intensifiers
9. Formulaic structures (binary contrasts, reflexive triplets, em-dash overuse, bare "This")
10. Nominalization bloat
11. Meta-commentary in body text
12. Passive-voice chains
13. Redundant prepositional phrases
14. Uniform sentence rhythm (reported, not rewritten)

It leaves numbers, units, statistics, citations, quotations and defined technical terms alone. It does not strengthen or weaken a claim, does not add content, and keeps the document's spelling variant (US or British). Rules are section-aware: passive voice in Methods and single hedges in the Discussion are left in place. Common words such as "robust" are flagged only when they cluster.

It works on Word documents (as tracked edits), on Markdown, LaTeX and plain-text files, and on text pasted into chat.

---

## Install

### As a plugin (recommended)

In Claude Code (v2.1.275 or later):

```
/plugin install stop-slop-academic --marketplace cbsteh/stop-slop-academic
```

On older versions, add the marketplace first, then install:

```
/plugin marketplace add cbsteh/stop-slop-academic
/plugin install stop-slop-academic@stop-slop-academic
```

The same commands work in a shell as `claude plugin marketplace add ...` and `claude plugin install ...`.

To update later:

```
/plugin marketplace update stop-slop-academic
```

### As a plain skill (no plugin system)

```bash
curl -sL https://raw.githubusercontent.com/cbsteh/stop-slop-academic/main/install.sh | bash
```

This copies `SKILL.md` to `~/.claude/skills/stop-slop-academic/` and offers to remove the old `anti-ai-writing` skill. Restart Claude Code and check with `/skills`.

### In claude.ai or the Claude desktop app

Zip the `skills/stop-slop-academic` folder and upload it as a skill in Settings (Plugins page, Skills filter).

---

## Migrating from anti-ai-writing

Remove the old skill so the two do not compete for the same requests:

```bash
rm -rf ~/.claude/skills/anti-ai-writing
```

Then install as above. Differences to expect:

- The old skill enforced US English and removed every em dash. This one keeps the document's own spelling and flags em dashes only when they are overused (more than one per paragraph).
- The old skill had separate sections on citation integrity, statistical reporting and correlation versus causation. This one covers parts of these under vague attribution (category 7) and overclaiming (category 3).
- This one adds section-aware rules, a "never change" list, and a step-by-step workflow with a verification pass.

The old skill is in the git history (commit `26d0f14`) if you need it.

---

## Usage

Ask in plain language, for example:

```
Remove the AI slop from the Discussion in manuscript.tex.
```

```
This abstract sounds like ChatGPT. Clean it up.
```

You can also run it directly: `/stop-slop-academic:stop-slop-academic`.

---

## What it does NOT cover

- Research design or statistical method choice
- Journal-specific style guides (defer to the target journal)
- AI-use disclosure, which is an authorship requirement separate from writing style

---

## License

MIT. See [LICENSE](LICENSE).
