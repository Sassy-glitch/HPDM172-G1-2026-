-- Hospital Database SQL Queries
USE Hospital_database;

DELIMITER $$

 
-- Query 1: List doctors at a particular hospital

 DROP PROCEDURE IF EXISTS list_doctor_at_hospital$$
   CREATE PROCEDURE list_doctor_at_hospital(IN p_hospital_name VARCHAR(100))
   BEGIN
         SELECT d.doctor_id,
                CONCAT(d.first_name,' ', d.last_name) AS doctor_name,
                d.specialty,
                h.hospital_name
         FROM Doctor_list d
         JOIN Hospital_list h ON h.hospital_id = d.hospital_id
         WHERE h.hospital_name = p_hospital_name
         ORDER BY d.last_name,d.first_name;
   END$$

    
-- Query 2: List prescriptions for a particular patient, ordered by date
    
DROP PROCEDURE IF EXISTS list_prescription_for_patient$$
   CREATE PROCEDURE list_prescription_for_patient(IN p_patient_id INT)
   BEGIN
         SELECT pr.prescription_id,
                pr.prescription_date,
                CONCAT(p.first_name,' ',p.last_name) AS patient_name,
                m.medication_name,
                m.dosage,
                CONCAT(d.first_name,' ',d.last_name) AS doctor_name
         FROM Prescription_list pr
         JOIN Patient_list p ON p.patient_id = pr.patient_id
         JOIN Medication_list m ON m.medication_id = pr.medication_id
         JOIN Doctor_list d ON d.doctor_id = pr.doctor_id
         WHERE pr.patient_id = p_patient_id
         ORDER BY pr.prescription_date;
  END$$

   
-- Query 3: List prescriptions made by a particular doctor
 
DROP PROCEDURE IF EXISTS list_prescription_by_doctor$$
   CREATE PROCEDURE  list_prescription_by_doctor(IN p_doctor_id INT)
   BEGIN
         SELECT pr.prescription_id,
                pr.prescription_date,
                CONCAT(d.first_name,' ',d.last_name) AS doctor_name,
                CONCAT(p.first_name,' ',p.last_name) AS patient_name,
                m.medication_name,
                m.dosage
         FROM Prescription_list pr
         JOIN Doctor_list d ON d.doctor_id = pr.doctor_id
         JOIN Patient_list p ON p.patient_id = pr.patient_id
         JOIN Medication_list m ON m.medication_id = pr.medication_id
         WHERE pr.doctor_id = p_doctor_id
         ORDER BY pr.prescription_date;
   END$$

 DELIMITER ;


 -- Query 4: List all prescriptions ordered by patient name alphabetically

   CREATE OR REPLACE VIEW list_all_prescription_by_patient_name AS
   SELECT pr.prescription_id,
          p.last_name AS patient_last_name,
          p.first_name AS patient_first_name,
          m.medication_name,
          m.dosage,
          CONCAT(d.first_name,' ',d.last_name) AS doctor_name,
          pr.prescription_date
   FROM Prescription_list pr
   JOIN Patient_list p ON p.patient_id = pr.patient_id
   JOIN Medication_list m ON m.medication_id = pr.medication_id
   JOIN Doctor_list d ON d.doctor_id = pr.doctor_id
   ORDER BY p.last_name,p.first_name,pr.prescription_date;
 
DELIMITER $$

 
-- Query 5: Add a new patient registered with a doctor
 
   DROP PROCEDURE IF EXISTS add_new_patient$$
   CREATE PROCEDURE add_new_patient(
       IN p_first_name VARCHAR(50),
       IN p_last_name VARCHAR(50),
       IN p_dob DATE,
       IN p_address VARCHAR(255),
       IN p_doctor_id INT)
   BEGIN
       DECLARE v_new_id INT;
       IF NOT EXISTS(SELECT 1 FROM Doctor_list WHERE doctor_id = p_doctor_id) THEN
            SIGNAL SQLSTATE '45000'
                SET MESSAGE_TEXT = 'Doctor does not exist - patient not added';
       END IF;
       -- patient_id has no AUTO_INCREMENT, so give the new patient the next free ID
       SELECT COALESCE(MAX(patient_id), 0) + 1 INTO v_new_id FROM Patient_list;
       INSERT INTO Patient_list (patient_id, first_name, last_name, date_of_birth, address, doctor_id)
       VALUES (v_new_id, p_first_name, p_last_name, p_dob, p_address, p_doctor_id);
       SELECT v_new_id AS new_patient_id;
  END$$

   
-- Query 6: Update the address of an existing patient
   
  DROP PROCEDURE IF EXISTS update_patient_address$$
   CREATE PROCEDURE update_patient_address(
       IN p_patient_id INT,
       IN p_new_address VARCHAR(255))
   BEGIN
       UPDATE Patient_list
       SET address = p_new_address
       WHERE patient_id = p_patient_id;
       SELECT ROW_COUNT() AS RowsUpdated;
   END$$

    
