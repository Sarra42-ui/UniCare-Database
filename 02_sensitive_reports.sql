USE unicare_course_db;
DELIMITER $$
DROP TRIGGER IF EXISTS uc_sensitive_insert$$
CREATE TRIGGER uc_sensitive_insert BEFORE INSERT ON reports
FOR EACH ROW
BEGIN
  IF NEW.confidentiality_level = 'standard' AND EXISTS
      (SELECT 1 FROM report_categories
       WHERE category_id = NEW.category_id AND is_sensitive = 1) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Sensitive category requires restricted access';
  END IF;
END$$
DROP TRIGGER IF EXISTS uc_sensitive_update$$
CREATE TRIGGER uc_sensitive_update BEFORE UPDATE ON reports
FOR EACH ROW
BEGIN
  IF NEW.confidentiality_level = 'standard' AND EXISTS
      (SELECT 1 FROM report_categories
       WHERE category_id = NEW.category_id AND is_sensitive = 1) THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Sensitive category requires restricted access';
  END IF;
END$$
DELIMITER ;
