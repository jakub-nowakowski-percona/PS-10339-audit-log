USE mysql;

CREATE TABLE test (
 id int
);

ALTER TABLE test
ADD field int;

CREATE UNIQUE INDEX test_idx
ON test (id);

START TRANSACTION;

INSERT INTO test (id, field)
VALUES (100, 200);

COMMIT;

UPDATE test
SET field = 300
WHERE field = 200;

DELETE FROM test;

SELECT * FROM test;

ALTER TABLE test
DROP INDEX test_idx;

DROP TABLE test;

SELECT * FROM non_existent_table;

DELIMITER //
CREATE PROCEDURE stored_proc()
BEGIN
  SELECT 10;
END //
DELIMITER ;

CALL stored_proc();

DROP PROCEDURE stored_proc;

CALL stored_proc();

SET GLOBAL max_execution_time = 0;

FLUSH TABLES;