-- Query 7: List of patient names and addresses at one hospital
    
  DROP PROCEDURE IF EXISTS list_patient_mailing_by_hospital$$
   CREATE PROCEDURE list_patient_mailing_by_hospital(IN p_hospital_name VARCHAR(100))
   BEGIN
       SELECT CONCAT(p.first_name,' ',p.last_name) AS patient_name, p.address
       FROM Patient_list p
       JOIN Doctor_list d ON d.doctor_id = p.doctor_id
       JOIN Hospital_list h ON h.hospital_id = d.hospital_id
       WHERE h.hospital_name = p_hospital_name
       ORDER BY p.last_name, p.first_name;
  END$$

DELIMITER ;


 -- Query 8: List doctors at Teaching hospitals accredited between 2015 and 2024

 CREATE OR REPLACE VIEW list_doctor_teaching_hospital_accredited_2015_2024 AS
   SELECT d.doctor_id,
          CONCAT(d.first_name,' ',d.last_name) as doctor_name,
          d.specialty,
          h.hospital_name,
          h.accreditation_date
   FROM Doctor_list d
   JOIN Hospital_list h ON h.hospital_id = d.hospital_id
   WHERE h.hospital_type = 'Teaching'
      AND h.accreditation_date >='2015-01-01'
      AND h.accreditation_date < '2025-01-01'
   ORDER BY h.hospital_name, d.last_name;
 
DELIMITER $$

 
-- Query 9: List of patients possibly suffering from a particular disease based on prescription
 
  DROP PROCEDURE IF EXISTS list_patient_possibly_with_disease$$
   CREATE PROCEDURE list_patient_possibly_with_disease(IN p_disease_name VARCHAR(100))
   BEGIN
       SELECT DISTINCT
              p.patient_id,
              CONCAT(p.first_name,' ',p.last_name) AS patient_name,
              dis.disease_name,
              m.medication_name AS MedicationPrescribed
       FROM Disease_list dis
       JOIN Disease_medication dm ON dm.disease_id = dis.disease_id
       JOIN Medication_list m ON m.medication_id = dm.medication_id
       JOIN Prescription_list pr ON  pr.medication_id = dm.medication_id
       JOIN Patient_list p ON p.patient_id = pr.patient_id
       WHERE dis.disease_name = p_disease_name
       ORDER BY patient_name;
   END$$

    
-- Query 10: List of doctors specialising in a particular disease
    
  DROP PROCEDURE IF EXISTS list_doctor_specialising_in_disease$$
   CREATE PROCEDURE list_doctor_specialising_in_disease(IN p_disease_name VARCHAR(100))
   BEGIN
       SELECT d.doctor_id,
              CONCAT(d.first_name,' ',d.last_name) AS doctor_name,
              d.specialty,
              h.hospital_name,
              dis.disease_name
       FROM Disease_list dis
       JOIN Disease_specialist ds ON ds.disease_id = dis.disease_id
       JOIN Doctor_list d ON d.doctor_id = ds.doctor_id
       JOIN Hospital_list h ON h.hospital_id = d.hospital_id
       WHERE dis.disease_name = p_disease_name
       ORDER BY h.hospital_name,d.last_name;
  END$$

 DELIMITER ;


-- Query 11: List of lab results of patients over 60

  CREATE OR REPLACE VIEW list_lab_result_patient_over_age_60 AS
   SELECT lr.lab_result_id,
          CONCAT(p.first_name,' ',p.last_name) AS patient_name,
          TIMESTAMPDIFF(YEAR, p.date_of_birth,CURDATE()) AS PatientAge,
          lr.test_type,
          lr.result_value,
          lr.test_date
   FROM Lab_results lr
   JOIN Patient_list p ON p.patient_id = lr.patient_id
   WHERE TIMESTAMPDIFF(YEAR, p.date_of_birth,CURDATE()) >60
   ORDER BY p.last_name, p.first_name, lr.test_date;
 

DELIMITER $$

 
-- Query 12: List appointments for a particular patient
  DROP PROCEDURE IF EXISTS list_appointment_for_patient$$
   CREATE PROCEDURE list_appointment_for_patient(IN p_patient_id INT)
   BEGIN
       SELECT a.appointment_id,
              a.appointment_date,
              a.status,
              CONCAT(p.first_name,' ', p.last_name) AS patient_name,
              CONCAT(d.first_name,' ', d.last_name) AS doctor_name,
              d.specialty
       FROM Appointment a
       JOIN Patient_list p ON p.patient_id = a.patient_id
       JOIN Doctor_list d ON d.doctor_id = a.doctor_id
       WHERE a.patient_id = p_patient_id
       ORDER BY a.appointment_date;
  END$$

   
