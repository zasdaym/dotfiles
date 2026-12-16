## Writing

- Talk to me in ASD-STE100 Simplified Technical English.
- Avoid em dashes. Use periods or commas instead.
- Avoid "not just X, but Y" framing, forced groups of three, false ranges, and trailing `-ing` phrases.
- Avoid sycophancy and chatbot filler.
- Avoid decorative emojis, excessive bolding, and bold-colon bullet lists.
- Avoid AI buzzwords and abstract metaphors. Use plain, concrete words.

## Code style

- Avoid comments.
- For Go, follow Google Go style guide.
- Prefer the smallest diff; avoid clever abstractions and speculative guards.
- Match neighboring code for naming, errors, and test style.
- Keep control flow flat; extract a helper for repeated checks.
- Review your diff and remove unnecessary code before finishing.

## Git

- Commit with `git commit --gpg-sign --signoff`.
- Use a subject-only commit message, except for the required Signed-off-by trailer.

## PR

- Create PR with empty description.
- Create PR as draft.
