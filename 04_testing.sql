USE unicare_course_db;
SELECT table_name,column_name,referenced_table_name,referenced_column_name
FROM information_schema.key_column_usage
WHERE table_schema=DATABASE() AND referenced_table_name IS NOT NULL ORDER BY 1,2;
SHOW TRIGGERS;
SELECT r.reference_no FROM reports r JOIN report_categories c USING(category_id)
WHERE c.is_sensitive=1 AND r.confidentiality_level='standard';
EXPLAIN ANALYZE SELECT report_id,created_at FROM reports WHERE submitted_by_student_user_id=1 ORDER BY created_at DESC LIMIT 10;
-- Run only on the original disposable course fixture, after installing 02.
-- Catch only the expected MySQL error codes. Roll back before returning.
DROP PROCEDURE IF EXISTS uc_test_cases;
DELIMITER $$
CREATE PROCEDURE uc_test_cases()
BEGIN
 DECLARE dup,missing_parent,bad_room,bad_date,blocked_insert,blocked_update,ok INT DEFAULT 0;
 DECLARE EXIT HANDLER FOR SQLEXCEPTION BEGIN ROLLBACK; RESIGNAL; END;
 START TRANSACTION;
 BEGIN DECLARE CONTINUE HANDLER FOR 1062 SET dup=1;
 UPDATE reports SET reference_no='UC-2026-0002' WHERE report_id=1; END;
 BEGIN DECLARE CONTINUE HANDLER FOR 1452 SET missing_parent=1;
 UPDATE reports SET status_id=250 WHERE report_id=1; END;
 BEGIN DECLARE CONTINUE HANDLER FOR 3819 SET bad_room=1;
 UPDATE rooms SET capacity=0 WHERE room_id=1; END;
 BEGIN DECLARE CONTINUE HANDLER FOR 3819 SET bad_date=1;
 UPDATE reports SET resolved_at='2000-01-01' WHERE report_id=1; END;
 BEGIN DECLARE CONTINUE HANDLER FOR SQLSTATE '45000' SET blocked_update=1;
 UPDATE reports SET confidentiality_level='standard' WHERE report_id=2; END;
 BEGIN DECLARE CONTINUE HANDLER FOR SQLSTATE '45000' SET blocked_insert=1;
 INSERT INTO reports(reference_no,submitted_by_student_user_id,category_id,status_id,title,description)
 VALUES('UC-TEST',1,2,1,'test','test'); END;
 UPDATE reports SET priority='urgent' WHERE report_id=2;
 SET ok=ROW_COUNT();
 ROLLBACK;
 SELECT dup,missing_parent,bad_room,bad_date,blocked_insert,blocked_update,ok;
END$$
DELIMITER ;
CALL uc_test_cases();
DROP PROCEDURE uc_test_cases;
