-- 16. La moyenne de la promotion en PROG1, c'est-à-dire la moyenne des moyennes de l'exercice 15, avec le nombre d'étudiants qui valident le cours et le nombre total d'étudiants : 1 ligne ; 8 étudiants sur 14 valident.
select
    code as ue,
    round(avg(moyenne), 2) as moyenne_promo,
    count(case when moyenne >= 10 then 1 end) as nb_etudiants_valident,
    count(*) as nb_total_etudiants
from (
    select e.matricule,
       e.nom,
       e.prenom,
       c.code,
       round(0.4 * avg(case when ev.type_evaluation = 'CC' then n.valeur end) + 0.6 * avg(case when ev.type_evaluation = 'EXAMEN' then n.valeur end), 2) as moyenne
    from etudiant e
    join note n on n.id_etudiant = e.id_etudiant
    join evaluation ev on ev.id_evaluation = n.id_evaluation
    join cours c on c.id_cours = ev.id_cours
    where c.code = 'PROG1'
    group by e.matricule, e.nom, e.prenom, c.code
    order by moyenne desc
)
group by code;


-- 17. La répartition des étudiants par mention de leur moyenne en PROG1, avec le nombre d'étudiants pour chaque mention obtenue : 4 lignes ; 6 étudiants sont ajournés.
select
    case
        when moyenne is null then 'Absent'
        when moyenne >= 16 then 'Très bien'
        when moyenne >= 14 then 'Bien'
        when moyenne >= 12 then 'Assez bien'
        when moyenne >= 10 then 'Passable'
        else 'Ajourné'
    end as mention,
    count(*) as nb_etudiants
from (
    select e.matricule,
           e.nom,
           e.prenom,
           c.code,
           round(0.4 * avg(case when ev.type_evaluation = 'CC' then n.valeur end) + 0.6 * avg(case when ev.type_evaluation = 'EXAMEN' then n.valeur end), 2) as moyenne
    from etudiant e
    join note n on n.id_etudiant = e.id_etudiant
    join evaluation ev on ev.id_evaluation = n.id_evaluation
    join cours c on c.id_cours = ev.id_cours
    where c.code = 'PROG1'
    group by e.matricule, e.nom, e.prenom, c.code
    order by moyenne desc
)
group by mention;

-- 18. Pour chaque cours dont l'examen a déjà eu lieu : la moyenne de la promotion, le nombre d'étudiants qui valident le cours et le nombre d'étudiants : 7 lignes ; BDD2 a la meilleure moyenne, 13,47.
select
    code as ue,
    round(avg(moyenne), 2) as moyenne_promo,
    count(case when moyenne >= 10 then 1 end) as nb_etudiants_valident,
    count(*) as nb_total_etudiants
from (
    select e.matricule, 
           e.nom,
           e.prenom,
           c.code,
           round(0.4 * avg(case when ev.type_evaluation = 'CC' then n.valeur end) + 0.6 * avg(case when ev.type_evaluation = 'EXAMEN' then n.valeur end), 2) as moyenne
    from etudiant e
    join note n on n.id_etudiant = e.id_etudiant
    join evaluation ev on ev.id_evaluation = n.id_evaluation
    join cours c on c.id_cours = ev.id_cours
    where exists (
        select 1
        from evaluation examen
        where examen.id_cours = c.id_cours
          and examen.type_evaluation = 'EXAMEN'
          and examen.date_evaluation <= DATE '2026-11-30'
    )
    group by e.matricule, e.nom, e.prenom, c.code
)
group by code
order by moyenne_promo desc;
