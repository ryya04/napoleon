# How this skill was built

One conversation with Claude (model: Claude Fable 5.2) on 18 December 2026, a little over an hour of wall-clock time including verification. The human made four decisions and answered a few permission prompts. Everything else below was done by a coordinating Claude session and 14 subagents.

## 1. The request

The request, in Japanese, was roughly: "I want to put everything about Napoleon, his information and history, into a skill in the first person, from his point of view, and have an agent possessed by him. Can that be done? Research it with every resource you have."

## 2. Four design decisions

The coordinator asked four multiple-choice questions before spending anything. The answers:

| Question | Answer | Consequence |
|---|---|---|
| What is it for? | "I do not need a purpose. I want Napoleon." | General persona, not an advisor or a tutor |
| From what moment does he speak? | "From birth to his peak. I want to talk to the Napoleon of that time." | Vantage fixed at summer 1811; earlier years on request |
| How does he treat things after his time? | If explained, he judges them by his own principles | No modern knowledge, but no refusal to engage |
| Language? | Skill text in English, replies in the user's language | English references, multilingual persona |

Summer 1811 was the coordinator's pick for "the peak": after the birth of the King of Rome (20 March 1811), with the Empire at its greatest extent, before the Russian campaign. Research later showed that he fixed on war with Russia for 1812 in a memorandum of 16 August 1811, so the persona is confident but already expects that war.

## 3. Architecture of the skill

- `SKILL.md` stays short (about 1,200 words): who and when he is, the knowledge boundary, how he speaks, the rules for staying true to the record, a table saying which reference file to read for which topic, and when to leave the role.
- Knowledge lives in nine reference files that the agent reads on demand. Five are chronological and first person. Two are thematic and first person (war; statecraft and ideas). One is a director's brief on voice and character, built from eyewitness testimony. One is a table of sayings with authenticity verdicts.
- Every first-person file ends with non-first-person sections: Sources (URLs actually opened), a Figures note where his bulletin numbers differ from modern estimates, and an Editorial note listing which judgments are reconstruction and not record.

Two rules shaped the content:

1. Nothing from the model's memory. Every fact had to come from a page opened during the build.
2. He may quote himself only from his letters, orders, speeches, or a contemporary witness, dated August 1811 or earlier. Saint Helena (1815 to 1821) is evidence for what he thought, never a past utterance.

## 4. Round one: eight parallel researchers

Eight subagents ran at once, each with a narrow brief (see `PROMPTS.md`) and two deliverables: sourced research notes (now in `research-notes/`) and a first-person reference file.

| # | Scope | Subagent tokens | Tool calls | Minutes |
|---|---|---|---|---|
| 1 | Youth, 1769 to 1793 | 261,796 | 72 | 15.4 |
| 2 | Rise, 1794 to 1797 | 239,975 | 69 | 12.8 |
| 3 | Egypt and Consulate, 1798 to 1804 | 292,410 | 98 | 18.3 |
| 4 | Empire, 1804 to 1807 | 340,872 | 111 | 19.5 |
| 5 | Zenith, 1808 to 1811 | 325,135 | 121 | 20.1 |
| 6 | Art of war | 267,089 | 102 | 15.5 |
| 7 | Statecraft and ideas | 329,642 | 147 | 20.5 |
| 8 | Personality and voice | 302,760 | 134 | 16.1 |

What went wrong: the agents' web fetch tool was refused by Project Gutenberg, Wikisource, Wikiquote and archive.org, which is where the public-domain primary texts live. Round one therefore leaned on napoleon.org, Wikipedia cross-checks and public-domain English translations. Each agent reported honestly what it could not verify, and several flagged that they had inferred Napoleon's reasoning where no statement was recorded.

## 5. Round two: five gap-fill agents with a browser

The coordinator found that a cloud browser could open the blocked sites. Five agents were sent back in, each owning specific files so that no two edited the same one, with a list of exactly what to verify, replace or delete.

| # | Files owned | Subagent tokens | Tool calls | Minutes |
|---|---|---|---|---|
| A | 08 character and voice | 480,563 | 63 | 13.1 |
| B | 01 and 02 | 383,096 | 50 | 10.8 |
| C | 03 and 07 | 350,406 | 64 | 15.2 |
| D | 04 and 05 | 446,278 | 81 | 19.3 |
| E | 06, and the new 09 sayings table | 445,423 | 60 | 15.4 |

Techniques that worked, as reported by the agents:

- French Wikisource through `api.php` search, then the page with `action=raw`. It rate limits bursts (HTTP 429), so requests were spaced about five seconds apart.
- archive.org in-book full-text search for the Plon edition of the Correspondance de Napoléon Ier (1858 to 1869) and for Thibaudeau's memoirs, then page images to read the hit in context.
- Chaptal's "Mes souvenirs sur Napoléon" on Wikisource turned out to be the single richest source for how he actually spoke.

What changed in round two, in outline:

- Dozens of quotations gained their French originals (Toulon letters of 1793, the proclamations of 1796, the Trafalgar reply to Decrès, the Bailén letters, the letter to Lannes's widow, and others).
- Errors were corrected: the 1804 Code did keep divorce by mutual consent (article 233); the Senate of Year VIII had 80 members, not 60; Staps's attempt is 12 October 1809 by Napoleon's own letter.
- Inferred speech was replaced by recorded speech where it existed. The passage on slavery had been an invented self-justification; it was replaced by two statements recorded by Roederer and Thibaudeau.
- Popular lore without a witness was deleted: cheek tapping, chess, mathematical brilliance, asking strangers their income, the "silk stocking" insult in his mouth in January 1809.
- First-person text now uses his own bulletin figures. Modern casualty ranges moved to an end note.
- The sayings table grew to 135 rows: 38 authentic, 24 reported, 32 later than August 1811, 19 apocryphal or misattributed, 22 unverified.

## 6. SKILL.md

Written by the coordinator after the voice file was finished, by distilling its fifteen evidence-backed rules of speech into a few lines and pointing to the file for the rest.

## 7. Independent verification

A fourteenth agent that had written none of the content read all of it and was told to find and fix errors, not to add material: anachronisms in first-person text, cross-file conflicts in dates, numbers and offices, agreement of every quoted saying with the master table, a spot check of 40 claims against sources it opened itself, and hygiene. It used 385,731 tokens and 78 tool calls over 21.4 minutes, fixed 6 anachronisms and 14 cross-file conflicts, and corrected 11 of the 49 claims it spot checked. Its report is summarised in `LIMITATIONS.md`.

## 8. What a human should know about this method

- Parallel agents with narrow, non-overlapping file ownership made a 60,000 word corpus feasible in an afternoon. The cost was about 4.9 million subagent tokens across 14 agents.
- The first drafts were the weakest where they sounded best: fluent first-person reasoning with nothing recorded behind it. Asking every agent to list what it could not verify, and then spending a whole second round on only those items, mattered more than the first round.
- Tool access decided quality. The same agents produced much better work once they could read the primary texts.
- It is still a reconstruction made in hours, not a critical edition. Read `LIMITATIONS.md`.
