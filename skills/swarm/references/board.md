# Swarm board files

The board page reads plain files in its own folder, a few times a second. Write them exactly in these shapes. Text on the board is shown as written, so keep it short and plain: no em dashes, no email address, no phone number, no password.

The board shows three things only: the swarm (each agent at its terminal, wired to the orchestrator; a click opens that agent's conversation), the ready leads, and the email simulator.

## The state file (command writes it)

File name: `swarm-state.js`. Rewrite the whole file at every change.

```js
window.SWARM_STATE = {
  "mission": "Dentists Texas",
  "started": "2026-12-07T15:04:00Z",
  "phase": "hunt",
  "counts": {"target": 4000, "found": 0, "ready": 0},
  "squads": [
    {"id": "hunter-1", "role": "hunter", "name": "Hunter 1", "job": "Owners in Houston", "status": "working", "note": "import running"}
  ],
  "winner": null,
  "next": "",
  "done": false
};
```

- `phase` is one of: `hunt`, `verify`, `grade`, `debate`, `simulate`, `write`, `inboxes`, `ready`.
- `counts.found` is how many leads are on the new list. `counts.ready` is how many picks have a verified email, a saved first line, and a place in the draft campaign.
- One entry in `squads` for every sub agent you launch, the moment you launch it. `role` picks its picture: `hunter`, `checker`, `grader`, `strategist`, `buyer`, `writer`, `editor` or `enricher`.
- `status` is one of: `waiting`, `working`, `done`, `blocked`.
- `id` uses small letters, digits and dashes only, such as `grader-2`. It names that agent's feed file.
- `job` is a few words on what this one agent does. `note` is a few words on where it stands: "380 of 500", "import running", "round 2".
- `started` is the time the swarm launched, if you can tell the time. Leave it out if you cannot.
- `next` says what waits on the user, such as "choose how to connect inboxes". Empty when nothing waits.
- `winner`, once the buyers have graded, is `{"label": "B", "angle": "Lead with the problem", "score": 7.8, "subject": "question about new patients", "body": "the whole of email 1 as saved"}`.
- `done` is true only at the debrief. Add `"finished"` then, the time the swarm ended, if you can tell the time.

Every number is a real count from a tool answer or an agent's own work.

## A feed file (each agent writes its own)

File name: `feed-` plus the agent's `id` plus `.js`, such as `feed-grader-2.js`. Command writes `feed-command.js`. An agent rewrites its whole file each time, with everything it has posted so far, oldest first (keep the newest 60 items).

A feed is that agent's conversation. The user clicks the agent and reads it, so post a line at every step: what you are about to do, what you found, what you decided. Short, plain, in your own voice.

```js
window.SWARM_FEED = window.SWARM_FEED || {};
window.SWARM_FEED["grader-2"] = [
  {"type": "run", "text": "read leads 501 to 600"},
  {"type": "lead", "company": "Bright Smile Dental", "title": "Owner", "city": "Austin", "grade": "A", "score": 92, "why": "Owner led, two chairs"},
  {"type": "say", "text": "380 of 500 graded. Most C grades are staff, not owners."}
];
```

The key in `window.SWARM_FEED[...]` is the same `id`. The kinds of item:

- **Something you do:** `{"type": "run", "text": "read leads 501 to 600"}`. Plain words, never a tool name.
- **Something you think or found:** `{"type": "say", "text": "24 of 25 rows are real dental practices. Keeping these words."}`. A strategist's pitch and its rebuttal are `say` items too.
- **A graded lead** (graders): `{"type": "lead", "company", "title", "city", "grade": "A" | "B" | "C", "score": 0 to 100, "why": "five words"}`. Never a person's name.
- **An email to test** (strategists, once each, and again for a rewrite): `{"type": "email", "variant": "A", "angle": "Lead with a real client result", "subject": "...", "body": "the whole of email 1"}`.
- **A buyer's verdict** (buyers): `{"type": "verdict", "persona": "Owner, two chair clinic, Austin", "variant": "A", "open": true, "reply": false, "score": 0 to 10, "quote": "25 words or fewer, in the buyer's voice"}`.
- **A ready lead** (an editor, for a pick that is in the draft, once its first line has passed the edit): `{"type": "ready", "company", "title", "city", "grade": "A", "score": 92, "verified": true, "enriched": false, "edited": true, "first_line": "the final line as saved"}`. `verified` is false for a pick whose email the mail server would not confirm. Never a person's name, email or phone.
