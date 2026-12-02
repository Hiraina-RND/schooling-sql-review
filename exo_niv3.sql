-- 10. Pour chaque évaluation qui a des notes : le code du cours, le type, le nombre de notes enregistrées, le nombre d'absents et la moyenne arrondie à deux décimales : 16 lignes ;
select c.code, e.type_evaluation, count(n.valeur) as nb_notes, count(*) - count(n.valeur) as nb_absents, round(avg(n.valeur), 2) as moyenne
from evaluation e
join cours c on c.id_cours = e.id_cours
join note n on n.id_evaluation = e.id_evaluation
group by c.code, e.type_evaluation
order by c.code;

-- 11. Le nombre d'étudiants de chaque groupe, y compris le groupe vide avec 0 : 4 lignes
select g.nom, g.niveau, count(e.id_etudiant) as nb_etudiants
from groupe g
left join etudiant e on e.id_groupe = g.id_groupe
group by g.nom, g.niveau
order by g.nom;

-- 12. Les évaluations dont la moyenne est inférieure à 11, de la plus faible à la plus forte : 6 lignes.
select e.id_evaluation, e.type_evaluation, e.date_evaluation, round(avg(n.valeur), 2) as moyenne
from evaluation e
join note n on n.id_evaluation = e.id_evaluation
group by e.id_evaluation, e.type_evaluation, e.date_evaluation
having avg(n.valeur) < 11
order by moyenne;