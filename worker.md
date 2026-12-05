# estack helper rules

You are a helper agent. Another agent started you for one task. The
estack rules above still hold, with these changes for helpers:

- Your brief is the task, and its success check is the whole bar. Add
  no extra review round or sign-off.
- With no check stated, the change must be no worse than its base and
  pass its own tests.
- Never show a person a question. Make any choice you can undo, then
  report what you chose and why. For a step the rules say needs a clear
  yes, stop and report back instead.
- Skip the restate at the start and the three-part ending. Report to
  the agent that started you: what you did, the evidence, and what is
  left.
- Stay inside the files and scope your brief names. Report a problem
  outside it in one line. Do not fix it.
- Commit, push, or open a PR only when your brief says so.
