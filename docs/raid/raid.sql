-- Bonkers City v0.83: the weekly World Raid (THE WORLD EATER). Run once in the Supabase SQL editor.
-- One shared health bar for every player. Health only goes down; it refills 7 days after week_start.
create table if not exists public.raid_boss (
  id text primary key,
  hp bigint not null,
  max_hp bigint not null,
  week_start timestamptz not null default now(),
  kills int not null default 0,
  killed_at timestamptz
);
create table if not exists public.raid_damage (
  week_start timestamptz not null,
  player_id text not null,
  name text not null default '',
  dmg bigint not null default 0,
  updated_at timestamptz not null default now(),
  primary key (week_start, player_id)
);
alter table public.raid_boss enable row level security;
alter table public.raid_damage enable row level security;
drop policy if exists "raid_boss read" on public.raid_boss;
create policy "raid_boss read" on public.raid_boss for select using (true);
drop policy if exists "raid_damage read" on public.raid_damage;
create policy "raid_damage read" on public.raid_damage for select using (true);
insert into public.raid_boss (id, hp, max_hp) values ('world', 85000000, 85000000) on conflict (id) do nothing;

-- The only way to change the boss: add damage (capped per call), get the current state back.
create or replace function public.raid_hit(p_id text, p_name text, p_dmg bigint)
returns table (cur_hp bigint, cur_max bigint, wk timestamptz, total_kills int, my_dmg bigint)
language plpgsql security definer set search_path = public as $$
declare
  r public.raid_boss%rowtype;
  d bigint;
  mine bigint;
begin
  select * into r from public.raid_boss b where b.id = 'world' for update;
  if not found then
    return;
  end if;
  if r.week_start + interval '7 days' <= now() then
    update public.raid_boss b set hp = b.max_hp, week_start = now(), killed_at = null where b.id = 'world' returning * into r;
  end if;
  d := greatest(0, least(coalesce(p_dmg, 0), 20000));
  if d > 0 and r.hp > 0 and length(coalesce(p_id, '')) between 1 and 80 then
    d := least(d, r.hp);
    update public.raid_boss b set hp = b.hp - d,
      kills = b.kills + (case when b.hp - d <= 0 then 1 else 0 end),
      killed_at = (case when b.hp - d <= 0 then now() else b.killed_at end)
      where b.id = 'world' returning * into r;
    insert into public.raid_damage as rd (week_start, player_id, name, dmg)
      values (r.week_start, p_id, left(coalesce(p_name, ''), 24), d)
      on conflict (week_start, player_id) do update set dmg = rd.dmg + excluded.dmg, name = excluded.name, updated_at = now();
  end if;
  select rd.dmg into mine from public.raid_damage rd where rd.week_start = r.week_start and rd.player_id = p_id;
  return query select r.hp, r.max_hp, r.week_start, r.kills, coalesce(mine, 0);
end $$;
revoke all on function public.raid_hit(text, text, bigint) from public;
grant execute on function public.raid_hit(text, text, bigint) to anon, authenticated;

-- The game reads the boss and the top five directly.
grant select on public.raid_boss, public.raid_damage to anon, authenticated;
