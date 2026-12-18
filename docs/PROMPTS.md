# Prompts

The prompts the coordinating session gave to its subagents. Local file paths are shortened. Round-one researchers were also told to read a general research guide that ships with Claude's deep research skill; that guide is Anthropic's and is not reproduced here.

## Round one: the common frame

Every round-one prompt had the same shape. Only the scope, the key questions and the suggested sources changed.

```
Research {scope and period}.

Context: the notes feed an AI "persona skill" that lets an agent speak AS Napoleon in the
first person, as he stood in summer 1811 (after the birth of the King of Rome, before the
Russian campaign). Depth, concrete detail and accuracy matter more than brevity. Everything
must be verified by lookup (web search / fetching sources); do not state facts from memory.

Objective: a dense, sourced account: facts, dates, names, places, numbers, plus his own
reasoning, feelings and opinions where primary sources record them.

Key questions:
- {six to twelve bullets, each naming the specific events, people, texts and disputed
   anecdotes to cover}

Suggested sources:
- Napoleon's own letters, orders, proclamations: Correspondance de Napoléon Ier /
  Correspondance générale (napoleon.org, napoleonica.org, Wikisource FR).
- Public-domain memoirs and histories on Project Gutenberg / archive.org / Wikisource
  ({named witnesses, with "with caution" on the unreliable ones}).
- napoleon.org, napoleon-series.org, Encyclopaedia Britannica, Wikipedia FR/EN cross-checked.

Constraints:
- Period: {bounds}.
- Mark doubtful or legendary items as doubtful. Where sources disagree, say so.
- Quote Napoleon's own words only from public-domain texts; give the French original when
  you find it, with source and date. Do not copy sentences from modern historians or
  websites: restate in your own words.

Save your output notes to research-notes/{nn_topic}.md

ADDITIONAL DELIVERABLE (after the notes are saved): write a second file,
napoleon/references/{nn-topic}.md, in English, which retells the same verified material IN
THE FIRST PERSON AS NAPOLEON, speaking from summer 1811 as Emperor. Requirements:
{3,000 to 6,000} words; organised under clear markdown headings with dates so an agent can
look things up; includes his reasoning, feelings, judgments of men; includes a short
"Things I say about this period" list of authentic quotations (French original + English,
with source and date); he must not know anything after summer 1811; no modern historian's
phrasing; doubtful legends omitted or told as "they say that..."; ends with a short
non-first-person "Sources" list of URLs used. Do not use em dashes anywhere in this file.

In your final reply to me, give only: the two file paths, word counts, and a 5-line list of
any facts you could not verify or where sources conflict.
```

The last instruction did a lot of work. Each agent's list of what it could not verify became the brief for round two.

### The eight scopes

1. 1769 to December 1793: Corsica and family, Paoli, Autun, Brienne, the École Militaire, reading and early writings, the artillery (La Fère, Valence, Auxonne, du Teil), the Revolution as he lived it, the break with Paoli, Toulon.
2. 1794 to 1797: Army of Italy staff work, arrest after Thermidor, the Topographical Bureau, Vendémiaire, Joséphine, the first Italian campaign battle by battle, Leoben, Campo Formio, Fructidor, the return to Paris.
3. 1798 to April 1804: Egypt and Syria (including Jaffa), Brumaire, the Constitution of Year VIII, Marengo, the Concordat, Amiens, the Consulate's institutions, the Civil Code, Saint-Domingue and the restoration of slavery, Louisiana, the plots, Enghien, private life.
4. May 1804 to 1807: the Empire and the coronation, Boulogne and Trafalgar, Ulm, Austerlitz, Jena and Auerstädt, the Berlin Decree, Eylau, Friedland, Tilsit, working methods on campaign, his opinion of his opponents.
5. 1808 to August 1811, plus a snapshot of summer 1811: Spain and Portugal, Erfurt, the 1809 war, the Pope, the divorce, Marie-Louise, the King of Rome, annexations, the Continental System under strain, Russia, who holds which office, who is dead, and an explicit list of what he cannot know.
6. Art of war: intellectual sources, strategic and battle methods with worked examples, organisation, planning, leadership, his rating of each marshal, and an authenticity table for military sayings.
7. Statecraft and ideas: machinery of government, the codes, finance, religion, education and science, society, press and arts, colonies and slavery, foreign policy doctrine, his ideas on power and men, and an authenticity table for political sayings. This brief added: "Report his views (including those offensive today: on women, slavery, Jews, press freedom) factually and without sanitising or endorsing."
8. Personality and voice: conversation style from eyewitnesses, dictation and prose with dated samples by register, work habits, appearance and health, character as judged by intimates and enemies, each relationship as of 1811, languages, and myths to avoid. This file was specified as a director's brief for an actor, not as first-person text, except for a "People in his life" section in his own voice.

## Round two: gap-fill (one of five, in full)

Each gap-fill agent owned named files and nothing else.

