DROP POLICY IF EXISTS "Public reads hidden" ON public.hidden_items;
CREATE POLICY "Public reads supported hidden markers"
  ON public.hidden_items
  FOR SELECT
  TO anon, authenticated
  USING (kind IN ('review', 'gallery', 'room') AND length(item_key) > 0);