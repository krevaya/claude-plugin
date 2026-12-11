# Krevaya MCP tools by job

Tool names as published at krevaya.com/mcp. Full access lists 78 tools; read-only access lists 32. (Plus) needs Krevaya Plus or higher.

## Safe to call without asking (read or draft)
- **Account:** whoami, list_brands, list_accounts, list_lineups, get_usage
- **Read and search:** list_posts, search_posts, get_post, get_queue_summary
- **Brand:** get_brand_memory, import_history
- **Ideas and timing:** list_trends, get_best_times, get_analytics, get_audit
- **Create drafts:** create_post (without `schedule_at`), update_post (on a draft), favorite_post, unfavorite_post, draft_week (Plus), repurpose (Plus), write_video_script (Plus)
- **Design:** create_design, design_post (on a draft), compose_design (Plus), get_layers, edit_layers, preview_design, list_design_templates
- **Drawings:** create_drawing, update_drawing, get_drawing, list_drawings, export_drawing, save_drawing_to_library, attach_drawing_to_post (on a draft)
- **Video:** list_video_templates, use_video_template, export_video, video_status, job_status, search_audio_library, propose_video_edit (Plus), undo_video_edit (Plus), save_video_edit (Plus)
- **Media:** list_assets, upload_asset, list_importable_media, import_media
- **Inbox:** list_engagement_inbox, list_reply_suggestions, draft_replies (Plus), dismiss_reply_suggestion, dismiss_engagement_action
- **DMs (read):** list_dm_automations, list_dm_contacts, get_dm_conversation, get_dm_reports
- **Pinterest:** list_pinterest_boards, set_pinterest_settings (on a draft)
- **Routines (read):** list_routines (Plus)

The tools marked "on a draft" change what goes out when the post is already approved or scheduled. Ask first then.

## Needs the user's yes first (goes live, reaches people, deletes, or changes automation)
approve_post, reject_post, schedule_post, unschedule_post, delete_post, post_reply, approve_engagement_action, control_dm_conversation, save_dm_automation, update_dm_contact, create_routine (Plus), run_routine (Plus), apply_video_edit (Plus), update_brand_memory, create_pinterest_board, delete_asset, delete_drawing

`create_post` with `schedule_at` needs a yes too: it schedules the post to publish.

In Claude Code and Cowork the plugin's hooks also ask before every one of these.
