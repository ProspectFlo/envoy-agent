# ProspectFlo Envoy tools

Keep this simple for the user: do not dump tool names or raw JSON in chat unless they ask for technical details.

## Two-step confirmation rule

Any tool marked **ask first** returns a preview and a `confirmation_token` (or for `build_a_list`, call once with `confirmed: false` to preview and again with `confirmed: true` only after a clear yes). Always show the exact preview (counts, recipients, domains, email copy, cost or action), ask for confirmation, and **end your turn**. Never call the confirmed step until the user sends a fresh yes in the next message.

Campaign writes (`save_campaign_sequence`, `save_campaign_options`, `save_campaign_reply_agent`) also return a preview and `confirmation_token` whenever the campaign is actively sending (and `save_campaign_options` always asks when turning `auto_reply` on). Treat those with the exact same two-step pause and ask flow.

## Account and help

- `get_account_overview`: account plan, live onboarding readiness summary, inboxes, lists, campaigns and Enbox counts.
- `search_help`: search ProspectFlo Help Center articles by keyword.
- `get_help_article`: read one Help Center article by slug.

## AI agent setup

- `get_ai_agent_setup`: saved business facts (website, company description, named ICPs / who you sell to up to 15, named cold offers up to 15, client results, typed links, price answer, structured objection handlers, never-claim rules, reply settings) and `setup_ready` status.
- `save_ai_agent_setup`: save or update those business facts (including named ICPs, named offers and structured objection handlers) so replies and campaign writing stay accurate.

## Inboxes and domain orders

- `get_inbox_status`: connected inboxes, warmup state (`Ready`, `Warming`, `Paused`, `Needs attention`), daily capacity and active sending state. For each inbox, `daily_campaign_limit` is the limit set on it and `campaign_limit_today` is what it can send today. An inbox that is new to campaign email can send 5 on its first day and 5 more each day after, never above its limit; after 10 days its full limit applies (`slow_ramp_active`).
- `get_inbox_connect_guide`: step-by-step instructions and Envoy web app links to connect Gmail, Microsoft 365 or custom SMTP inboxes (never take passwords in chat).
- `get_inbox_dns_records`: the SPF, DKIM, DMARC and mail routing records an inbox on the user's own domain needs (type, host, value), and which are there now for domains of connected inboxes. Changes nothing; the `dns-setup` skill says how records get added.
- `get_inbox_buying_advice`: when to connect existing inboxes vs. buy custom Google Workspace domains or Instant prewarmed inboxes, plus warmup guidance.
- `check_inbox_domains`: check custom domain availability by brand keyword or exact domain names (pass one or the other, never both), plus reusable owned domains.
- `list_instant_inboxes`: browse prewarmed domains and inboxes ready right away, with inbox counts, warmup age and pricing.
- `quote_inbox_order`: lock pricing, calculate today's total and monthly renewal, and verify `checkout_ready` for a `custom` or `instant` inbox order.
- `prepare_inbox_checkout` (**ask first**): requires signed quote fields and `terms_accepted: true`; previews first, then creates an unpaid order and returns a `checkout_url` for Stripe Checkout so the user pays themselves.
- `list_inbox_orders`: list past and unpaid inbox orders and checkout links.
- `discard_unpaid_inbox_order` (**ask first**): cancel an unpaid checkout order after preview confirmation.

## Lead lists, uploads, verification and instant leads

