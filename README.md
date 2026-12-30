# 능력주의는 공정한가: 논증 지식그래프

능력에 따른 분배를 둘러싼 주장, 전제, 반론을 Neo4j 그래프로 정리한 파일럿(노드 49개, 관계 78개).

## 구성
- `data/`: 클래스별 노드 CSV 5개와 `edge_all.csv`
- `load_from_github.cypher`: GitHub의 CSV를 읽어 적재(공개 저장소 기준)
- `meritocracy_load.cypher`: CSV 없이 바로 적재
- `meritocracy_ontology.xlsx`: 편집용 원본

## 읽는 법
- `basis=direct`: 저자의 직접 주장으로 판단한 관계
- `basis=interpreted`: 작성자가 연결하거나 재구성한 관계

## 한계
AI의 도움을 받은 초안이며, 원저작 쪽수 대조와 Neo4j 실행 검증은 하지 않았음.

## 참고
T. Mulligan, "Meritocracy", Stanford Encyclopedia of Philosophy (2023): https://plato.stanford.edu/entries/meritocracy/
