# HPDM172 Group 1 2026 Project


## Website: 
https://sassy-glitch.github.io/HPDM172-G1-2026-/


## Project Description: 
A MySQL hospital database covering:
- Hospitals
- Doctors
- Patients
- Medications
- Prescriptions
- Diseases
- Appointments
- Lab Results

Built for HPDM172 Coursework by Group 1. 


## Contents: 

| Folder / File | Description |
|---|---|
| Planning Documents | ERD (image and text), database flowchart, flowchart and pseudocode for every query |
| Data/CSV | The 10 CSV files containing the generated data |
| Data/testing_the_data.txt | How the data was generated and the checks we ran on it |
| SQL Code/Importing the CSV.txt | Step-by-step explanation of how the CSV data was imported into MySQL |
| SQL Tables & Queries/Tables.sql | Creates the database and all 10 tables, and inserts the CSV data |
| SQL Tables & Queries/Queries.sql | Creates the 19 queries (stored procedures and views) |
| SQL Tables & Queries/Test Queries.sql | Runs every query with example inputs |
| SQL Tables & Queries/SQL Query Plan | List of every table and its columns |
| SQL Export/Hospital_database.sql | Full MySQL export of the finished database (tables, data, stored procedures and views), created with mysqldump |
| Group Admin | Teamwork portfolio: meeting agendas, meeting minutes, action plans and task allocations |
| AI Declaration | How generative AI was used in this assignment |
| README.md | This file, also shown as the GitHub Pages website |

## Database Overview:
Entity Relationship Diagram (ERD) of a healthcare database showing relationships between hospitals, doctors, patients, appointments, prescriptions, medications, diseases, and laboratory results.
<img width="1697" height="1342" alt="image" src="https://github.com/user-attachments/assets/00e97d63-8cad-4441-91b2-9afaa1e37d8a" />


### Information Included:

| Table | Purpose | Rows |
|---|---|---|
| Hospital_list | Details of each hospital (beds, type, accreditation, emergency services) | 40 |
| Doctor_list| Doctors and the hospital each works at | 100 |
| Patient_list | Patients and their registered doctor | 600 |
| Medication_list | Available medications | 30 |
| Prescription_list | Medication prescribed to a patient by a doctor | 500 |
| Disease_list | List of diseases | 20 |
| Disease_medication | Which medication treats which disease | 55 |
| Disease_specialist | Which doctor specialises in which disease | 299 |
| Appointment | Scheduled appointments | 300 |
| Lab_results | Lab test results for patients | 300 |

  
### Key Relationships:

One hospital has many doctors; each doctor works at one hospital.

One doctor has many patients; each patient is registered to one doctor.

A prescription is for one patient, one doctor and one medication.

Diseases and medications are many-to-many, linked through Disease_medication.

Diseases and doctors are many-to-many (specialists), linked through Disease_specialist.

Appointments and lab results each belong to one patient and are requested by one doctor.


### Naming Conventions:

Table Names: Capitalised, singular, underscores between words.

Column Names: Lowercase, underscores between words (snake case)

SQL Constraints: Uppercase (screaming snake case)

Query files: Labelled with a clear output description

## How the Data Was Created and Imported:
1. The data was generated and saved as CSV files (Data/CSV).
2. Each CSV file was converted into SQL in Tables.sql: a CREATE TABLE statement whose columns match the CSV header, followed by an INSERT INTO statement containing the CSV rows.
3. Tables are created and filled from parent to child (hospitals → doctors → patients → ...), so every foreign key already exists when a row is inserted.
4. The data was then checked against the brief (row counts, links between IDs, dates).

Full details: [Importing the CSV.txt](SQL%20Code/Importing%20the%20CSV.txt) and [testing_the_data.txt](Data/testing_the_data.txt).

## How To Use: 
1. Clone the repository
2. Create the database
3. Run a query

Run the scripts in SQL Tables & Queries in the following order:

| Order | File | Purpose |
|---|---|---|
| 1 | Tables.sql | Creates Hospital_database, all tables and their data |
| 2 | Queries.sql | Creates the stored procedures and views |
| 3 | Test Queries.sql | Runs each query with example inputs |

From the MySQL command line (replace \<path> with the local path to the repository):
```
SOURCE <path>/SQL Tables & Queries/Tables.sql
SOURCE <path>/SQL Tables & Queries/Queries.sql
SOURCE <path>/SQL Tables & Queries/Test Queries.sql
```
Alternatively, restore the complete database in one step from the mysqldump export:
```
CREATE DATABASE Hospital_database;
USE Hospital_database;
SOURCE <path>/SQL Export/Hospital_database.sql
```

This project is coursework so the repository is no longer active; no contribution or upload instructions are provided.

## SQL Queries: 
All queries are in Queries.sql. Each is labelled with a number and a description of its output, followed by the SQL code. Queries that need an input are stored procedures (run with CALL); the rest are views (run with SELECT * FROM).

| # | Name | Purpose |
|---|---|---|
| 1 | list_doctor_at_hospital(hospital_name) | All doctors based at a particular hospital |
| 2 | list_prescription_for_patient(patient_id) | All prescriptions for a particular patient, ordered by prescription date |
| 3 | list_prescription_by_doctor(doctor_id) | All prescriptions a particular doctor has prescribed |
| 4 | list_all_prescription_by_patient_name | All prescriptions, ordered alphabetically by patient name |
| 5 | add_new_patient(first_name, last_name, dob, address, doctor_id) | Adds a new patient and registers them with a doctor |
| 6 | update_patient_address(patient_id, new_address) | Changes the address of an existing patient |
| 7 | list_patient_mailing_by_hospital(hospital_name) | Names and addresses of all patients registered to doctors at one hospital (for posting mail) |
| 8 | list_doctor_teaching_hospital_accredited_2015_2024 | Doctors at Teaching hospitals accredited between 2015 and 2024 |
| 9 | list_patient_possibly_with_disease(disease_name) | Patients who may have a disease, based on the medication they were prescribed |
| 10 | list_doctor_specialising_in_disease(disease_name) | Doctors who specialise in a particular disease, and the hospital they are based at |
| 11 | list_lab_result_patient_over_age_60 | All lab results for patients over the age of 60 |
| 12 | list_appointment_for_patient(patient_id) | All appointments for a given patient |
| 13 | list_appointment_for_doctor(doctor_id) | All appointments for a given doctor |
| 14 | list_prescription_by_hospital_report(hospital_name) | Prescriptions from one hospital, ordered by medication name (medication, doctor, patient, hospital) |
| 15 | list_lab_result_hospital_accredited_2013_2020 | Lab results from hospitals accredited between 2013 and 2020 |
| 16 | top_prescribing_doctor | The doctor(s) who made the most prescriptions |
| 17 | list_doctor_at_largest_hospital | Doctors at the hospital with the most beds |
| 18 | list_pre2015_emergency_hospital | Hospitals accredited before 2015 that have emergency services |
| 19 | list_patient_at_small_hospital | Patients registered with doctors at hospitals with fewer than 400 beds |

### Query Colour Key:

Red Text: SQL constraints (uppercase (screaming snake case))

Blue Text: Column names (lowercase, underscores between words (snake case))

White Text: Tables name, variables and functions


## Members: 
1. Anuja Alias
2. Dana Basal
3. Maizy Carey 
4. Nsuhoridem Ekong
5. Sassy Drake

(See Group Admin for Task Assignment)


## AI Declaration:
We declare that we have referenced use of generative AI outputs within our assessment in line with the University of Exeter referencing guidelines. 
(See GenAI folder for more information)
