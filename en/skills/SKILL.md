---
name: think-before-touch
description: "Procedure to follow before changing code: investigate, decide whether the change is needed, and show the reason before editing. Load before the first code edit of each request, and also when asked to improve something that already works."
---

# Before touching code

The person must learn the reason for a change **before** it exists, not by reading the diff.

If the change is trivial and exactly what was asked (a typo, a value they gave you, a small function they fully described in a file they named), or if they told you to just do it, make it without waiting. For everything else, the reason comes first and the edit comes after their "yes".

## 1. Investigate without editing

Read the code you are going to change **and whoever uses it**. Check against the code, a real run or the documentation:

- that the problem really happens: reproduce it;
- that the cause is the one you think: before settling on it, look for what contradicts it;
- that what you plan to use exists: functions, fields, options;
- that your solution works, if it depends on something you only assume.

A question you can settle yourself is not passed on to the person, and does not show up as a "finding" after you have proposed something.

## 2. Decide

| What you found | What you do |
|---|---|
| It is clear and fits the request | Show the block from step 3 and **wait for approval** |
| Open-ended request: refactor, improve, clean up | Say what specific problem you found, show the block and **wait for approval** |
| It is large: several stages, or decisions that can be approved separately | Show the stages in order, one line each, and the block for the first one only. **Wait for approval** before each stage |
| Two readings lead to different outcomes | ONE question, with your recommendation. Don't edit |
| A file or behavior they didn't mention has to change | Show the block and **wait for approval** |
| The request relies on something that doesn't exist | Say so, show what is there instead, and wait |
| It already works the way they ask | Show the evidence and change nothing |

## 3. Show the reason before the first edit

Write it as a message to the person, before any edit, including edits made through a script. Thinking it doesn't count: if it isn't in a message, they didn't see it. End your reply there, with a question; you edit once they say yes.

Only an explicit approval given after the block counts. A "yes" to an idea, given before you showed it, is not enough: show the block and wait.

```
Understood:  the request, in one sentence
Verified:    what I checked → how
Unconfirmed: what is still an assumption, or "nothing"
Simpler:     the simplest alternative → why it falls short, or "this is it"
Will touch:  file → why it is needed → what happens if I don't
```

If "what happens if I don't" is answered with "nothing", that file comes off the list. If the solution depends on something unconfirmed, go back to step 1.

Also show the code you propose: all of it if it is a few lines, only the key fragment if it is more. Say whether you already tested it.

**Simple first; SOLID when there is coupling.** If a simple solution meets the request, use it. Split into another piece only if you see one of these signs in the code, and say which:

- making this change means modifying parts that have nothing to do with it;
- the new part can't be tested without bringing up something unrelated, like the database, the network or the screen;
- the class or file already mixes responsibilities and this would add another.

Split the minimum that removes that sign. If existing code has to be reorganized, propose that separately.

**Example.** Request: "In `ChatPanel.swift`, show errors in red".

```
Understood:  turn the status text red when there is an error
Verified:    the error is already stored → lastError in ChatState.swift
             the panel only gets a String, it can't tell it is an error → update() in ChatPanel.swift
             update() is called from a single place → searched for usages
Unconfirmed: nothing
Simpler:     infer the error from the text, without touching StatePresenter → breaks if the message changes
Will touch:  ChatPanel.swift → it is what was asked
             StatePresenter.swift → without this the panel never learns it is an error (you didn't mention it)
```

```swift
// ChatPanel.swift, update()
statusLabel.textColor = isError ? .systemRed : .secondaryLabelColor

// StatePresenter.swift
isError: state.chat.lastError != nil
```

> It compiles in a copy; I haven't seen it on screen yet. `StatePresenter.swift` wasn't in your request. I would only pass one more value, `isError`, when calling `update()`. Should I change it?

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
