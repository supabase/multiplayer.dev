# multiplayer.dev

The open source demo app for [Supabase Realtime](https://supabase.com/docs/guides/realtime). Open [multiplayer.dev](https://multiplayer.dev) in a few browser tabs. You see the cursors of other visitors, who is online, and a shared chat. Realtime delivers all of it.

## What this demo shows

- Presence: the avatar stack in the top corner shows who is online. When someone joins or leaves, Realtime tells everyone else, also when a connection drops without warning.
- Broadcast: cursor positions and emoji reactions are short-lived Broadcast messages. They go to everyone in the room, and the database does not store them.
- Broadcast Persistence: each chat message is a Broadcast message sent with `persist`. Realtime stores it in `realtime.messages` for 12 hours. The chat needs no table and no trigger. See [`hooks/use-realtime-chat.tsx`](hooks/use-realtime-chat.tsx).
- Broadcast Replay: the chat channel is private. When you join or reconnect, it asks Realtime to replay the latest stored messages. Replayed messages show dimmed. See the [Broadcast Replay docs](https://supabase.com/docs/guides/realtime/broadcast#broadcast-replay).
- Authorization: Row Level Security policies on `realtime.messages` control private channels. There is one policy each for receiving, sending, and storing broadcasts. See [`migrate.sql`](migrate.sql) and the [Realtime Authorization docs](https://supabase.com/docs/guides/realtime/authorization).

## Getting started

1. Create a Supabase project and run [`migrate.sql`](migrate.sql) in the SQL editor to set up the Realtime policies.
2. Copy `.env.example` to `.env.local` and fill in your project URL and API key (find them in your project's API settings).
3. Install dependencies and start the dev server:

   ```bash
   npm install
   npm run dev
   ```

## Learn more

- [Supabase Realtime, with Multiplayer Features](https://supabase.com/blog/supabase-realtime-with-multiplayer-features): the 2022 launch post for this demo, covering Presence and Broadcast
- [Realtime: Broadcast from Database](https://supabase.com/blog/realtime-broadcast-from-database): send database changes to clients with Broadcast
- [Realtime: Broadcast Replay](https://supabase.com/blog/realtime-broadcast-replay): let private channels retrieve earlier messages
- [Realtime Authorization docs](https://supabase.com/docs/guides/realtime/authorization): secure channels with RLS policies
- [Realtime documentation](https://supabase.com/docs/guides/realtime)
- [Supabase UI Library Realtime components](https://supabase.com/library?category=Realtime): drop-in components for building features like these: [Realtime Cursor](https://supabase.com/library/docs/nextjs/realtime-cursor), [Realtime Avatar Stack](https://supabase.com/library/docs/nextjs/realtime-avatar-stack), and [Realtime Chat](https://supabase.com/library/docs/nextjs/realtime-chat)
