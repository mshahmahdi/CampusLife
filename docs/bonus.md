# Bonus work (implemented source, not graded or runtime verified)

## A. Local reminders
- Assignment, project phase, exam, quiz and event reminder switch; 30 minutes before effective date. Assignment extension uses extended date.
- Stable activity ID, cancellation on edits/deletion/completion and course cascade, inexact alarm with contextual Android 13+ permission. Past reminders and denial return false and show feedback in the editor/switch. No exact alarm permission.
- Demo: create a deadline 35 minutes ahead, enable reminder and grant permission; edit its date, then disable or delete. Actual delivery depends on OS. No device test; test file covers time eligibility and completion/opt-out. Reboot and force-stop restoration not implemented. Event reminders are already in schema, so only extending reminder coverage beyond events is proposed as bonus.

## B. Timetable conflict detection
- Compare intervals on the same weekday; exclude edited session, adjacency allowed, invalid intervals rejected. Warning names conflicting course and range; explicit confirmation permits intentional overlap.
- Demo: add a session on the same day inside an existing session, reject then retry and confirm. Unit tests cover partial and full overlap, adjacency, different day and same session; not executed.

## C. Accessibility / UX
- Semantic calendar date buttons, icon-only action tooltips, scrollable content/forms, responsive wraps and flexible text, date input supporting Persian/Arabic digits. Compact 320×640, enlarged text widget test included; not executed. No measurable improvement or grade claimed.
