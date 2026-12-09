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
| Folder | Description |
|---|---|
| `Planning` | ERD, flowchart, pseudocode |
| `Data` | CSV files used for import |
| `SQL Tables & Queries` | Table creation scripts and the 19 query files |
| `SQL Export` | Full MySQL export (mysqldump) |
| `Group Admin` | Meeting agendas, minutes, action plan |
| `Gen AI` | How generative AI was used in this assignment |
| `README.md` | GitHub Pages content |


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

Diseases and medications are many-to-many, linked through diseases_medication.

Diseases and doctors are many-to-many (specialists), linked through disease_specialist.

Appointments and lab results each belong to one patient and are requested by one doctor.


### Naming Conventions:

Table Names: Capitalised, singular, underscores between words.

Column Names: Lowercase, underscores between words (snake case)

SQL Constraints: Uppercase (screaming snake case)

Query files: Labelled with a clear output description


## How To Use: 
1. Clone the repository
3. Create the database
4. Run a query
   
This project is coursework so the repository is no longer active; no contribution or upload instructions are provided.


## SQL Queries: 
Labelled with a number, clear output description followed by the SQL code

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
