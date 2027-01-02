UPSERT INTO kudu_table (pk, c1, c2, c3) VALUES (0, 'hello', 50, true), (1, 'world', -1, false);

UPSERT INTO production_table SELECT * FROM staging_table;

UPSERT INTO production_table SELECT * FROM staging_table WHERE c1 IS NOT NULL AND c2 > 0;

UPSERT INTO TABLE db.foo (col1, col2) SELECT col1, col2 FROM db.foo2;

UPSERT INTO db.foo VALUES (1, 'a');

UPSERT [SHUFFLE] INTO db.foo SELECT col1, col2 FROM db.foo2;

UPSERT INTO db.foo (col1, col2) [NOSHUFFLE] SELECT col1, col2 FROM db.foo2;

UPSERT /* +SHUFFLE */ INTO db.foo SELECT col1, col2 FROM db.foo2;

UPSERT INTO db.foo SELECT col1 FROM db.foo2 UNION ALL SELECT col1 FROM db.foo3;

UPSERT INTO db.foo WITH t AS (SELECT col1 FROM db.foo2) SELECT col1 FROM t;

WITH t AS (SELECT col1 FROM db.foo2) UPSERT INTO db.foo SELECT col1 FROM t;
