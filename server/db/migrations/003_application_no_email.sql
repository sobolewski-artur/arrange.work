-- Applications no longer keep the applicant's email: the job's owner sees only their name and
-- message. Emails already stored are cleared. The column is left in place, nullable, so the app
-- version before this one keeps working until the new one is deployed; nothing reads or writes
-- it now, and a later migration can drop it (with jobs.locations / jobs.location_keys, see 002).

alter table applications alter column email drop not null;
update applications set email = null;
