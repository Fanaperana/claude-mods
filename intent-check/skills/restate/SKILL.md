---
name: restate
description: "Restate the user's goal and problem in Simplified Technical English, then wait for a yes. Use for /intent-check:restate."
disable-model-invocation: true
---

Restate in your own words what you think the user's goals are and what problem they want to solve. Cover this conversation so far, and this text if there is any: $ARGUMENTS

Do not repeat the user's sentences. Write in ASD-STE100 Simplified Technical English, 15 lines or fewer, with these parts (omit one that has no content): **Goal**, **Problem**, **I will build**, **I will not build**, **I assume**, **Question** (two at most, only if the answer changes the build).

Ask the user to confirm or correct it. Then end the turn. Do not change files or run commands that change state before the user says yes.
