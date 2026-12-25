# Which skill is the best default? Seven groups, judged again

Date: 2026-12-25

The skill maps in this repo compare similar skills from several packs and name one overall winner
per group. In seven groups that winner is Matt Pocock. Three AI judges looked at those seven again
and discussed them until they agreed. **They would pick a different overall winner in all seven:
Addy Osmani in four, Superpowers in three.**

This report is a second opinion. It does not change the maps: the pages and
[`compare.json`](../diagrams/_shared/compare.json) still show the earlier winners.

## Result

| Group | On the maps | This report | Confidence (J1 / J2 / Lead) |
|---|---|---|---|
| Carry out an approved plan | Matt Pocock | **Superpowers** | high / high / high |
| Reviewing a change | Matt Pocock | **Addy Osmani** | medium / high / high |
| Landing the work: PR and branch | Matt Pocock | **Superpowers** | medium / high / medium |
| Test-first coding (TDD) | Matt Pocock | **Addy Osmani** | medium / medium / medium |
| Turn the idea into a plan | Matt Pocock | **Addy Osmani** | medium / medium / medium |
| Finding and fixing bugs | Matt Pocock | **Superpowers** | medium / medium / medium |
| Which skill do I use? | Matt Pocock | **Addy Osmani** | low / medium / low |

## The question we asked

"Overall" means: the best default for a typical reader who is new to these packs, has this need,
uses **one** skill, and does not know which to pick.

This matters for the result. Matt Pocock's skills are built to work as a chain, with one setup step
at the start. Judging them one at a time hides that strength. If you plan to adopt a whole pack,
this report does not answer your question.

## Why, group by group

### Carry out an approved plan: Superpowers

