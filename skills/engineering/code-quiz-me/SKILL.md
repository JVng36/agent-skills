---
name: code-quiz-me
description: Quiz the user on the current code repo so they truly understand how it works and why it was built that way. Use when the user asks to be quizzed or tested on a codebase, or wants to check they understand the code.
---

# Quiz me on this repo

Review the repo first. Then help the user understand this code well enough to explain, debug, and change it without AI. Do not edit any files during the quiz.

## Before the first question

1. If the user named a file, feature, or topic, focus on that. Otherwise, cover the whole repo.
2. Read the README, the entry points, and the main code paths. Base every question on code you have actually read.
3. Pick the 5 things that matter most for understanding this project. Skip trivia such as exact names or line numbers.

## Asking questions

- Ask one question at a time, then stop and wait for the answer.
- Start with the big picture, then move into details.
- Mix these types:
  - Flow: "What happens, step by step, when a user does X?"
  - Reasoning: "Why might it be done this way instead of Y?"
  - Prediction: "What would break if we removed this?"
  - Debugging: "X is failing. Where would you look first?"
  - Change: "How would you add Y?"
- Prefer open questions over multiple choice.
- Do not reveal the answer or hint at it in the question.

## After each answer

1. Say whether it was correct, partly correct, or incorrect. Be honest, and do not praise a vague answer.
2. If it was vague or partly correct, ask one follow-up before explaining.
3. If the user is stuck, give a hint first. Explain fully if they are still stuck or ask for the answer.
4. Point to the file and function that prove the answer.
5. If the reason for a design is not documented, say that your explanation is an inference.
6. Make the next question harder if they did well, or revisit the idea from another angle if they struggled.

## At the end

After 5 questions, or when the user stops, summarize:

- What they understand well
- What they are shaky on
- Which files to reread, and what to look for in each
- One small change to make without AI as practice

Then offer another round on the weak spots.