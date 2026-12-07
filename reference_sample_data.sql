
INSERT INTO code_system (system_code, system_name, system_version, system_uri) VALUES
 ('ICD10','International Classification of Diseases 10th Rev','2019','http://hl7.org/fhir/sid/icd-10'),
 ('SNOMED','SNOMED CT','2024-03','http://snomed.info/sct'),
 ('LOINC','Logical Observation Identifiers Names and Codes','2.77','http://loinc.org'),
 ('RXNORM','RxNorm','2024-03','http://www.nlm.nih.gov/research/umls/rxnorm'),
 ('LOCAL','Hospital local codes','1',NULL);

INSERT INTO country (iso_code, country_name) VALUES
 ('LK','Sri Lanka'),('IN','India'),('GB','United Kingdom'),('US','United States'),('MV','Maldives');

INSERT INTO language (iso_code, language_name) VALUES ('en','English'),('si','Sinhala'),('ta','Tamil');

INSERT INTO unit_of_measure (unit_code, unit_name) VALUES
 ('mmHg','millimetres of mercury'),('bpm','beats per minute'),('/min','breaths per minute'),
 ('Cel','degrees Celsius'),('%','percent'),('kg','kilogram'),('cm','centimetre'),('kg/m2','kg per square metre'),
 ('mg','milligram'),('g','gram'),('mL','millilitre'),('mmol/L','millimoles per litre'),('g/dL','grams per decilitre'),
 ('10*9/L','billion per litre'),('tablet','tablet'),('box','box'),('pcs','pieces');

INSERT INTO reference_code (category, code, display_name, sort_order) VALUES
 ('GENDER','FEMALE','Female',1),('GENDER','MALE','Male',2),('GENDER','OTHER','Other',3),('GENDER','UNDISCLOSED','Undisclosed',4),
 ('MARITAL_STATUS','SINGLE','Single',1),('MARITAL_STATUS','MARRIED','Married',2),('MARITAL_STATUS','DIVORCED','Divorced',3),
 ('MARITAL_STATUS','WIDOWED','Widowed',4),('MARITAL_STATUS','UNKNOWN','Unknown',5),
 ('PRIORITY','ROUTINE','Routine',1),('PRIORITY','URGENT','Urgent',2),('PRIORITY','STAT','Stat / Emergency',3),
 ('SEVERITY','MILD','Mild',1),('SEVERITY','MODERATE','Moderate',2),('SEVERITY','SEVERE','Severe',3),
 ('SEVERITY','CRITICAL','Critical',4),('SEVERITY','UNKNOWN','Unknown',5),
 ('MED_ROUTE','ORAL','Oral',1),('MED_ROUTE','IV','Intravenous',2),('MED_ROUTE','IM','Intramuscular',3),
 ('MED_ROUTE','SC','Subcutaneous',4),('MED_ROUTE','TOPICAL','Topical',5),('MED_ROUTE','INHALED','Inhaled',6),
 ('MED_FREQUENCY','OD','Once daily',1),('MED_FREQUENCY','BD','Twice daily',2),('MED_FREQUENCY','TDS','Three times daily',3),
 ('MED_FREQUENCY','QDS','Four times daily',4),('MED_FREQUENCY','PRN','As needed',5),('MED_FREQUENCY','STAT','Single immediate dose',6),
 ('PROFESSIONAL_ROLE','DOCTOR','Doctor',1),('PROFESSIONAL_ROLE','NURSE','Nurse',2),('PROFESSIONAL_ROLE','PHARMACIST','Pharmacist',3),
 ('PROFESSIONAL_ROLE','LAB_TECH','Laboratory technologist',4),('PROFESSIONAL_ROLE','RADIOGRAPHER','Radiographer',5),
 ('PROFESSIONAL_ROLE','RECEPTIONIST','Receptionist',6),('PROFESSIONAL_ROLE','BILLING','Billing officer',7),
 ('PROFESSIONAL_ROLE','ADMIN','Administrator',8),
 ('NOTE_TYPE','PROGRESS','Progress note',1),('NOTE_TYPE','CONSULT','Consultation note',2),('NOTE_TYPE','OPERATIVE','Operative note',3),
 ('NOTE_TYPE','DISCHARGE','Discharge summary',4),('NOTE_TYPE','NURSING','Nursing note',5),
 ('FORM_TYPE','NURSING_ASSESSMENT','Nursing admission assessment',1),('FORM_TYPE','FALLS_RISK','Falls risk screen',2),
 ('FORM_TYPE','PRE_OP','Pre-operative checklist',3),
 ('DOCUMENT_TYPE','LAB_REPORT','Laboratory report',1),('DOCUMENT_TYPE','IMAGING_REPORT','Imaging report',2),
 ('DOCUMENT_TYPE','REFERRAL_LETTER','Referral letter',3),('DOCUMENT_TYPE','CONSENT_FORM','Signed consent form',4),
 ('DOCUMENT_TYPE','OTHER','Other',9),
 ('CONSENT_TYPE','TREATMENT','Consent to treatment',1),('CONSENT_TYPE','SURGERY','Consent to surgery',2),
 ('CONSENT_TYPE','DATA_SHARING','Consent to share data',3),('CONSENT_TYPE','RESEARCH','Consent to research use',4),
 ('CONSENT_TYPE','SMS_CONTACT','Consent to SMS contact',5),
 ('AUDIT_EVENT','CREATE','Record created',1),('AUDIT_EVENT','UPDATE','Record updated',2),('AUDIT_EVENT','VOID','Record voided',3),
 ('AUDIT_EVENT','LOGIN','User login',4),('AUDIT_EVENT','LOGIN_FAILED','Failed login',5),
 ('NOTIFICATION_TYPE','APPT_REMINDER','Appointment reminder',1),('NOTIFICATION_TYPE','RESULT_READY','Result ready',2),
 ('NOTIFICATION_TYPE','INVOICE_DUE','Invoice due',3),('NOTIFICATION_TYPE','STAFF_ALERT','Staff alert',4),
 ('PAYMENT_METHOD','CASH','Cash',1),('PAYMENT_METHOD','CARD','Card',2),('PAYMENT_METHOD','BANK_TRANSFER','Bank transfer',3),
 ('PAYMENT_METHOD','INSURANCE','Insurance settlement',4),
 ('INVENTORY_CATEGORY','CONSUMABLE','Consumable',1),('INVENTORY_CATEGORY','EQUIPMENT','Equipment',2),
 ('INVENTORY_CATEGORY','PHARMACY_STOCK','Pharmacy stock',3),('INVENTORY_CATEGORY','LINEN','Linen',4),
 ('REFERRAL_SOURCE','SELF','Self-referral',1),('REFERRAL_SOURCE','GP','General practitioner',2),
 ('REFERRAL_SOURCE','INTERNAL','Internal referral',3),('REFERRAL_SOURCE','EXTERNAL','External hospital',4);