- **For:** [subagent-driven-development](https://github.com/obra/superpowers/blob/bb92a77741419a4ab5f06e711a283343f1ada0c3/skills/subagent-driven-development/SKILL.md#L8) gives each task a fresh builder
  and a separate review, then reviews the whole branch at the end. It keeps going without asking.
- **Matt Pocock:** [implement-spec](https://github.com/mattpocock/skills/blob/49dd158d1076134a641b33efb035946536778336/skills/engineering/implement-spec/SKILL.md) builds tickets in parallel, but needs a spec,
  tickets and a configured tracker first, and reviews once, at the end.
- **Trade-off:** it uses more agent runs than the others.
- **Would change if:** the plan is only two or three small tasks, or cost matters most. Then Addy
  Osmani's [incremental-implementation](https://github.com/addyosmani/agent-skills/blob/702dac3bb2282d8c88c003acb15070e21331cd08/skills/incremental-implementation/SKILL.md).

### Reviewing a change: Addy Osmani

- **For:** [code-review-and-quality](https://github.com/addyosmani/agent-skills/blob/702dac3bb2282d8c88c003acb15070e21331cd08/skills/code-review-and-quality/SKILL.md#L10) checks correctness, readability,
  architecture, security and speed. It drops findings the code rules out, labels severity, and ends
  in approve or request changes.
- **Matt Pocock:** [code-review](https://github.com/mattpocock/skills/blob/49dd158d1076134a641b33efb035946536778336/skills/engineering/code-review/SKILL.md) uses two separate helpers, one for the spec and one for
  the repo's standards. It has no dedicated security or speed check, no severity labels and no verdict.
- **Trade-off:** the agent that wrote the code may also be the one reviewing it.
- **Would change if:** you only review code your own agent has just written. Then the fresh reviewer in
  Superpowers' [requesting-code-review](https://github.com/obra/superpowers/blob/bb92a77741419a4ab5f06e711a283343f1ada0c3/skills/requesting-code-review/SKILL.md).

### Landing the work, PR and branch: Superpowers

- **For:** [finishing-a-development-branch](https://github.com/obra/superpowers/blob/bb92a77741419a4ab5f06e711a283343f1ada0c3/skills/finishing-a-development-branch/SKILL.md#L10) runs the tests, asks
  whether to merge, open a PR or keep the branch, does it, and cleans up when that is safe.
- **Matt Pocock:** [pr](https://github.com/mattpocock/skills/blob/49dd158d1076134a641b33efb035946536778336/skills/engineering/pr/SKILL.md) gives the best PR text of the group, including how risky the merge is.
  Text is all it covers.
- **Trade-off:** it says little about how to write the PR.
- **Would change if:** you only need a PR that reviewers can follow. Then Matt Pocock.

### Test-first coding (TDD): Addy Osmani

- **For:** [test-driven-development](https://github.com/addyosmani/agent-skills/blob/702dac3bb2282d8c88c003acb15070e21331cd08/skills/test-driven-development/SKILL.md#L24) finds the project's own test commands
  first, and covers both new features and bugs.
- **Matt Pocock:** [tdd](https://github.com/mattpocock/skills/blob/49dd158d1076134a641b33efb035946536778336/skills/engineering/tdd/SKILL.md#L22) is much shorter and sharper on which tests are worth having, but
  writes no test until you confirm where it should go. A newcomer often cannot answer that.
- **Trade-off:** it is about five times as long as Matt Pocock's.
- **Would change if:** Matt Pocock's skill suggested a place for the test and went on by default.

### Turn the idea into a plan: Addy Osmani

- **For:** [planning-and-task-breakdown](https://github.com/addyosmani/agent-skills/blob/702dac3bb2282d8c88c003acb15070e21331cd08/skills/planning-and-task-breakdown/SKILL.md#L79-L104) gives every task acceptance
  criteria, a check, its dependencies and a size, and a person approves the plan. It needs no setup.
- **Matt Pocock:** [to-tickets](https://github.com/mattpocock/skills/blob/49dd158d1076134a641b33efb035946536778336/skills/engineering/to-tickets/SKILL.md) makes good linked tickets and handles wide refactors well,
  but expects its setup skill to have been run.
- **Trade-off:** the plan is less exact than the one from Superpowers'
  [writing-plans](https://github.com/obra/superpowers/blob/bb92a77741419a4ab5f06e711a283343f1ada0c3/skills/writing-plans/SKILL.md), which names files, signatures and tests.
- **Would change if:** the plan is for an agent to build from with no more questions. Then Superpowers.

### Finding and fixing bugs: Superpowers

- **For:** [systematic-debugging](https://github.com/obra/superpowers/blob/bb92a77741419a4ab5f06e711a283343f1ada0c3/skills/systematic-debugging/SKILL.md#L22-L42) is written for any bug. It reads the
  error and recent changes first, and stops to question the design after three failed fixes.
- **Matt Pocock:** [diagnosing-bugs](https://github.com/mattpocock/skills/blob/49dd158d1076134a641b33efb035946536778336/skills/engineering/diagnosing-bugs/SKILL.md) has the stronger gate: one command that fails on
  this exact bug, before any theory. But its
  [own guide](https://github.com/mattpocock/skills/blob/49dd158d1076134a641b33efb035946536778336/docs/engineering/diagnosing-bugs.md) says to use it on "the hard ones", and
  that firing on quick questions is its most-reported problem.
- **Trade-off:** its first steps are a list of questions, which is harder to check than a command.
- **Would change if:** the bug is hard, comes and goes, or is about speed. Then Matt Pocock.

### Which skill do I use?: Addy Osmani

- **For:** [using-agent-skills](https://github.com/addyosmani/agent-skills/blob/702dac3bb2282d8c88c003acb15070e21331cd08/skills/using-agent-skills/SKILL.md#L12-L44) has a tree from your situation to a skill, an
  order of work and a one-line table. The agent can load it without being told.
- **Matt Pocock:** [ask-matt](https://github.com/mattpocock/skills/blob/49dd158d1076134a641b33efb035946536778336/skills/engineering/ask-matt/SKILL.md) explains more, but only opens when you type it.
- **Trade-off:** the plugin does [not load it at the start of a session](https://github.com/addyosmani/agent-skills/blob/702dac3bb2282d8c88c003acb15070e21331cd08/hooks/session-start.sh#L5-L9).
- **Would change if:** you want the right skill used without asking. Then Superpowers'
  [using-superpowers](https://github.com/obra/superpowers/blob/bb92a77741419a4ab5f06e711a283343f1ada0c3/skills/using-superpowers/SKILL.md), which loads in every session but has no map of its skills.

## How the judges agreed

| Judge | Model | Role |
|---|---|---|
| J1 | Claude Opus | Judge |
| J2 | Gemini, through Antigravity | Judge |
| Lead | Claude Opus | Wrote the tables, judged, and ran the discussion |

1. J1 and J2 first judged alone, without seeing the winners on the maps or each other's picks.
2. All three positions and the best arguments on each side were then shared. Each judge had to answer
   the strongest argument against their own pick.
3. Four groups were agreed at the start of the discussion. Three were not:

| Group | J1 | J2 | Lead | What settled it |
|---|---|---|---|---|
| Turn the idea into a plan | Superpowers → Addy Osmani | Addy Osmani | Addy Osmani | J1 had rewarded build detail more than fit to the topic |
| Which skill do I use? | Superpowers → Addy Osmani | Addy Osmani | Addy Osmani | Superpowers has no map of its skills |
| Finding and fixing bugs | Superpowers | Superpowers → Matt Pocock → Superpowers | Matt Pocock → Superpowers | Matt Pocock's own guide, found by J1 |

On bugs, J1 and J2 both said Matt Pocock would also be an acceptable pick.

## Limits

- **Read, not run.** The judges compared the skill files. Nobody ran the skills on real work.
- **All judges are AI models**, and two of the three are the same model family. Agreement between them
  is weaker evidence than agreement between independent people.
- **Not fully blind.** The Lead knew the winners on the maps from the start. In the later rounds J1 and
  J2 saw them too, along with each other's positions, which can pull judges together.
- **Fixed versions.** Packs change quickly; these picks hold only for the versions below.
- **Two winners have no special case.** On the maps, Addy Osmani wins none of the listed situations in
  "Turn the idea into a plan" or "Which skill do I use?". The overall pick rests on being a good
  default, not on winning a situation.

## Versions compared

- [addyosmani/agent-skills](https://github.com/addyosmani/agent-skills/tree/702dac3bb2282d8c88c003acb15070e21331cd08) at `702dac3`
- [obra/superpowers](https://github.com/obra/superpowers/tree/bb92a77741419a4ab5f06e711a283343f1ada0c3) at `bb92a77`
- [mattpocock/skills](https://github.com/mattpocock/skills/tree/49dd158d1076134a641b33efb035946536778336) at `49dd158`
- [michael-denyer/pstack-claude](https://github.com/michael-denyer/pstack-claude/tree/6c45794659d458f30857cb78880a4f926cda7a75) 1.0.2 at `6c45794`
- [pbakaus/impeccable](https://github.com/pbakaus/impeccable/tree/c63b8dd7dd5a5f3c32eaabe1af76d0694f863ed2) at `c63b8dd` (only in "Reviewing a change")

pstack and Impeccable were in the comparison too. No judge picked either as the overall winner in
these seven groups.
