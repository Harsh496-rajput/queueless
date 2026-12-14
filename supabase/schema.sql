create table public.queues(id uuid primary key default gen_random_uuid(), name text not null check(char_length(name) between 1 and 80), owner uuid not null references auth.users(id), next_number integer not null default 1);
create table public.tickets(id uuid primary key default gen_random_uuid(), queue_id uuid not null references public.queues(id), customer uuid not null references auth.users(id), number integer not null, status text not null default 'waiting' check(status in ('waiting','completed')), unique(queue_id,number));
create unique index one_waiting_ticket on public.tickets(queue_id,customer) where status='waiting';
alter table public.queues enable row level security;
alter table public.tickets enable row level security;
create policy queue_read on public.queues for select to authenticated using(true);
create policy queue_create on public.queues for insert to authenticated with check(owner=auth.uid() and next_number=1);
create policy ticket_read on public.tickets for select to authenticated using(customer=auth.uid() or exists(select 1 from public.queues q where q.id=queue_id and q.owner=auth.uid()));
revoke all on public.queues,public.tickets from anon,authenticated;
grant select on public.queues,public.tickets to authenticated;
grant insert(name,owner) on public.queues to authenticated;
create function public.take_ticket(qid uuid) returns integer language plpgsql security definer set search_path='' as $$
declare n integer;
begin
 if auth.uid() is null then raise exception 'Sign in required'; end if;
 update public.queues set next_number=next_number+1 where id=qid returning next_number-1 into n;
 if n is null then raise exception 'Queue not found'; end if;
 insert into public.tickets(queue_id,customer,number) values(qid,auth.uid(),n);
 return n;
end; $$;
create function public.finish_ticket(tid uuid) returns void language plpgsql security definer set search_path='' as $$
begin
 update public.tickets t set status='completed' where t.id=tid and t.status='waiting' and exists(select 1 from public.queues q where q.id=t.queue_id and q.owner=auth.uid());
 if not found then raise exception 'Ticket unavailable or permission denied'; end if;
end; $$;
revoke all on function public.take_ticket(uuid),public.finish_ticket(uuid) from public,anon;
grant execute on function public.take_ticket(uuid),public.finish_ticket(uuid) to authenticated;