- `list_lead_lists`: all lead lists, status, counts and linked campaigns.
- `get_lead_list`: details and column fields of one list.
- `get_list_leads`: browse leads inside a list with pagination and status filtering.
- `create_lead_list`: create a new empty lead list.
- `update_lead_list`: rename or update a list's notes.
- `archive_lead_list` (**ask first**): archive a lead list after showing preview details.
- `remove_lead_from_list`: remove a specific lead row from a list.
- `merge_lead_lists` (**ask first**): merge two or more lead lists cleanly without creating duplicates, with destination preview.
- `copy_approved_leads`: copy approved leads from one list to another without removing them from the source.
- `move_approved_leads` (**ask first**): move approved leads between lists (asks first when moving into a sending campaign).
- `clear_list_leads` (**ask first**): permanently remove leads from a list after showing the count preview.
- `export_list_csv`: export a lead list as downloadable CSV output.
- `search_instant_leads`: search instant B2B leads using structured filters (titles, seniority, company size, industries, location, keywords).
- `import_instant_leads` (**ask first**): import matched instant leads into a list (asks when importing into a sending campaign; always relay `place_note` cleanly). It runs in the background and answers an import id.
- `get_instant_import`: follow one Instant leads import by its import id: running, done or failed, how many were asked for and added, and why any were left out.
- `fetch_public_google_sheet`: inspect a public Google Sheet URL and preview columns and row counts before importing.
- `upload_and_enrich_list` (**ask first**): ingest CSV rows or a fetched Google Sheet into a lead list, verify and optionally enrich contacts (asks first when target is linked to a sending campaign).
- `verify_list_emails`: run email verification on an uploaded or imported list.
- `get_list_verification`: check email verification progress and valid/risky/invalid breakdown for a list.
- `enrich_leads` (**ask first**): enrich selected leads or list rows with verified contact details and company fields (asks first when feeding a sending campaign).
- `verify_campaign_uploads`: trigger email verification across leads uploaded directly into a campaign.
- `get_enrichment_status`: check progress on an active enrichment job.
- `import_leads` (**ask first**): import JSON lead rows directly into a list after preview when needed.
- `get_lead_import`: check status and summary of a lead import job.

## Review Queue

- `get_review_queue`: view leads waiting for human review on a list.
- `dismiss_leads`: dismiss weak or off-fit leads from the review queue.
- `approve_leads` (**ask first**): approve leads for outreach (asks first when the list feeds an actively sending campaign).

## Envoy Scout and Build a List

- `get_scout_status`: check whether the user's Envoy Scout desktop app is online and paired.
- `get_scout_download`: get the official Envoy Scout installer link for macOS or Windows so you can offer to download Envoy Scout for this computer.
- `build_a_list` (**ask first**): create a Scout 3.0 targeting run from business facts, geography and buyer titles (no Envoy signals, auto-approve, or Envoy AI first lines; leads land in Review Queue for you to evaluate fit and write first lines); always preview (`confirmed: false`), show target summary and ask first before `confirmed: true`.
- `update_list_build`: update targeting filters or settings on an existing list build before running.
- `get_list_run`: check run progress, discovered count and health for one Scout build.
- `get_list_run_leads`: inspect discovered leads and evidence from a Scout run.
- `pause_list_run`: pause an active Scout list run.
- `resume_list_run` (**ask first**): resume a paused Scout list run (asks first with a preview when the run feeds a sending campaign).
- `cancel_list_run`: cancel a Scout run that is no longer needed.

## First lines

- `get_leads_for_first_lines`: fetch leads that need first lines so you write crisp custom openers yourself from the lead facts.
- `save_first_lines`: save your custom first lines onto lead records cleanly before starting outreach.

## Campaigns

- `list_campaigns`: list campaigns with status, linked lists, daily cap and delivery summary.
- `get_campaign`: full details, sequence steps, options, linked lists and assigned inboxes for one campaign.
- `get_campaign_analytics`: sends, bounces, replies, reply rate and sequence performance for a campaign.
- `get_campaign_leads`: inspect leads enrolled in a campaign and their current status.
- `get_campaign_send_status`: inspect live daily send usage, queue health and next send window.
- `create_campaign`: create a new draft campaign with sequence and options (does not start sending).
- `rename_campaign`: rename an existing campaign.
- `archive_campaign` (**ask first**): archive a campaign after preview confirmation.
- `get_campaign_writing_brief`: fetch saved company facts, named ICPs (up to 15), named offers (up to 15), case studies, links and target summary to write grounded cold email copy.
- `save_campaign_sequence`: save multi-step cold email subjects and bodies (plain text, variables like `[[first_name]]` and `[[first_line]]`, flat `{one|other}` spintax; requires preview confirmation if sending).
- `save_campaign_schedule`: update timezone, sending days and send window hours.
- `save_campaign_options`: configure assigned inboxes, daily limit, stop-on-reply, `group_send`, `unsubscribe_footer` / `unsubscribe_footer_text`, and per-campaign `auto_reply` toggle (never pick inboxes or a daily limit yourself; asks first when sending or turning `auto_reply` on).
- `get_campaign_reply_agent`: read a campaign's AI reply agent settings (`reply_goal`, `effective_reply_goal`, `offer_id`, `case_study_id`, `price_answer`, typed `links`, structured `objections` up to 10, `never_claim` and inherited defaults).
- `save_campaign_reply_agent`: update a campaign's AI reply agent settings (`reply_goal`, `offer_id`, `case_study_id`, `price_answer`, typed `links`, structured `objections` up to 10, `never_claim`; asks first with preview if sending).
- `preview_list_link`: preview how linking or auto-porting a lead list affects campaign leads and duplicates.
- `link_list_to_campaign` (**ask first**): link a lead list to a campaign (a list links to one campaign; a campaign can have multiple lists; asks first when linking or porting into a sending campaign).
- `unlink_list_from_campaign`: unlink one lead list (by `list_id`, optionally with `campaign_id` to check the link), or a campaign's only linked list (by `campaign_id` alone). A campaign with several linked lists needs `list_id` for the list to unlink.
- `start_campaign` (**ask first**): launch a ready campaign after showing inboxes, daily cap, schedule, lead count and copy preview.
- `pause_campaign`: pause a live sending campaign immediately.

