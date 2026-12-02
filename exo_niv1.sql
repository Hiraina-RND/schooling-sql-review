-- 1. Les cours de niveau L2, du plus fort coefficient au plus faible, puis par code : 5 lignes.
select c.code, c.intitule, c.niveau, c.coefficient
from cours c
where c.niveau = 'L2'
order by c.coefficient desc, c.code;

-- 2. Les étudiants qui n'ont pas encore de groupe : 1 ligne.
select * from etudiant e
where e.id_groupe is null;