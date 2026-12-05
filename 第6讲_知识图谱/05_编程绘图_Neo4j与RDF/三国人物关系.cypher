// 三国人物关系图谱 —— 在 Neo4j Browser 里整段粘贴执行
// 1. 先清空（演示用，真实项目不要这么干）
MATCH (n:人物) DETACH DELETE n;

// 2. 建节点（带势力属性）
MERGE (p:人物 {name: "刘备", 势力: "蜀"});
MERGE (p:人物 {name: "关羽", 势力: "蜀"});
MERGE (p:人物 {name: "张飞", 势力: "蜀"});
MERGE (p:人物 {name: "诸葛亮", 势力: "蜀"});
MERGE (p:人物 {name: "赵云", 势力: "蜀"});
MERGE (p:人物 {name: "孙权", 势力: "吴"});
MERGE (p:人物 {name: "周瑜", 势力: "吴"});
MERGE (p:人物 {name: "曹操", 势力: "魏"});

// 3. 建关系（关系类型就是语义标签）
MATCH (a:人物 {name: "刘备"}), (b:人物 {name: "关羽"}) MERGE (a)-[:结义兄弟]->(b);
MATCH (a:人物 {name: "刘备"}), (b:人物 {name: "张飞"}) MERGE (a)-[:结义兄弟]->(b);
MATCH (a:人物 {name: "关羽"}), (b:人物 {name: "张飞"}) MERGE (a)-[:结义兄弟]->(b);
MATCH (a:人物 {name: "刘备"}), (b:人物 {name: "诸葛亮"}) MERGE (a)-[:君臣]->(b);
MATCH (a:人物 {name: "刘备"}), (b:人物 {name: "关羽"}) MERGE (a)-[:君臣]->(b);
MATCH (a:人物 {name: "刘备"}), (b:人物 {name: "张飞"}) MERGE (a)-[:君臣]->(b);
MATCH (a:人物 {name: "刘备"}), (b:人物 {name: "赵云"}) MERGE (a)-[:君臣]->(b);
MATCH (a:人物 {name: "孙权"}), (b:人物 {name: "周瑜"}) MERGE (a)-[:君臣]->(b);
MATCH (a:人物 {name: "刘备"}), (b:人物 {name: "孙权"}) MERGE (a)-[:盟友]->(b);
MATCH (a:人物 {name: "诸葛亮"}), (b:人物 {name: "孙权"}) MERGE (a)-[:盟友]->(b);
MATCH (a:人物 {name: "曹操"}), (b:人物 {name: "刘备"}) MERGE (a)-[:敌对]->(b);
MATCH (a:人物 {name: "曹操"}), (b:人物 {name: "孙权"}) MERGE (a)-[:敌对]->(b);
MATCH (a:人物 {name: "曹操"}), (b:人物 {name: "周瑜"}) MERGE (a)-[:敌对]->(b);
MATCH (a:人物 {name: "诸葛亮"}), (b:人物 {name: "关羽"}) MERGE (a)-[:同僚]->(b);
MATCH (a:人物 {name: "诸葛亮"}), (b:人物 {name: "张飞"}) MERGE (a)-[:同僚]->(b);
MATCH (a:人物 {name: "诸葛亮"}), (b:人物 {name: "赵云"}) MERGE (a)-[:同僚]->(b);
MATCH (a:人物 {name: "周瑜"}), (b:人物 {name: "诸葛亮"}) MERGE (a)-[:对手]->(b);

// 4. 常用查询
// 4.1 刘备的直接关系
MATCH (p:人物 {name:"刘备"})-[r]-(m) RETURN type(r) AS 关系, m.name AS 对象;
// 4.2 两跳：和刘备隔一个人能连到谁（排除直接相连）
MATCH (p:人物 {name:"刘备"})-[r1]-(m)-[r2]-(n) WHERE n.name <> "刘备" AND NOT (p)--(n) RETURN DISTINCT m.name AS 中间人, type(r2) AS 关系, n.name AS 两跳对象;
// 4.3 每个势力的节点数
MATCH (p:人物) RETURN p.势力 AS 势力, count(*) AS 人数 ORDER BY 人数 DESC;
