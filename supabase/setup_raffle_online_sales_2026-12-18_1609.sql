-- ============================================================================
-- Jacks of All Trades — Online raffle sales On/Off switch
-- File: supabase/setup_raffle_online_sales_2026-12-18_1609.sql
-- Generated: 2026-12-18 16:09 UTC
--
-- Adds marketing_settings.raffle_online_sales (default OFF). Controlled from
-- Command Center -> Marketing -> "Online raffle ticket sales". raffle.html
-- shows the Zeffy buy buttons only when this is true.
-- Run once in Supabase -> SQL Editor. Safe to run again.
-- ============================================================================
alter table public.marketing_settings
  add column if not exists raffle_online_sales boolean not null default false;

update public.marketing_settings set raffle_online_sales = false where id = 1;
