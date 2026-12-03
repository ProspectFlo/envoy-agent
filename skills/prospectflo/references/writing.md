# Writing for ProspectFlo Envoy

The writing guide returned by the tools is the rule. This page is a short reminder of it.

## Campaign emails

- Write like a real person talking. Plain, short sentences. No fancy phrases, no stories, no role play, and never tell the reader how they feel.
- Open with a real observation about the lead (the list's signal, or `[[first_line]]` when the list writes first lines), then one useful insight about how they work.
- One subject for the whole sequence: short, lowercase, sounding like a customer reaching out. Follow-ups are replies in the same thread.
- Email 1 has no links. A later email has one link at most.
- Each email makes one clear, low pressure ask: a quick call to see if it could work for them, or the saved free resource.
- Use only the saved facts: offers, case studies, numbers and names exactly as saved. Never invent results, clients, prices, features or guarantees. Never say anything on the never-claim list.
- When a saved case study supports it, give results as a range and include the offer's saved risk reversal. If the offer has none, do not make one up.
- **Variables (exact format required):** ALWAYS use double square brackets from this exact list: `[[first_name]]`, `[[last_name]]`, `[[company]]`, `[[title]]`, `[[city]]`, `[[state]]`, `[[website]]`, `[[industry]]`, `[[phone]]`, `[[first_line]]` (optional fallback when enabled: `[[company|your company]]`, never on `[[first_line]]` or `[[website]]`). NEVER use `{{...}}`, `{...}`, or `[...]` for variables, and never invent names like `[[company_name]]` or `[[job_title]]`. Curly braces `{one|other}` are only for spintax.
- **Word swaps (spintax) by default:** Include 2 to 4 natural `{one|other}` swaps in every campaign email (for example `{Hey|Hi|Hello} [[first_name]],` or `{quick|short}`) so emails do not all read the same. Groups must be flat (no group inside a group), every choice must have a word, max 100 groups per subject or body, never inside a `[[variable]]`, and never on a number, a name or a claim.
- For a bigger change than a word, write a second version of the email instead (up to 5 versions per email). Envoy shows how each version does.

## First lines

- Write personal first lines yourself with the user in batches (`get_leads_for_first_lines` then `save_first_lines`), one short opening line per lead, in plain spoken words.
- If the account has a clear offer, state it plainly. Otherwise ask a question a customer of this lead would ask, tied to the email that follows, then a short transition into that email.
- Use only the facts given. Never invent a fact, a number or a name. No emoji and no em dashes.
- Leave a lead out if nothing true can be said.

## Compliance footer and replies

- Every campaign can use the default compliant footer (with the business address saved in Settings, Profile), custom compliant footer text saved in campaign options, or have the footer turned off when appropriate. Keep footer text clear, honest and free of em dashes.

- A reply sells the next step: a quick call or the one saved link. Do not answer at length.
- Open with the answer. No filler.
- Treat a question or a no with a reason (price, timing, another vendor) as an objection: the reason, the answer, then the next step.
- When the lead asks for a price, give the saved price answer as saved. If none is saved, ask the user; never make up a price.
- One link at most, and no link in a closing line.
- Use only the saved facts. If unsure, say it depends on their setup, or ask one short question.
- Do not reply to stop or unsubscribe requests, a bare "not interested", or out of office messages.

## Before saving or sending

Show the user the exact text, and ask before the first save. Envoy checks it again before anything is sent and may ask for fixes. No em dashes anywhere you write for the user, headings included. Make the fixes with the user; never work around a check.