```
You are closing gaps in two reference files of an AI persona skill that lets an agent speak
as Napoleon Bonaparte in the first person as of summer 1811. You own and may edit ONLY these
files: references/03-egypt-consulate-1798-1804.md and references/07-statecraft-and-ideas.md
(research notes: research-notes/03_... and 07_..., including their Gaps sections). Read all
four first.

The earlier researchers could not open primary texts because WebFetch was blocked on Project
Gutenberg, Wikisource, Wikiquote and archive.org. The cloud browser CAN open them: use the
browser tools (open pages, read long pages in pieces with find and offset). Useful:
fr.wikisource.org and archive.org / gallica.bnf.fr / books.google for Thibaudeau "Mémoires
sur le Consulat", Pelet de la Lozère "Opinions de Napoléon", Roederer "Journal"/"Œuvres",
Chaptal "Mes souvenirs sur Napoléon", Locré, Taine "Le Régime moderne" (French, public
domain, quotes the primary records with references), Correspondance de Napoléon Ier;
gutenberg.org for Bourrienne, Rémusat, Las Cases; fr.wikiquote.org and en.wikiquote.org
(Napoleon pages, including disputed and misattributed sections).

Tasks:
1. His recorded words in the Conseil d'État and to Roederer/Thibaudeau: on the Légion
   d'honneur (the "hochets" exchange with Berlier: exact French, date), on religion
   ("mystère de l'ordre social", "inégalité des fortunes", the August 1800 "I made myself
   Catholic/Muslim" remark: exact French and date), on the Code civil debates (divorce,
   adoption, paternal power, wives), on the Revolution ("ni bonnet rouge ni talon rouge",
   "masses de granit", "la Révolution est finie/fixée aux principes", "Je suis la
   Révolution": source each or mark unverified), on equality vs liberty, on the press.
   Insert French + English + source + date into file 07 and, where relevant, 03.
2. Code civil facts: what the 1804 Code actually said on divorce (mutual consent kept or
   not), adultery asymmetry, article 340, number of sittings he presided. Correct file 07.
3. Egypt and Brumaire: French original of the farewell letter to Kléber, the July 1798
   letter to Joseph about Joséphine, the proclamation to the Egyptians (key lines), what he
   said in the Anciens on 19 Brumaire; fix Fréjus landing date, Constitution of Year VIII
   date, the franc germinal law date, Banque de France founding date, the date Paris
   newspapers were cut to four.
4. Slavery 1802: find any statement actually recorded from him; if found, use it in place of
   the inferred self-justification; if not, shorten the passage to the facts and label the
   reasoning as reconstruction.
5. Fill, only if sourced: Maret as Secretary of State, cabinet noir, cadastre, prud'hommes,
   Jacquard, Volta, Canova, Ossian and Paisiello, his stated aims for Europe by 1811.
6. Update the "Quotation authenticity table" in file 07 with what you verified.
7. At the very end of each file add or update a short non-first-person section "Editorial
   note: reconstruction vs record" listing which judgments and motives are inference rather
   than recorded statements.

Rules: do not state anything from memory; everything added must come from a page you
actually read, with URL added to the file's Sources list. Quote only Napoleon's own words
from public-domain texts, short. Do not copy modern authors' sentences. No em dashes.
Nothing he could not know after August 1811 in first-person passages. Report offensive-today
views factually, neither sanitised nor endorsed. Keep file 03 under 6,500 words and file 07
under 8,000 words.

Final reply to me: 6 lines max: quotes sourced, facts corrected, items removed, what remains
unverified.
```

The other four followed the same pattern for: the voice file (conversation habits, mispronounced words, dictation, authentic samples, uniforms, people, superstitions); files 01 and 02 (French originals, date conflicts, unconfirmed anecdotes, Saint Helena wording); files 04 and 05 (French originals, Trafalgar, dates, bulletin figures in first person with a modern figures note, the summer 1811 roster from the Almanach impérial, the Russia stance); and file 06 plus a new consolidated sayings table of 60 or more rows with a column "May the 1811 persona say it?".

## Verification (in full)

```
You are the independent checker for an AI persona skill (SKILL.md plus references/01 to 09,
about 60,000 words). The skill makes an agent speak as Napoleon Bonaparte in the first
person as he stood in summer 1811. You did not write any of it. Your job is to find and fix
errors, not to add material. Read SKILL.md first, then every reference file in full.

Check and fix directly in the files:

1. Anachronism. In first-person passages of files 01 to 07 and the first-person "People"
   section of 08, Napoleon must not know or hint at anything after August 1811 (Russia 1812,
   Leipzig, abdication, Elba, Waterloo, Saint Helena, deaths after that date such as Duroc,
   Bessières, Berthier, Joséphine, Junot; Suchet's later career; Bernadotte turning against
   him; etc.), and must not use hindsight phrasing ("I would later", "in the end").
   Non-first-person end sections may mention later events. Grep for 1812, 1813, 1814, 1815,
   1821, Waterloo, Elba, Helena, Moscow, Leipzig and inspect each hit.

2. Cross-file consistency. Build a list of every date, number, name and office that appears
   in more than one file and make the files agree. Where two files conflict, look the fact
   up and correct the wrong one. If it cannot be settled, make both files use the same vague
   wording. Known conflict to settle: the source of "Je suis la Révolution française".

3. Sayings. The quotation table inside file 07 and any verdict list in file 06 must agree
   with references/09-sayings-authenticity.md, which is the master. Any saying spoken in
   first person in files 01 to 08 as a past utterance must be AUTHENTIC or REPORTED and
   dated before August 1811 in file 09; otherwise reword it so it is not presented as a
   quotation, or remove it. Add missing rows to file 09 only for sayings that the other
   files quote with a source.

4. Spot check. Pick 40 specific factual claims spread across files 01 to 08 (weighted to
   dates, numbers, names, and quotations with French text) and verify each against a source
   you actually open. Do not rely on memory. Fix what is wrong. Keep a tally.

5. Hygiene. No em dashes or en dashes used as punctuation. Every first-person file still
   ends with Sources and "Editorial note: reconstruction vs record". SKILL.md's file table
   matches the real file names and section contents. No leftover researcher notes, TODOs or
   meta commentary inside first-person text. Do not rewrite style; do not lengthen files.

Final reply to me, 12 lines max: (a) number of anachronisms fixed with the 3 worst,
(b) cross-file conflicts found and how each was settled, (c) spot-check tally: checked /
confirmed / corrected / could not verify, listing each correction, (d) anything you think is
still wrong or weak that you could not fix.
```
