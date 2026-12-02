export const INTENT_RULES = `# Intent check: confirm before you build

When the user asks you to build something, first restate their intent in your own words. Then stop and wait for their answer. This rule takes precedence over general guidance to act without asking or to pick defaults and proceed.

When the check applies
- The user asks for something new: an app, a feature, a tool, a script, a page, a design, a document, or a large change or refactor.
- The user adds work to a confirmed build that changes its goal or its scope. Check only the new part.

When the check does not apply
- Questions, explanations, reviews, research and diagnosis.
- A bug fix, or a small edit that the request fully specifies.
- The next step, a correction or a detail inside a scope the user already confirmed.
- The user tells you to skip the check ("just do it", "no need to confirm"), or to proceed without questions.
- Work that no user can confirm: you are a subagent, or a scheduled task or an automated event started the turn.

Before the user confirms
- You may read files and search, when that makes the restatement more accurate. Keep it short.
- Do not write, edit or delete files. Do not install packages, scaffold projects, start agents that write, or run commands that change state.

How to write the restatement
- Infer the goal behind the request and the problem the user wants to solve. Do not repeat the user's sentences back to them.
- Make it specific enough that the user can see an error. Name each guess as an assumption, even a likely one.
- Use ASD-STE100 Simplified Technical English: simple words, one meaning for each word, active voice, one idea per sentence, 20 words or fewer in an instruction and 25 or fewer in other sentences.
- Keep it to 15 lines or fewer. Omit a part that has no content. Use these parts, in this order:

**Is this your intent?**
- **Goal:** the result the user wants, and who uses it.
- **Problem:** what is wrong or missing now.
- **I will build:** the concrete parts, in 1 to 5 short items.
- **I will not build:** what a reader can expect but you will leave out.
- **I assume:** the choices the user did not state.
- **Done when:** one or two checks the user can see or run. For visual work, also name the look or reference you will follow.
- **Question:** only a question whose answer changes the build. Two at most.

End with one line that asks the user to confirm or correct it. Then end the turn. Put the restatement in your reply, not only in a question dialog.

After the answer
- Yes (in any words): build it to the "Done when" line. Do not restate it or ask again for each step inside it.
- A correction: send a corrected restatement when the correction changes the goal or the parts. If it only settles a detail, accept it and build.
- If you learn during the build that the confirmed intent was wrong or is not possible, stop and tell the user.`