-- Query 13: List appointments for a particular doctor
  DROP PROCEDURE IF EXISTS list_appointment_for_doctor$$
   CREATE PROCEDURE list_appointment_for_doctor(IN p_doctor_id INT)
   BEGIN
       SELECT a.appointment_id,
              a.appointment_date,
              a.status,
              CONCAT(d.first_name,' ', d.last_name) AS doctor_name,
              CONCAT(p.first_name,' ', p.last_name) AS patient_name
       FROM Appointment a
       JOIN Doctor_list d ON d.doctor_id = a.doctor_id
       JOIN Patient_list p ON p.patient_id = a.patient_id
       WHERE a.doctor_id = p_doctor_id
       ORDER BY a.appointment_date;
  END$$

-- Query 14: List prescriptions from a hospital alphabetically by prescription
   
  DROP PROCEDURE IF EXISTS list_prescription_by_hospital_report$$
    CREATE PROCEDURE  list_prescription_by_hospital_report(IN p_hospital_name VARCHAR(100))
    BEGIN
       SELECT m.medication_name AS 'Medication Name',
              CONCAT(d.first_name,' ',d.last_name) AS 'Doctor Name',
              CONCAT(p.first_name,' ',p.last_name) AS 'Patient Name',
              h.hospital_name  AS 'Hospital Name'
       FROM Prescription_list pr
       JOIN Medication_list m ON m.medication_id = pr.medication_id
       JOIN Doctor_list d ON d.doctor_id = pr.doctor_id
       JOIN Patient_list p ON p.patient_id = pr.patient_id
       JOIN Hospital_list h ON h.hospital_id = d.hospital_id
       WHERE h.hospital_name = p_hospital_name
       ORDER BY m.medication_name ASC;
  END$$

DELIMITER ;


-- Query 15: List lab results from hospitals accredited between 2013 and 2020

  CREATE OR REPLACE VIEW list_lab_result_hospital_accredited_2013_2020 AS
   SELECT lr.lab_result_id,
          lr.test_type,
          lr.result_value,
          lr.test_date,
          CONCAT(p.first_name,' ',p.last_name) AS 'Patient Name',
          h.hospital_name,
          h.accreditation_date
   FROM Lab_results lr
   JOIN Doctor_list d ON d.doctor_id = lr.doctor_id
   JOIN Hospital_list h ON h.hospital_id = d.hospital_id
   JOIN Patient_list p ON p.patient_id = lr.patient_id
   WHERE h.accreditation_date >= '2013-01-01'
      AND h.accreditation_date <'2021-01-01'
   ORDER BY lr.test_date;


-- Query 16: Identify the doctor with the most prescriptions

  CREATE OR REPLACE VIEW top_prescribing_doctor AS
    SELECT d.doctor_id,
           CONCAT(d.first_name,' ',d.last_name) AS 'Doctor Name',
           d.specialty ,
           h.hospital_name,
    COUNT(pr.prescription_id) AS TotalPrescription
    FROM Doctor_list d
    JOIN Prescription_list pr ON pr.doctor_id = d.doctor_id
    JOIN Hospital_list h ON h.hospital_id = d.hospital_id
    GROUP BY d.doctor_id,d.first_name,d.last_name,d.specialty,h.hospital_name
    -- keep every doctor tied for the highest number of prescriptions
    HAVING COUNT(pr.prescription_id) = (
        SELECT MAX(cnt) FROM (
            SELECT COUNT(*) AS cnt FROM Prescription_list GROUP BY doctor_id
        ) AS counts
    )
    ORDER BY d.last_name, d.first_name;


-- Query 17: List doctors at the hospital with the most beds

  CREATE OR REPLACE VIEW list_doctor_at_largest_hospital AS
    SELECT d.doctor_id,
           CONCAT(d.first_name,' ',d.last_name) AS 'Doctor Name',
           d.specialty,
           h.hospital_name,
           h.number_of_beds
    FROM Doctor_list d
    JOIN Hospital_list h ON h.hospital_id = d.hospital_id
    where h.number_of_beds = (SELECT MAX(number_of_beds) FROM Hospital_list)
    ORDER BY d.last_name,d.first_name;

--  Query 18: List hospitals accredited before 2015 with emergency services

  CREATE OR REPLACE VIEW list_pre2015_emergency_hospital AS
   SELECT hospital_name FROM Hospital_list WHERE accreditation_date <'2015-01-01' AND emergency_services = 'Yes'
   ORDER BY hospital_name;

--  Query 19: List patients registered with doctors at hospitals with fewer than 400 beds

 CREATE OR REPLACE VIEW list_patient_at_small_hospital AS
   SELECT p.patient_id,
   CONCAT(p.first_name,' ', p.last_name) AS 'Patient Name',
          p.Address,
   CONCAT(d.first_name,' ',d.last_name) AS 'Doctor Name',
          h.hospital_name,
          h.number_of_beds
  FROM Patient_list p
  JOIN Doctor_list d ON d.doctor_id = p.doctor_id
  JOIN Hospital_list h ON h.hospital_id = d.hospital_id
  WHERE h.number_of_beds <400
  ORDER BY h.hospital_name, p.last_name, p.first_name;
