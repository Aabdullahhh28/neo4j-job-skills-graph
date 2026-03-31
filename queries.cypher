// 1. Show what skills Malik gains from his modules
MATCH (s:Student {name: "Malik Abdullah"})-[:TOOK]->(m:Module)-[:TEACHES]->(sk:Skill)
RETURN s.name AS Student, m.name AS Module, sk.name AS Skill
ORDER BY Module, Skill;
// 2. Show which jobs match Malik's current skills
MATCH (s:Student {name: "Malik Abdullah"})-[:TOOK]->(:Module)-[:TEACHES]->(sk:Skill)
MATCH (j:Job)-[:REQUIRES]->(sk)
RETURN j.title AS Job, collect(DISTINCT sk.name) AS MatchingSkills
ORDER BY Job;
// 3. Show missing skills for each job
MATCH (j:Job)-[:REQUIRES]->(req:Skill)
WHERE NOT EXISTS {
  MATCH (:Student {name: "Malik Abdullah"})-[:TOOK]->(:Module)-[:TEACHES]->(req)
}
RETURN j.title AS Job, collect(req.name) AS MissingSkills
ORDER BY Job;
// 4. Show which company offers which job
MATCH (c:Company)-[:OFFERS]->(j:Job)
RETURN c.name AS Company, j.title AS Job
ORDER BY Company;
// 5. Show the full path from student to company through modules, skills, and jobs
MATCH (s:Student {name: "Malik Abdullah"})-[:TOOK]->(m:Module)-[:TEACHES]->(sk:Skill)<-[:REQUIRES]-(j:Job)<-[:OFFERS]-(c:Company)
RETURN s, m, sk, j, c;