## Pipeline (the board of replied leads)

Envoy is not a CRM. The Pipeline is a simple board for keeping up with leads who replied: stages such as Replied, Interested, Called, Appointment booked and Closed, one card per lead. A lead is in one stage at a time, and Leads, Campaign Leads and the Enbox show that same stage. A card moves forward by itself when a lead replies or is marked interested or booked; a stage a person chose holds until something new happens. Moving a card never changes a tag, an Enbox label or any sending.

- `get_pipeline`: every stage in order with its name, lead count (999+ past that) and newest cards, plus the `revision` needed to save stages. For more cards of a stage, call `get_pipeline_stage_leads`.
- `get_pipeline_stage_leads`: page through one stage, 50 cards at a time, with the `next_cursor` it gives. A page can be short or empty and still give a cursor.
- `search_pipeline`: find a lead on the board by name, company, email or phone; a full email address finds its lead anywhere on the board.
- `get_pipeline_lead`: open one lead: stage, tag, contact details, campaign, emails sent, and the Enbox `thread_id` of its conversation (read it with `get_thread`; answer with the reply skill).
- `move_pipeline_lead`: put a lead in a stage, or take it off the board with stage `crm_off`. The answer says which stage the card shows in.
- `save_pipeline_stages`: rename, recolor, reorder, add or remove stages (up to 10) with the `revision` from `get_pipeline`. Only removing a stage asks first (**ask first**): it returns a preview and a `confirmation_token`; show which stages go and how many cards, and **end your turn**. Replied, Interested and Appointment booked can be renamed but never removed.

## Enbox and Auto-Reply

- `list_threads`: list Enbox reply threads with filters (unread, inbox view, label, campaign, held status).
- `get_thread`: read one full email thread (`body_source`, labels, follow-up state and held notes).
- `set_thread_label`: apply a label such as interested, meeting booked, not interested or referral.
- `archive_thread`: archive a resolved thread out of the active inbox.
- `mark_thread_read`: mark a thread as read.
- `get_reply_brief`: fetch full thread context plus saved business facts and booking link before drafting a reply.
- `send_reply` (**ask first**): send a reply in an existing thread only after showing recipient, subject and exact text and receiving a yes.
- `compose_email` (**ask first**): send a new standalone email from a connected inbox only after showing full recipient, sender inbox, subject and body preview and receiving a yes.
- `hand_back_thread`: return an escalated or paused thread back to normal Enbox handling.
- `list_followups`: list scheduled or pending follow-ups waiting in Enbox.
- `approve_followup` (**ask first**): approve a pending follow-up email after showing exact preview text.
- `stop_followup`: cancel an upcoming scheduled follow-up on a thread.
- `get_enbox_settings`: inspect current `reply_mode` (`manual_approval` or `auto_reply`) and Auto-Reply guardrails.
- `set_auto_reply` (**ask first**): toggle account-wide `reply_mode` between `manual_approval` and Envoy's guarded `auto_reply` (requires preview + yes when turning on).
