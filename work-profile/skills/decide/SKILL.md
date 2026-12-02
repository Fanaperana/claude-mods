---
name: decide
description: "Write one decision file in docs/decisions: the algorithm or technique, why, complexity, alternatives, failure case and unexplored ideas, with sources. The user predicts first. Use for a hard algorithm, data structure or architecture choice, or when the user asks why an algorithm or technique is used."
---

Decide or explain: $ARGUMENTS

1. **Find the facts.** For existing code, read the code and its tests first. Describe what the code does, not what its name or comments claim. For a new choice, read the brief and the real limits (data size, latency, memory, correctness).
2. **Ask for a prediction.** State the problem, the input size and the limits in five lines or fewer. Do not name the choice or hint at it. Ask: "Which algorithm or technique, and why?" Then end the turn. If the user answers "skip", or nobody can answer, write `skipped` and continue.
3. **Compare.** Examine at least two real alternatives and the simplest one that could work. State complexity with each variable defined, and whether it is worst case, expected or amortized. Measure when the choice depends on speed or accuracy. Otherwise write `not measured`. At most one measurement, under 100 lines of throwaway code outside the repository.
4. **Search.** Use web search for the technique and for the unexplored ideas. Open each source before you cite it. Keep private project, client and user data out of search queries. A source must support the sentence that cites it. Open six sources at most.
5. **Write** `docs/decisions/NNNN-<slug>.md`, with the next free number. Do not change code in this step.
6. **Reply** in 12 lines or fewer: the choice, the main reason, what the prediction got right, what it missed, one thing to learn, and the file.

Labels for unexplored ideas. Each idea has exactly one:
- `published`: a source describes it and reports a result. It is not tried in this project.
- `proposed`: a source suggests it, and you found little or no test result.
- `speculation`: your idea. No source. State the smallest experiment that could disprove it.

Never write that an idea is new or that nobody did it. Write "I found no example" and list the searches. If a source for `published` or `proposed` is missing, use `speculation`.

Judge the prediction honestly. If it is better than the current choice, say so and recommend it. If the current code is wrong, say so with a failing input.

Format, 70 lines or fewer, ASD-STE100, one idea in each sentence, no metaphors:

```markdown
# NNNN: <decision>

Date, status (proposed, accepted, replaced by NNNN), code location

## Problem
## Prediction
The user's words, then: correct, missed
## Choice
What it is, and how it works in 3 to 7 steps
## Cost
Time, memory, and the meaning of each variable
## Why here
## Alternatives
| Option | Cost | Why not here | When it is better |
## It fails when
One concrete input or condition, and the result
## Evidence
Tests and measurements with the command, or `not measured`
## Unexplored
| Idea | Label | Smallest experiment |
## Sources
```
