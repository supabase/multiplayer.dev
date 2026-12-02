CREATE POLICY "Allow anon to listen for broadcast"
ON "realtime"."messages"
FOR SELECT
TO anon
USING (realtime.messages.extension = 'broadcast');

CREATE POLICY "Allow pushing broadcasts for anon users only"
ON "realtime"."messages"
FOR INSERT
TO anon
WITH CHECK (realtime.messages.extension = 'broadcast');

CREATE POLICY "Allow persisting broadcasts for anon users only"
ON "realtime"."messages"
FOR INSERT
TO anon
WITH CHECK (realtime.messages.extension = 'persistence');
