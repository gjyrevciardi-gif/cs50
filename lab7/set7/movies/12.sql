select m.title
from movies m
join stars s1 on m.id = s1.movie_id
join people p1 on s1.person_id = p1.id
join stars s2 on m.id = s2.movie_id
join people p2 on s2.person_id = p2.id
where p1.name = 'Bradley Cooper'
  and p2.name = 'Jennifer Lawrence';
