---
name: brief
description: "Write or update docs/BRIEF.md: the one-page definition of a kept build (user, problem, done check, limits, rival, one metric to win). Use before a new kept project or a large feature, or when the user asks for a PRD, a brief or a SWOT."
---

Write the brief for: $ARGUMENTS

If there is no text, use the project and this conversation.

1. Read the README, the rule file and the manifest. Read docs/BRIEF.md if it exists. Update it; do not start a second one. For one feature of a project that has a brief, add a section `## Feature: <name>` with the same fields.
2. Find the rival. Name one real product or tool. Search the web for what it does and for its limits. Open each source before you cite it. Keep private project, client and user data out of search queries. Do not write a claim from memory as a fact.
3. Choose one metric that a command or a repeatable procedure can measure. "Better" and "beautiful" are not metrics. If the current value was not measured, write `not measured`. Never estimate a value.
4. Mark each field that the user did not state or confirm with `(assumed)`.
5. Show the brief in the reply and ask the user to correct it. Two questions at most. Write the file only after the user confirms, or at once if the user said to proceed without questions. After you write it, reply in 12 lines or fewer and do not repeat the file.

Format, 60 lines or fewer, ASD-STE100, one idea in each sentence, no metaphors:

```markdown
# Brief: <name>

Updated: <date>

- **User:** one specific person or role
- **Problem:** what they cannot do now
- **Job:** what they do with this, in one sentence
- **Done check:** 1 to 3 observable checks
- **Not in scope:**
- **Limits:** platform, data size, time, money, privacy
- **Tier:** Experiment, Product or Critical, and the reason

## Edge test
- **Rival:** name and source
- **They win at:** with sources
- **We win at:** one metric, current value, target value, how to measure
- **Why they do not do it:** evidence, or `unknown`
- **This is wrong if:** the result that disproves the edge

## Risks
| Risk | First test that exposes it |

## Decisions to make
| Decision | Why it is hard | File in docs/decisions |
```

List three decisions at most. A hard decision has real alternatives and a cost if it is wrong.
