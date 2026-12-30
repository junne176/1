// junne176/1 저장소의 CSV를 읽음. 위에서부터 실행

LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/junne176/1/main/data/Thinker.csv' AS row
MERGE (n:Thinker {gid: row.id})
SET n.class = row.`class`, n.name = row.`name`, n.field = row.`분야`, n.desc = row.`설명`;

LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/junne176/1/main/data/Work.csv' AS row
MERGE (n:Work {gid: row.id})
SET n.class = row.`class`, n.name = row.`name`, n.year = row.`발표연도`, n.desc = row.`설명`;

LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/junne176/1/main/data/Claim.csv' AS row
MERGE (n:Claim {gid: row.id})
SET n.class = row.`class`, n.name = row.`name`, n.role = row.`논증역할`, n.stance = row.`능력주의_입장`, n.verified = row.`원문대조`, n.desc = row.`설명`;

LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/junne176/1/main/data/Concept.csv' AS row
MERGE (n:Concept {gid: row.id})
SET n.class = row.`class`, n.name = row.`name`, n.desc = row.`설명`;

LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/junne176/1/main/data/Case.csv' AS row
MERGE (n:Case {gid: row.id})
SET n.class = row.`class`, n.name = row.`name`, n.domain = row.`영역`, n.desc = row.`설명`;

LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/junne176/1/main/data/edge_all.csv' AS row
WITH row WHERE row.Relationship = 'WROTE'
MATCH (a {gid: row.SourceID}), (b {gid: row.TargetID})
MERGE (a)-[r:WROTE]->(b)
SET r.basis = row.basis, r.note = row.note;

LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/junne176/1/main/data/edge_all.csv' AS row
WITH row WHERE row.Relationship = 'STATES'
MATCH (a {gid: row.SourceID}), (b {gid: row.TargetID})
MERGE (a)-[r:STATES]->(b)
SET r.basis = row.basis, r.note = row.note;

LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/junne176/1/main/data/edge_all.csv' AS row
WITH row WHERE row.Relationship = 'SUPPORTS'
MATCH (a {gid: row.SourceID}), (b {gid: row.TargetID})
MERGE (a)-[r:SUPPORTS]->(b)
SET r.basis = row.basis, r.note = row.note;

LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/junne176/1/main/data/edge_all.csv' AS row
WITH row WHERE row.Relationship = 'ATTACKS'
MATCH (a {gid: row.SourceID}), (b {gid: row.TargetID})
MERGE (a)-[r:ATTACKS]->(b)
SET r.basis = row.basis, r.note = row.note;

LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/junne176/1/main/data/edge_all.csv' AS row
WITH row WHERE row.Relationship = 'USES'
MATCH (a {gid: row.SourceID}), (b {gid: row.TargetID})
MERGE (a)-[r:USES]->(b)
SET r.basis = row.basis, r.note = row.note;

LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/junne176/1/main/data/edge_all.csv' AS row
WITH row WHERE row.Relationship = 'TESTS'
MATCH (a {gid: row.SourceID}), (b {gid: row.TargetID})
MERGE (a)-[r:TESTS]->(b)
SET r.basis = row.basis, r.note = row.note;
