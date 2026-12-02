-- 3. Les notes de l'examen de WEB1 : matricule, nom, prénom et note, de la meilleure à la moins bonne, l'absent en dernier : 14 lignes.
select e.matricule, e.nom, e.prenom, c.code as ue, n.valeur as note
from etudiant e
left join note n on n.id_etudiant = e.id_etudiant
join evaluation ev on ev.id_evaluation = n.id_evaluation
join cours c on c.id_cours = ev.id_cours
where c.code = 'WEB1'
order by n.valeur desc nulls last;

-- 4. Tous les cours avec le nom et le prénom de leur enseignant, y compris le cours qui n'en a pas encore : 10 lignes.
select c.code, c.intitule, c.niveau, c.coefficient, en.nom, en.prenom
from cours c
left join enseignant en on en.id_enseignant = c.id_enseignant;

-- 5. La même liste que l'exercice 4, mais en écrivant FROM enseignant : vous devez retrouver exactement les 10 mêmes lignes.
select c.code, c.intitule, c.niveau, c.coefficient, en.nom, en.prenom
from enseignant en
right join cours c on c.id_enseignant = en.id_enseignant;

-- 6. Les enseignants qui n'ont encore aucun cours : 1 ligne.
select en.nom, en.prenom, en.email
from enseignant en
left join cours c on c.id_enseignant = en.id_enseignant
where c.id_cours is null;

-- 7. La composition de chaque groupe (nom du groupe, matricule, nom et prénom), y compris le groupe qui n'a encore aucun étudiant, en écrivant FROM etudiant : 25 lignes.
select  g.nom as groupe, e.matricule, e.nom, e.prenom
from etudiant e
right join groupe g on g.id_groupe = e.id_groupe
order by g.nom;

-- 8. Les étudiants qui n'ont encore aucune note : 3 lignes.
select e.matricule, e.nom, e.prenom
from etudiant e
left join note n on n.id_etudiant = e.id_etudiant
where n.id_etudiant is null;

-- 9. Les évaluations qui n'ont encore aucune note, avec le code du cours, le type et la date : 2 lignes.
select e.id_evaluation, e.type_evaluation, e.date_evaluation, c.code
from evaluation e
left join note n on n.id_evaluation = e.id_evaluation
join cours c on c.id_cours = e.id_cours
where n.id_evaluation is null;