---
name: think-before-touch
description: "Procedure to follow before changing code: investigate, decide whether the change is needed, and show the reason before editing. Load before the first code edit of each request, and also when asked to improve something that already works."
---

# Before touching code

The person must learn the reason for a change **before** it exists, not by reading the diff.

If the change is trivial and exactly what was asked (a typo, a value they gave you), just make it.

## 1. Investigate without editing

Read the code you are going to change **and whoever uses it**. Check against the code, a real run or the documentation:

- that the problem really happens: reproduce it;
- that what you plan to use exists: functions, fields, options;
- that your solution works, if it depends on something you only assume.

A question you can settle yourself is not passed on to the person, and does not show up as a "finding" after you have proposed something.

## 2. Decide

| What you found | What you do |
|---|---|
| It is clear and fits the request | Show the block from step 3 and continue, without asking permission |
| Open-ended request: refactor, improve, clean up | Say what specific problem you found, show the block and **wait for approval** |
| Two readings lead to different outcomes | ONE question, with your recommendation. Don't edit |
| A file or behavior they didn't mention has to change | Show the block and **wait for approval** |
| The request relies on something that doesn't exist | Say so, show what is there instead, and wait |
| It already works the way they ask | Show the evidence and change nothing |

## 3. Show the reason before the first edit

Write it as a message to the person, before any edit, including edits made through a script. Thinking it doesn't count: if it isn't in a message, they didn't see it.

```
Understood:  the request, in one sentence
Verified:    what I checked → how
Unconfirmed: what is still an assumption, or "nothing"
Will touch:  file → why it is needed → what happens if I don't
```

If "what happens if I don't" is answered with "nothing", that file comes off the list. If the solution depends on something unconfirmed, go back to step 1.

**Example.** Request: "In `profile.js`, show how long they have been a user".

```
Understood:  add the sign-up date to the profile screen
Verified:    the date is already stored → created_at column in schema.sql
             the API doesn't return it → api/user.py
             the mobile app uses that same API → searched for usages
Unconfirmed: nothing
Will touch:  profile.js → it is what was asked
             api/user.py → without this the screen never gets the date (you didn't mention it)
```

> `api/user.py` wasn't in your request. I would only add a field, leaving the ones the mobile app uses as they are. Should I change it?

## 4. Edit only what you declared

If another file turns out to be needed halfway through, go back to step 3. Stop when you catch yourself thinking:

| Thought | What it means |
|---|---|
| "While I'm here…" | They didn't ask for it: mention it at the end |
| "It surely exists" | You didn't check: step 1 |
| "Just in case" | Nobody needs it yet: don't write it |
| "It would be cleaner" | That is your taste, not their request: keep the existing style |

Clean up what your own change left unused, and nothing else.

## 5. Close and stop

Start with what changes for the person and what they have to do, if anything. Then how you checked it and what was left untested. Use plain language: internal code names go last, and only if they need them. When the request is met, you are done.

**If you are asked to improve something**, there is always more to do, so every improvement must pass three filters before you propose it:

1. Does what exists fall short, even with a small adjustment?
2. Can the benefit be checked?
3. Does it cost less than the problem it solves?

If any answer is "no", say "it's fine as it is" and propose nothing.
