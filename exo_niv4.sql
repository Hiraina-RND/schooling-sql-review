-- 13. Les notes de l'examen de MATH2 avec leur mention, Absent compris, de la meilleure à la moins bonne : 9 lignes, dont une Très bien et un absent.
select e.matricule,
       e.nom,
       e.prenom,
       c.code as ue,
       n.valeur as note,
       case
           when n.valeur is null then 'Absent'
           when n.valeur >= 16 then 'Très bien'
           when n.valeur >= 14 then 'Bien'
           when n.valeur >= 12 then 'Assez bien'
           when n.valeur >= 10 then 'Passable'
           else 'Ajourné'
       end as mention
from note n
join etudiant e on e.id_etudiant = n.id_etudiant
join evaluation ev on ev.id_evaluation = n.id_evaluation
join cours c on c.id_cours = ev.id_cours
where c.code = 'MATH2'
  and ev.type_evaluation = 'EXAMEN'
order by n.valeur desc nulls last;

-- 14. Pour chaque évaluation qui a des notes, en une seule requête : le nombre de notes d'au moins 10, le nombre de notes inférieures à 10 et le nombre d'absents : 16 lignes ; l'examen de PROG1 compte 6 notes d'au moins 10, 8 notes inférieures à 10 et aucun absent.
select e.id_evaluation,
       e.type_evaluation,
       c.code,
       count(case when n.valeur >= 10 then 1 end) as etudiant_avoir_moyenne,
       count(case when n.valeur < 10 then 1 end) as etudiant_ne_pas_avoir_moyenne,
       count(*) - count(n.valeur) as nb_absents
from evaluation e
join cours c on c.id_cours = e.id_cours
join note n on n.id_evaluation = e.id_evaluation
group by e.id_evaluation, e.type_evaluation, c.code
order by e.id_evaluation;

-- 15. La moyenne de chaque étudiant en PROG1, selon la règle 0,4 × CC + 0,6 × examen, de la meilleure à la moins bonne : 14 lignes ; la meilleure vaut 14,75.
select e.matricule,
       e.nom,
       e.prenom,
       round(0.4 * avg(case when ev.type_evaluation = 'CC' then n.valeur end) + 0.6 * avg(case when ev.type_evaluation = 'EXAMEN' then n.valeur end), 2) as moyenne
from etudiant e
join note n on n.id_etudiant = e.id_etudiant
join evaluation ev on ev.id_evaluation = n.id_evaluation
join cours c on c.id_cours = ev.id_cours
where c.code = 'PROG1'
group by e.matricule, e.nom, e.prenom
order by moyenne desc;