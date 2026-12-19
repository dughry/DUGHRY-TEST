create schema if not exists education;
grant usage on schema education to authenticated;
grant all on all tables in schema education to authenticated;
grant all on all sequences in schema education to authenticated;
alter default privileges for role postgres in schema education grant all on tables to authenticated;
alter default privileges for role postgres in schema education grant all on sequences to authenticated;
alter role authenticator set pgrst.db_schemas = 'public, graphql_public, education';
notify pgrst, 'reload config';

create table if not exists education.schools (
  id uuid primary key default gen_random_uuid(),
  name text not null check (char_length(trim(name)) between 2 and 160),
  governorate text,
  address text,
  phone text,
  is_active boolean not null default true,
  created_by uuid not null references auth.users(id) on delete restrict default auth.uid(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (created_by, name)
);
create index if not exists schools_created_by_idx on education.schools(created_by);

create table if not exists education.case_categories (
  id text primary key,
  name_ar text not null,
  description_ar text,
  sort_order integer not null default 0,
  is_active boolean not null default true
);
insert into education.case_categories (id, name_ar, description_ar, sort_order)
values
 ('orphan_support', 'رعاية الأيتام', 'متابعة حالات الرعاية والدعم الاجتماعي', 1),
 ('integration', 'الدمج', 'متابعة حالات الدمج والخدمات المرتبطة بها', 2),
 ('exempt_categories', 'الفئات المعفاة', 'متابعة الفئات المعفاة والخدمات المقررة لها', 3)
on conflict (id) do update set name_ar=excluded.name_ar, description_ar=excluded.description_ar, sort_order=excluded.sort_order;

create table if not exists education.student_cases (
  id uuid primary key default gen_random_uuid(),
  school_id uuid not null references education.schools(id) on delete cascade,
  category_id text not null references education.case_categories(id),
  student_name text not null check (char_length(trim(student_name)) between 2 and 160),
  grade text,
  class_name text,
  guardian_name text,
  guardian_phone text,
  status text not null default 'active' check (status in ('active','completed','archived')),
  notes text,
  created_by uuid not null references auth.users(id) on delete restrict default auth.uid(),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists student_cases_school_idx on education.student_cases(school_id);
create index if not exists student_cases_category_idx on education.student_cases(category_id);
create index if not exists student_cases_created_by_idx on education.student_cases(created_by);

alter table education.schools enable row level security;
alter table education.case_categories enable row level security;
alter table education.student_cases enable row level security;

drop policy if exists "education_owner_manage_schools" on education.schools;
create policy "education_owner_manage_schools" on education.schools
for all to authenticated
using (created_by = (select auth.uid()))
with check (created_by = (select auth.uid()));

drop policy if exists "education_authenticated_read_categories" on education.case_categories;
create policy "education_authenticated_read_categories" on education.case_categories
for select to authenticated using (true);

drop policy if exists "education_owner_manage_cases" on education.student_cases;
create policy "education_owner_manage_cases" on education.student_cases
for all to authenticated
using (
  created_by = (select auth.uid())
  and exists (
    select 1 from education.schools s
    where s.id = school_id and s.created_by = (select auth.uid())
  )
)
with check (
  created_by = (select auth.uid())
  and exists (
    select 1 from education.schools s
    where s.id = school_id and s.created_by = (select auth.uid())
  )
);

grant select, insert, update, delete on education.schools to authenticated;
grant select on education.case_categories to authenticated;
grant select, insert, update, delete on education.student_cases to authenticated;
