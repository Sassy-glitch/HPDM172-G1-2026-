
-- Test 1: Print a list of all doctors based at a particular hospital.
USE Hospital_database;

CALL list_doctor_at_hospital('Westerleigh University Hospital');

-- ======================================================================
-- Test 2: Print a list of all prescriptions for a particular patient, ordered by the prescription date.

CALL list_prescription_for_patient(8);

-- ======================================================================
-- Test 3: Print a list of all prescriptions that a particular doctor has prescribed.

CALL list_prescription_by_doctor(47);

-- ======================================================================
-- Test 4: Print a table showing all prescriptions ordered by the patient name alphabetically.

SELECT * FROM list_all_prescription_by_patient_name;


-- ======================================================================
-- Test 5: Add a new customer to the database, including being registered with one of the doctors.

CALL add_new_patient('Test', 'Patient', '1990-05-01', '1 Test Street, Northmere, NM1 1AA', 1);

-- Show the new patient and the doctor they are registered with
SELECT p.*, CONCAT(d.first_name, ' ', d.last_name) AS doctor_name
FROM Patient_list p
JOIN Doctor_list d ON d.doctor_id = p.doctor_id
WHERE p.patient_id = (SELECT MAX(patient_id) FROM Patient_list);

-- ======================================================================
-- Test 6: Modify address details of an existing customer.

CALL update_patient_address(1, '2 New Street, Northmere, NM1 2BB');
SELECT patient_id, first_name, last_name, address AS address_after FROM Patient_list WHERE patient_id = 1;

-- ======================================================================
-- Test 7: Print a list of all patient names and addresses for patients registered to doctors based at one particular hospital.

CALL list_patient_mailing_by_hospital('Westerleigh University Hospital');

-- ======================================================================
-- Test 8: Print a list of all doctors based at Teaching hospitals which were accredited between 2015-2024.
-- Note: this returns an empty set with our data, because all Teaching hospitals were accredited before 2015.

SELECT * FROM list_doctor_teaching_hospital_accredited_2015_2024;

-- ======================================================================
-- Test 9: List all patients who may have a particular disease based on which medication they have been prescribed.

CALL list_patient_possibly_with_disease('Type 2 Diabetes');

-- ======================================================================
-- Test 10: List all doctors who specialize in a particular disease.

CALL list_doctor_specialising_in_disease('Type 2 Diabetes');

-- ======================================================================
-- Test 11: List all lab results for all patients over the age of 60.

SELECT * FROM list_lab_result_patient_over_age_60;


-- ======================================================================
-- Test 12: Print a list of all appointments for a given patient.

CALL list_appointment_for_patient(8);

-- ======================================================================
-- Test 13: Print a list of all appointments for a given doctor.

CALL list_appointment_for_doctor(18);

-- ======================================================================
-- Test 14: Print all prescriptions made from a particular hospital ordered alphabetically by medication name

CALL list_prescription_by_hospital_report('Westerleigh University Hospital');

-- ======================================================================
-- Test 15: Print a list of all lab results from all hospitals that were accredited between 2013-2020.

SELECT * FROM list_lab_result_hospital_accredited_2013_2020;

-- ======================================================================
-- Test 16: Identify which doctor has made the most prescriptions.

SELECT * FROM top_prescribing_doctor;

-- ======================================================================
-- Test 17: Print a list of all doctors at the hospital with biggest size (number of beds).

SELECT * FROM list_doctor_at_largest_hospital;

-- ======================================================================
-- Test 18: A list of all hospital names which were accredited prior to 2015 and do have Emergency Service facilities.

SELECT * FROM list_pre2015_emergency_hospital;

-- ======================================================================
-- Test 19: A list of patients registered with doctors who are based at hospital with <400 beds.

SELECT * FROM list_patient_at_small_hospital;
