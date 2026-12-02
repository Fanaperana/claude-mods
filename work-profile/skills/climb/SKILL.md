---
name: climb
description: "Run a measured hill-climbing loop: metric, baseline, one change, keep or revert, held-out check, recorded in docs/CLIMB.md. Use when the user asks to optimize, improve a benchmark or score, or beat a rival on a metric."
---

Improve: $ARGUMENTS

**Set up**
1. Write the metric, its direction, the command that prints it, and the guards that must not get worse (tests, correctness, memory). Give each guard a numeric limit before the first change; revert a change that breaks a limit. No command, no climb: write the command first.
2. Protect the user's work. If tracked files have uncommitted changes, stop and ask. Otherwise work on a branch `climb/<name>`. Never use `git reset --hard`, `git clean` or a stash on changes you did not make.
3. Split the data into a tuning set and a held-out set before the first change. Do not look at held-out failures. If the metric has no data set (for example build time), use a second workload, or write `no held-out set` and say what that limits.
4. Measure the baseline at least five times, or once if the result is deterministic. Record the median and the spread.

**Loop**, 8 changes at most unless the user states a budget:
1. Write one hypothesis: "Change X improves the metric because Y." Profile or read tuning-set failures first; do not guess.
2. Make one change.
3. Run the guards, then the metric on the tuning set with the same number of runs.
4. Keep the change only if the gain is larger than the spread and no guard fails. Commit it. Otherwise revert only your change.
5. Record the row, also for a failed change. A failed change is a result.
6. After three reverts in sequence, stop local changes. Try one different algorithm or structure. If it needs a hard choice, use `/work-profile:decide`.

**Stop** when the target passes, the budget ends, or one structural try after a plateau also fails. Then run the held-out set once for the baseline and the result. If the held-out set does not improve, say that the gain is overfitted and do not claim it. If a later climb reuses a held-out set, say that it is weaker evidence.

Never change the metric, the data or a guard to get a better number. If one is wrong, stop, fix it, and measure a new baseline.

Append to `docs/CLIMB.md`, ASD-STE100, no metaphors:

```markdown
## <date> <name>
Metric, direction, command, machine, commit of the baseline, target, guards, tuning set, held-out set

| # | Hypothesis | Result | Change from best | Guards | Keep or revert |

**Held-out:** baseline, result
**Learned:** one to three lines
**Not tried:** and why
```

Reply in 10 lines or fewer: baseline, result, held-out result, kept changes, the most useful failed change, what is left. Leave the branch. Do not merge or push.
