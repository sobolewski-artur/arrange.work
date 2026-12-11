-- Applications don't keep the applicant's email at all (003 emptied the column; nothing reads
-- or writes it).

alter table applications drop column email;
