# Requirements traceability (before implementation)
Sources: uploaded assignment PDF pp. 1–4, prompt.txt sections 1–7, [repository](https://github.com/sahrif-mp-ir/14051-HW2), [DATABASE_SCHEMA.md](https://github.com/sahrif-mp-ir/14051-HW2/blob/main/DATABASE_SCHEMA.md) sections 2–3. The schema was readable; the binary `CampusLife_inspect.figcraft`, `Campuslife Product Overview.pdf` and logo could not be retrieved. GitHub listing and raw URLs were checked; raw requests failed. No actual design frames were available. All visual choices and interactions not explicitly described by these sources are provisional.

| Screen / flow | Reference | Planned implementation |
|---|---|---|
| Home | PDF p2; prompt §3 | Active semester summary, today's classes and dated activities, upcoming deadlines; tap to edit/details; empty states |
| Timetable | PDF p2; schema 2.3 | Saturday-first weekly schedule, 24-hour times, add/edit/delete recurring sessions, conflict dialog, empty day |
| Classes | PDF p2; schema 2.1–2.2 | Active-term course list, title/code/instructor/credits/room/color, add/edit/delete confirmation, course detail |
| Course detail | PDF p2; schema 2.4–2.9 | Assignment checklist and extension, phase-based projects with tasks, exams (midterm/final) and quizzes with preparation slider, forms and deletion |
| Calendar | PDF p2; prompt §3 | Persian calendar dates, month navigation, daily items including recurring classes, detail links, empty date |
| Events | PDF p2; schema 2.10 | Categories, venue, organizer, date/time, reminder, personal/university filter, CRUD |
| Profile/settings | PDF p2; schema 2.1, 3 | Student info, term title and dates, theme, local JSON export via clipboard |
| Reminders | prompt §5; schema 2.10 | Android local alarm, permission request, stable IDs, edit/delete cancellation |
| Accessibility | prompt §5 | Labeled icon buttons, scrollable forms, flexible text, widget test |

Scope conflict: schema proposes Drift/SQLite and semester archiving; assignment permits local/mock data. Implement local JSON via SharedPreferences, one editable active semester; no archive UI, backend or login. Schema has reminder support; event reminder is not claimed as new bonus; deadline reminder extends it. Exact approved navigation and visual states remain unverified.
