---
name: review-queue
description: Show what is waiting for review in Krevaya and help the user approve, edit, reject or reschedule drafts. Use when the user asks what's waiting, what's scheduled, to look over drafts, approve posts, move a post, or clear the queue.
---

# Review queue

1. `get_queue_summary`, then `list_posts` with status `draft`, and again with `scheduled`. Keep the scheduled posts for the next 7 days.
2. Show the user a short list grouped by day: platform, time, first line, and status (draft, approved, scheduled, failed). Point out problems you can see: two posts on the same platform within an hour, a Pinterest post with no board, a TikTok, YouTube or Tumblr post that the user has to approve in Krevaya, a post that mentions a date that has passed.
3. Editing a draft is safe: change text with `update_post` and show the new version. An approved or scheduled post goes out with whatever you change, so show the edit and get a yes first.
4. Ask before anything that goes live or removes work. Name the posts exactly ("Approve the 3 Instagram posts for Tue, Wed and Fri?"). Only after the user says yes, call `approve_post` or `schedule_post` for those posts, then read them back with `get_post` and confirm the status changed.
5. `reject_post`, `unschedule_post` and `delete_post` also need a yes. Prefer reject over delete so the draft can be recovered, and pass the `code` that fits the user's reason so Krevaya learns from it.
