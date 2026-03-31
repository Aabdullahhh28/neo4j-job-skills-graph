// Clear existing data

MATCH (n)

DETACH DELETE n;



// Create student

CREATE (:Student {name: "Malik Abdullah"});



// Create modules

CREATE (:Module {name: "Fundamentals of Algorithms"});

CREATE (:Module {name: "Software Development and Management"});

CREATE (:Module {name: "Networks and Operating Systems"});

CREATE (:Module {name: "Usability Engineering"});

CREATE (:Module {name: "Algorithms and their Applications"});



// Create skills

CREATE (:Skill {name: "Java"});

CREATE (:Skill {name: "Problem Solving"});

CREATE (:Skill {name: "Algorithms"});

CREATE (:Skill {name: "Teamwork"});

CREATE (:Skill {name: "SQL"});

CREATE (:Skill {name: "Web Development"});

CREATE (:Skill {name: "Backend Development"});



// Create jobs

CREATE (:Job {title: "Software Engineering Intern"});

CREATE (:Job {title: "Backend Developer Intern"});

CREATE (:Job {title: "Data Engineering Intern"});



// Create companies

CREATE (:Company {name: "Neo4j"});

CREATE (:Company {name: "Google"});

CREATE (:Company {name: "Amazon"});



// Connect student to modules

MATCH (s:Student {name: "Malik Abdullah"})

MATCH (m1:Module {name: "Fundamentals of Algorithms"})

MATCH (m2:Module {name: "Software Development and Management"})

MATCH (m3:Module {name: "Networks and Operating Systems"})

MATCH (m4:Module {name: "Usability Engineering"})

MATCH (m5:Module {name: "Algorithms and their Applications"})

CREATE (s)-\[:TOOK]->(m1)

CREATE (s)-\[:TOOK]->(m2)

CREATE (s)-\[:TOOK]->(m3)

CREATE (s)-\[:TOOK]->(m4)

CREATE (s)-\[:TOOK]->(m5);



// Connect modules to skills

MATCH (m:Module {name: "Fundamentals of Algorithms"})

MATCH (s1:Skill {name: "Algorithms"})

MATCH (s2:Skill {name: "Problem Solving"})

CREATE (m)-\[:TEACHES]->(s1)

CREATE (m)-\[:TEACHES]->(s2);



MATCH (m:Module {name: "Software Development and Management"})

MATCH (s1:Skill {name: "Java"})

MATCH (s2:Skill {name: "Teamwork"})

CREATE (m)-\[:TEACHES]->(s1)

CREATE (m)-\[:TEACHES]->(s2);



MATCH (m:Module {name: "Networks and Operating Systems"})

MATCH (s1:Skill {name: "Problem Solving"})

MATCH (s2:Skill {name: "Backend Development"})

CREATE (m)-\[:TEACHES]->(s1)

CREATE (m)-\[:TEACHES]->(s2);



MATCH (m:Module {name: "Usability Engineering"})

MATCH (s:Skill {name: "Web Development"})

CREATE (m)-\[:TEACHES]->(s);



MATCH (m:Module {name: "Algorithms and their Applications"})

MATCH (s1:Skill {name: "Algorithms"})

MATCH (s2:Skill {name: "Problem Solving"})

CREATE (m)-\[:TEACHES]->(s1)

CREATE (m)-\[:TEACHES]->(s2);



// Connect jobs to required skills

MATCH (j:Job {title: "Software Engineering Intern"})

MATCH (s1:Skill {name: "Java"})

MATCH (s2:Skill {name: "Problem Solving"})

CREATE (j)-\[:REQUIRES]->(s1)

CREATE (j)-\[:REQUIRES]->(s2);



MATCH (j:Job {title: "Backend Developer Intern"})

MATCH (s1:Skill {name: "Java"})

MATCH (s2:Skill {name: "Backend Development"})

MATCH (s3:Skill {name: "SQL"})

CREATE (j)-\[:REQUIRES]->(s1)

CREATE (j)-\[:REQUIRES]->(s2)

CREATE (j)-\[:REQUIRES]->(s3);



MATCH (j:Job {title: "Data Engineering Intern"})

MATCH (s1:Skill {name: "SQL"})

MATCH (s2:Skill {name: "Problem Solving"})

CREATE (j)-\[:REQUIRES]->(s1)

CREATE (j)-\[:REQUIRES]->(s2);



// Connect companies to jobs

MATCH (c:Company {name: "Neo4j"})

MATCH (j:Job {title: "Software Engineering Intern"})

CREATE (c)-\[:OFFERS]->(j);



MATCH (c:Company {name: "Google"})

MATCH (j:Job {title: "Backend Developer Intern"})

CREATE (c)-\[:OFFERS]->(j);



MATCH (c:Company {name: "Amazon"})

MATCH (j:Job {title: "Data Engineering Intern"})

CREATE (c)-\[:OFFERS]->(j);

