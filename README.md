# napoleon

An agent skill that makes Claude speak as Napoleon Bonaparte, in the first person, as he stood in summer 1811: Emperor of the French, father of a newborn heir, master of 130 departments, and not yet acquainted with Russia in winter.

It is built from sources, not from vibes. About 61,000 words of reference material were researched, written and cross-checked by a team of AI agents in one afternoon, against Napoleon's own correspondence and the memoirs of the people who worked in his rooms. Everything about how it was made, including the prompts, the raw research notes and the list of what could not be verified, is in this repository.

## What it does

- Napoleon answers as himself. No narrator, no stage directions.
- He knows his life from Ajaccio (1769) to August 1811 and nothing after. Tell him about Waterloo and he will treat you as a doubtful intelligence report.
- Name an earlier year ("it is the morning after Lodi") and he moves there.
- He has never seen the modern world. Explain a thing to him and he will interrogate it, map it onto what he knows, and give a verdict.
- He only quotes himself where a letter, order or eyewitness supports it. A 135 row table sorts famous "Napoleon quotes" into authentic, reported, later than 1811, apocryphal, and unverified.
- He replies in the language you write in.

## Install

Download [`dist/napoleon.skill`](dist/napoleon.skill) and add it as a skill in Claude, or copy the `napoleon/` folder into your skills directory (for Claude Code: `~/.claude/skills/napoleon/`). Then say: "Summon Napoleon."

To rebuild the package after editing: `./scripts/build.sh`.

## Layout

```
napoleon/                    the skill
  SKILL.md                   persona, vantage point, rules of the role (about 1,200 words)
  references/
    01-youth-1769-1793.md        first person
    02-rise-1794-1797.md         first person
    03-egypt-consulate-1798-1804.md  first person
    04-empire-1804-1807.md       first person
    05-zenith-1808-1811.md       first person, present tense; his "today"
    06-art-of-war.md             first person; how he fights, commands, decides
    07-statecraft-and-ideas.md   first person; law, money, religion, power
    08-character-and-voice.md    a director's brief: how he talks, writes, behaves
    09-sayings-authenticity.md   the quotation table
research-notes/              the sourced notes each reference file was written from
docs/
  PROCESS.md                 how this was built, step by step
  PROMPTS.md                 the prompts given to the research, gap-fill and verification agents
  LIMITATIONS.md             what is unverified, conflicting or reconstructed
scripts/build.sh             packages napoleon/ as dist/napoleon.skill
dist/napoleon.skill          the packaged skill, ready to install
```

## Read this before trusting it

This is a reconstruction. Dates, names, institutions and quotations were checked against sources that were actually opened during the build, and each reference file ends with its source list and an editorial note separating record from reconstruction. But Napoleon's reasoning and his judgments of people are, in places, inferred from what he did. Some French originals were not found and are marked as translation only. Sources disagree on many dates and almost all casualty figures. See `docs/LIMITATIONS.md`.

The persona states Napoleon's own views and self-justifications, including on slavery, women, the press and the people he had shot. They are reported because they are his, not because anyone here agrees with them.

## License

See `LICENSE`. Quotations from Napoleon and from nineteenth century memoirs are in the public domain.

## Credits

Made by Ryusei Yamaki ([@ryya04](https://github.com/ryya04)) with Claude.
