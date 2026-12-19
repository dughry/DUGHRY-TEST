drop policy if exists "education_owner_manage_schools" on education.schools;
create policy "education_owner_manage_schools" on education.schools
for all to authenticated
using (created_by = (select auth.uid()) and coalesce(((select auth.jwt())->>'is_anonymous')::boolean, false) = false)
with check (created_by = (select auth.uid()) and coalesce(((select auth.jwt())->>'is_anonymous')::boolean, false) = false);

drop policy if exists "education_authenticated_read_categories" on education.case_categories;
create policy "education_authenticated_read_categories" on education.case_categories
for select to authenticated
using ((select auth.uid()) is not null and coalesce(((select auth.jwt())->>'is_anonymous')::boolean, false) = false);

drop policy if exists "education_owner_manage_cases" on education.student_cases;
create policy "education_owner_manage_cases" on education.student_cases
for all to authenticated
using (
  created_by = (select auth.uid())
  and coalesce(((select auth.jwt())->>'is_anonymous')::boolean, false) = false
  and exists (select 1 from education.schools s where s.id = school_id and s.created_by = (select auth.uid()))
)
with check (
  created_by = (select auth.uid())
  and coalesce(((select auth.jwt())->>'is_anonymous')::boolean, false) = false
  and exists (select 1 from education.schools s where s.id = school_id and s.created_by = (select auth.uid()))
);
