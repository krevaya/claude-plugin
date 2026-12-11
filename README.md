# Krevaya for Claude

Plan, write, design and schedule social media posts from Claude, with Krevaya as the place they land. Claude drafts posts in your brand's voice, built to reach people who don't follow you yet, and puts them in your Krevaya review queue for you to approve.

Works in Claude (claude.ai), Cowork and Claude Code. Krevaya is a product of Gopherlume LLC.

## What you can ask

- "Draft next week from what's trending, in my voice."
- "Write 5 posts that would reach people who've never heard of us."
- "Turn this article into a LinkedIn post, a Threads post and an Instagram carousel."
- "What's waiting for my review?"
- "Who should I reply to this morning?"
- "How did last week go, and what should I post next?"

## What's inside

- **Krevaya connector** (`https://api.krevaya.com/mcp`): up to 78 tools for drafting, designing, scheduling, analytics, replies and DMs across 30+ channels. Which ones you see depends on your plan and the permissions you grant.
- **Skills:** `krevaya` (setup and rules), `viral-posts`, `plan-week`, `repurpose`, `review-queue`, `reply-inbox`, `weekly-report`.
- **Safety hooks:** two short shell scripts that make Claude ask you before it approves, schedules, replies in public, deletes, or changes an automation or your brand memory. They run on your machine in Claude Code and in Cowork, and send nothing anywhere. Chats on claude.ai may not run hooks; there, the skills tell Claude to ask first, and Claude's own tool permissions apply.

## Install

- **Claude and Cowork:** open Customize > Plugins, search for Krevaya, and add it.
- **Claude Code:** run `/plugin directory` and pick Krevaya, or install it from your shell:

```
claude plugin install krevaya --marketplace krevaya/claude-plugin
```

## Set up

1. Install the plugin.
2. Connect Krevaya. On claude.ai or in Cowork, open the plugin's Connectors tab and sign in with your Krevaya account. In Claude Code, run `/mcp`, pick `plugin:krevaya:krevaya` and sign in.
3. Ask Claude to check your Krevaya connection.

You need a Krevaya account on a paid plan. Some tools (week drafting, repurposing, AI design, reply drafting, video scripts, video edits and Routines) need Krevaya Plus or higher.

## What goes live, and when

Posts are saved as drafts. One goes out only after it is approved or scheduled, which Claude does only when you say yes. TikTok, Tumblr and YouTube posts are always finished by you in Krevaya. If you have turned on automatic publishing for a brand in Krevaya, Krevaya can publish that brand's drafts on its own, so switch that brand to review first if you want to see each post.

## Data

The plugin sends your requests, drafts and any media you attach to your Krevaya account through `api.krevaya.com`, and reads your brand memory, posts, analytics and inbox from it. It contacts no other service, and the plugin itself stores nothing. See the [privacy policy](https://krevaya.com/privacy/) and [terms](https://krevaya.com/terms/).

You can disconnect at any time in Krevaya under Settings > API keys & MCP.

## Support

[help.krevaya.com](https://help.krevaya.com) or support@krevaya.com

## License

MIT, copyright 2026 Gopherlume LLC. The license covers the files in this plugin, not the Krevaya service, name or logo.
