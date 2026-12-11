---
name: plan-week
description: Plan and draft a week (or month) of social posts across the brand's connected accounts, with a suggested time for each, and leave them in the Krevaya review queue. Use when the user asks for a content calendar, next week's posts, a posting plan, or to fill gaps in their schedule.
---

# Plan the week

1. Run the setup in the `krevaya` skill (`whoami`, `list_brands`, `list_accounts`, `get_brand_memory`).
2. See what is already planned: `get_queue_summary`, and `list_posts` for drafts and for scheduled posts. Don't double-book a slot or repeat a topic that's already queued.
3. Ask at most one question if needed: how many posts a week, or which accounts. Otherwise default to one post a day per main account, 5 days a week.
4. Gather ideas the way `viral-posts` does: brand memory, the account's best past posts, `list_trends`, and anything dated this week (holidays, launches, events the user mentioned).
5. Lay out the week before writing: day, platform, angle, format. Mix angles (story, tip, take, behind the scenes, joke). At most 1 in 4 posts mentions the product. Pick a suggested time for each from `get_best_times`.
6. Draft:
   - On Plus, `draft_week` can do this in one call for the **active brand**. It is async: poll `job_status`, then review what it made against the slop check (`../viral-posts/references/slop-check.md`) and fix weak posts with `update_post`.
   - Otherwise, and for any other brand, call `create_post` for each slot with its `brand_id` and **no** `schedule_at`, so it lands as a draft. Add designs with `design_post` where the format needs an image.
7. Report a short table: day, suggested time, platform, first line, format. Say the drafts are in the review queue and none of them is scheduled. Offer to schedule the ones they like at the suggested times; after a yes, call `schedule_post` for exactly those.
