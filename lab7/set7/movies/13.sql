select distinct p.name
from people p
join stars s on p.id = s.person_id
join movies m on s.movie_id = m.id
where m.id in (
    select s2.movie_id
    from stars s2
    join people pb on s2.person_id = pb.id
    where pb.name = 'Kevin Bacon' and pb.birth = 1958
)
and not (p.name = 'Kevin Bacon' and p.birth = 1958);
