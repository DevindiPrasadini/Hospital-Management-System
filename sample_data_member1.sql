
USE hospitaldb;

-- hospital
INSERT INTO `hospital` (`hospital_id`, `hospital_name`, `registration_no`, `phone`, `email`, `address`, `created_at`, `updated_at`) VALUES (1,'Demo General Hospital','REG-HOSP-0001','+94-11-2000000','info@demo-hospital.example','1 Hospital Road, Colombo','2026-12-06 12:04:15','2026-12-06 12:04:15');

-- hospital_site
INSERT INTO `hospital_site` (`site_id`, `hospital_id`, `site_name`, `address`, `phone`, `is_active`) VALUES (1,1,'Main Campus','1 Hospital Road, Colombo','+94-11-2000001',1);
INSERT INTO `hospital_site` (`site_id`, `hospital_id`, `site_name`, `address`, `phone`, `is_active`) VALUES (2,1,'Outpatient Annex','5 Clinic Lane, Colombo','+94-11-2000002',1);

-- building
INSERT INTO `building` (`building_id`, `site_id`, `building_name`) VALUES (1,1,'Main Block');
INSERT INTO `building` (`building_id`, `site_id`, `building_name`) VALUES (2,2,'Clinic Block');

-- floor
INSERT INTO `floor` (`floor_id`, `building_id`, `floor_name`, `floor_number`) VALUES (1,1,'Ground Floor',0);
INSERT INTO `floor` (`floor_id`, `building_id`, `floor_name`, `floor_number`) VALUES (2,1,'First Floor',1);
INSERT INTO `floor` (`floor_id`, `building_id`, `floor_name`, `floor_number`) VALUES (3,2,'Ground Floor',0);

-- department
INSERT INTO `department` (`department_id`, `hospital_id`, `department_name`, `is_active`, `description`) VALUES (1,1,'Cardiology',1,'Heart and circulation');
INSERT INTO `department` (`department_id`, `hospital_id`, `department_name`, `is_active`, `description`) VALUES (2,1,'Emergency Medicine',1,'24-hour emergency care');
INSERT INTO `department` (`department_id`, `hospital_id`, `department_name`, `is_active`, `description`) VALUES (3,1,'General Surgery',1,'Surgical services');
INSERT INTO `department` (`department_id`, `hospital_id`, `department_name`, `is_active`, `description`) VALUES (4,1,'Radiology',1,'Imaging services');
INSERT INTO `department` (`department_id`, `hospital_id`, `department_name`, `is_active`, `description`) VALUES (5,1,'Laboratory',1,'Clinical laboratory');
INSERT INTO `department` (`department_id`, `hospital_id`, `department_name`, `is_active`, `description`) VALUES (6,1,'Pharmacy',1,'Dispensing and stock');
INSERT INTO `department` (`department_id`, `hospital_id`, `department_name`, `is_active`, `description`) VALUES (7,1,'Nursing',1,'Nursing services');
INSERT INTO `department` (`department_id`, `hospital_id`, `department_name`, `is_active`, `description`) VALUES (8,1,'Administration',1,'Reception, billing and stores');

-- speciality
INSERT INTO `speciality` (`speciality_id`, `speciality_name`, `description`) VALUES (1,'Cardiology',NULL);
INSERT INTO `speciality` (`speciality_id`, `speciality_name`, `description`) VALUES (2,'Emergency Medicine',NULL);
INSERT INTO `speciality` (`speciality_id`, `speciality_name`, `description`) VALUES (3,'General Surgery',NULL);
INSERT INTO `speciality` (`speciality_id`, `speciality_name`, `description`) VALUES (4,'Radiology',NULL);
INSERT INTO `speciality` (`speciality_id`, `speciality_name`, `description`) VALUES (5,'Internal Medicine',NULL);

-- service_location
INSERT INTO `service_location` (`service_location_id`, `site_id`, `department_id`, `floor_id`, `location_name`, `location_type`, `location_status`, `is_active`) VALUES (1,2,1,3,'Cardiology Clinic 1','CLINIC','AVAILABLE',1);
INSERT INTO `service_location` (`service_location_id`, `site_id`, `department_id`, `floor_id`, `location_name`, `location_type`, `location_status`, `is_active`) VALUES (2,1,2,1,'Emergency Bay A','EMERGENCY','AVAILABLE',1);
INSERT INTO `service_location` (`service_location_id`, `site_id`, `department_id`, `floor_id`, `location_name`, `location_type`, `location_status`, `is_active`) VALUES (3,1,3,2,'Surgical Ward 3A','WARD','AVAILABLE',1);
INSERT INTO `service_location` (`service_location_id`, `site_id`, `department_id`, `floor_id`, `location_name`, `location_type`, `location_status`, `is_active`) VALUES (4,1,3,2,'Operating Theatre 1','THEATRE','AVAILABLE',1);
INSERT INTO `service_location` (`service_location_id`, `site_id`, `department_id`, `floor_id`, `location_name`, `location_type`, `location_status`, `is_active`) VALUES (5,1,4,1,'Radiology Suite','IMAGING','AVAILABLE',1);
INSERT INTO `service_location` (`service_location_id`, `site_id`, `department_id`, `floor_id`, `location_name`, `location_type`, `location_status`, `is_active`) VALUES (6,1,5,1,'Main Laboratory','LAB','AVAILABLE',1);
INSERT INTO `service_location` (`service_location_id`, `site_id`, `department_id`, `floor_id`, `location_name`, `location_type`, `location_status`, `is_active`) VALUES (7,1,6,1,'Central Pharmacy','PHARMACY','AVAILABLE',1);
INSERT INTO `service_location` (`service_location_id`, `site_id`, `department_id`, `floor_id`, `location_name`, `location_type`, `location_status`, `is_active`) VALUES (8,1,8,1,'Central Store','OTHER','AVAILABLE',1);
INSERT INTO `service_location` (`service_location_id`, `site_id`, `department_id`, `floor_id`, `location_name`, `location_type`, `location_status`, `is_active`) VALUES (9,1,1,2,'Medical Ward 2B','WARD','AVAILABLE',1);

-- ward
INSERT INTO `ward` (`ward_id`, `service_location_id`, `ward_name`, `gender_policy`) VALUES (1,3,'Surgical Ward 3A','ANY');
INSERT INTO `ward` (`ward_id`, `service_location_id`, `ward_name`, `gender_policy`) VALUES (2,9,'Medical Ward 2B','ANY');

-- room
INSERT INTO `room` (`room_id`, `ward_id`, `room_number`, `room_type`) VALUES (1,1,'R301','Double');
INSERT INTO `room` (`room_id`, `ward_id`, `room_number`, `room_type`) VALUES (2,1,'R302','Single');
INSERT INTO `room` (`room_id`, `ward_id`, `room_number`, `room_type`) VALUES (3,2,'R201','Double');

-- bed
INSERT INTO `bed` (`bed_id`, `room_id`, `bed_number`, `bed_status`) VALUES (1,1,'B1','AVAILABLE');
INSERT INTO `bed` (`bed_id`, `room_id`, `bed_number`, `bed_status`) VALUES (2,1,'B2','AVAILABLE');
INSERT INTO `bed` (`bed_id`, `room_id`, `bed_number`, `bed_status`) VALUES (3,2,'B1','MAINTENANCE');
INSERT INTO `bed` (`bed_id`, `room_id`, `bed_number`, `bed_status`) VALUES (4,3,'B1','OCCUPIED');

-- employee
INSERT INTO `employee` (`employee_id`, `employee_no`, `first_name`, `last_name`, `date_of_birth`, `gender_id`, `professional_role_id`, `phone`, `email`, `hire_date`, `employee_status`, `is_active`, `created_at`, `updated_at`) VALUES (1,'E001','Nimal','Perera','1975-03-14',2,30,'+94-77-1000001','nimal.perera@demo-hospital.example','2008-02-01','ACTIVE',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `employee` (`employee_id`, `employee_no`, `first_name`, `last_name`, `date_of_birth`, `gender_id`, `professional_role_id`, `phone`, `email`, `hire_date`, `employee_status`, `is_active`, `created_at`, `updated_at`) VALUES (2,'E002','Sanduni','Fernando','1983-07-02',1,30,'+94-77-1000002','sanduni.fernando@demo-hospital.example','2012-05-15','ACTIVE',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `employee` (`employee_id`, `employee_no`, `first_name`, `last_name`, `date_of_birth`, `gender_id`, `professional_role_id`, `phone`, `email`, `hire_date`, `employee_status`, `is_active`, `created_at`, `updated_at`) VALUES (3,'E003','Kasun','Wijesinghe','1978-11-20',2,30,'+94-77-1000003','kasun.wijesinghe@demo-hospital.example','2010-09-01','ACTIVE',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `employee` (`employee_id`, `employee_no`, `first_name`, `last_name`, `date_of_birth`, `gender_id`, `professional_role_id`, `phone`, `email`, `hire_date`, `employee_status`, `is_active`, `created_at`, `updated_at`) VALUES (4,'E004','Amaya','Silva','1990-01-09',1,31,'+94-77-1000004','amaya.silva@demo-hospital.example','2016-03-01','ACTIVE',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `employee` (`employee_id`, `employee_no`, `first_name`, `last_name`, `date_of_birth`, `gender_id`, `professional_role_id`, `phone`, `email`, `hire_date`, `employee_status`, `is_active`, `created_at`, `updated_at`) VALUES (5,'E005','Ruwan','Jayasinghe','1988-06-25',2,31,'+94-77-1000005','ruwan.jayasinghe@demo-hospital.example','2015-08-10','ACTIVE',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `employee` (`employee_id`, `employee_no`, `first_name`, `last_name`, `date_of_birth`, `gender_id`, `professional_role_id`, `phone`, `email`, `hire_date`, `employee_status`, `is_active`, `created_at`, `updated_at`) VALUES (6,'E006','Dilini','Rathnayake','1986-04-30',1,32,'+94-77-1000006','dilini.rathnayake@demo-hospital.example','2014-01-20','ACTIVE',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `employee` (`employee_id`, `employee_no`, `first_name`, `last_name`, `date_of_birth`, `gender_id`, `professional_role_id`, `phone`, `email`, `hire_date`, `employee_status`, `is_active`, `created_at`, `updated_at`) VALUES (7,'E007','Chamara','Bandara','1991-10-12',2,33,'+94-77-1000007','chamara.bandara@demo-hospital.example','2017-06-05','ACTIVE',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `employee` (`employee_id`, `employee_no`, `first_name`, `last_name`, `date_of_birth`, `gender_id`, `professional_role_id`, `phone`, `email`, `hire_date`, `employee_status`, `is_active`, `created_at`, `updated_at`) VALUES (8,'E008','Pasan','Herath','1972-12-05',2,30,'+94-77-1000008','pasan.herath@demo-hospital.example','2006-04-01','ACTIVE',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `employee` (`employee_id`, `employee_no`, `first_name`, `last_name`, `date_of_birth`, `gender_id`, `professional_role_id`, `phone`, `email`, `hire_date`, `employee_status`, `is_active`, `created_at`, `updated_at`) VALUES (9,'E009','Ishara','Dissanayake','1994-02-18',1,35,'+94-77-1000009','ishara.dissanayake@demo-hospital.example','2019-07-01','ACTIVE',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `employee` (`employee_id`, `employee_no`, `first_name`, `last_name`, `date_of_birth`, `gender_id`, `professional_role_id`, `phone`, `email`, `hire_date`, `employee_status`, `is_active`, `created_at`, `updated_at`) VALUES (10,'E010','Lakmal','Rodrigo','1984-09-09',2,36,'+94-77-1000010','lakmal.rodrigo@demo-hospital.example','2013-11-11','ACTIVE',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `employee` (`employee_id`, `employee_no`, `first_name`, `last_name`, `date_of_birth`, `gender_id`, `professional_role_id`, `phone`, `email`, `hire_date`, `employee_status`, `is_active`, `created_at`, `updated_at`) VALUES (11,'E011','Hashini','Karunaratne','1980-05-27',1,37,'+94-77-1000011','hashini.karunaratne@demo-hospital.example','2009-01-12','ACTIVE',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `employee` (`employee_id`, `employee_no`, `first_name`, `last_name`, `date_of_birth`, `gender_id`, `professional_role_id`, `phone`, `email`, `hire_date`, `employee_status`, `is_active`, `created_at`, `updated_at`) VALUES (12,'E012','Thilina','Senanayake','1992-08-03',2,34,'+94-77-1000012','thilina.senanayake@demo-hospital.example','2018-02-19','ACTIVE',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');

-- clinician
INSERT INTO `clinician` (`clinician_id`, `employee_id`, `speciality_id`, `professional_role_id`, `registration_no`) VALUES (1,1,1,30,'SLMC-10001');
INSERT INTO `clinician` (`clinician_id`, `employee_id`, `speciality_id`, `professional_role_id`, `registration_no`) VALUES (2,2,2,30,'SLMC-10002');
INSERT INTO `clinician` (`clinician_id`, `employee_id`, `speciality_id`, `professional_role_id`, `registration_no`) VALUES (3,3,3,30,'SLMC-10003');
INSERT INTO `clinician` (`clinician_id`, `employee_id`, `speciality_id`, `professional_role_id`, `registration_no`) VALUES (4,8,4,30,'SLMC-10008');
INSERT INTO `clinician` (`clinician_id`, `employee_id`, `speciality_id`, `professional_role_id`, `registration_no`) VALUES (5,4,NULL,31,'SLNC-20004');
INSERT INTO `clinician` (`clinician_id`, `employee_id`, `speciality_id`, `professional_role_id`, `registration_no`) VALUES (6,5,NULL,31,'SLNC-20005');

-- employee_department
INSERT INTO `employee_department` (`employee_id`, `department_id`, `is_primary`, `assigned_from`, `assigned_to`) VALUES (1,1,1,'2008-02-01',NULL);
INSERT INTO `employee_department` (`employee_id`, `department_id`, `is_primary`, `assigned_from`, `assigned_to`) VALUES (2,2,1,'2012-05-15',NULL);
INSERT INTO `employee_department` (`employee_id`, `department_id`, `is_primary`, `assigned_from`, `assigned_to`) VALUES (3,3,1,'2010-09-01',NULL);
INSERT INTO `employee_department` (`employee_id`, `department_id`, `is_primary`, `assigned_from`, `assigned_to`) VALUES (4,3,0,'2025-01-01','2025-12-31');
INSERT INTO `employee_department` (`employee_id`, `department_id`, `is_primary`, `assigned_from`, `assigned_to`) VALUES (4,7,1,'2016-03-01',NULL);
INSERT INTO `employee_department` (`employee_id`, `department_id`, `is_primary`, `assigned_from`, `assigned_to`) VALUES (5,7,1,'2015-08-10',NULL);
INSERT INTO `employee_department` (`employee_id`, `department_id`, `is_primary`, `assigned_from`, `assigned_to`) VALUES (6,6,1,'2014-01-20',NULL);
INSERT INTO `employee_department` (`employee_id`, `department_id`, `is_primary`, `assigned_from`, `assigned_to`) VALUES (7,5,1,'2017-06-05',NULL);
INSERT INTO `employee_department` (`employee_id`, `department_id`, `is_primary`, `assigned_from`, `assigned_to`) VALUES (8,4,1,'2006-04-01',NULL);
INSERT INTO `employee_department` (`employee_id`, `department_id`, `is_primary`, `assigned_from`, `assigned_to`) VALUES (9,8,1,'2019-07-01',NULL);
INSERT INTO `employee_department` (`employee_id`, `department_id`, `is_primary`, `assigned_from`, `assigned_to`) VALUES (10,8,1,'2013-11-11',NULL);
INSERT INTO `employee_department` (`employee_id`, `department_id`, `is_primary`, `assigned_from`, `assigned_to`) VALUES (11,8,1,'2009-01-12',NULL);
INSERT INTO `employee_department` (`employee_id`, `department_id`, `is_primary`, `assigned_from`, `assigned_to`) VALUES (12,4,1,'2018-02-19',NULL);

-- staff_schedule
INSERT INTO `staff_schedule` (`schedule_id`, `employee_id`, `service_location_id`, `shift_start`, `shift_end`, `schedule_status`) VALUES (1,1,1,'2026-12-07 08:30:00','2026-12-07 13:00:00','CONFIRMED');
INSERT INTO `staff_schedule` (`schedule_id`, `employee_id`, `service_location_id`, `shift_start`, `shift_end`, `schedule_status`) VALUES (2,2,2,'2026-12-07 07:00:00','2026-12-07 19:00:00','CONFIRMED');
INSERT INTO `staff_schedule` (`schedule_id`, `employee_id`, `service_location_id`, `shift_start`, `shift_end`, `schedule_status`) VALUES (3,4,3,'2026-12-07 07:00:00','2026-12-07 15:00:00','PLANNED');
INSERT INTO `staff_schedule` (`schedule_id`, `employee_id`, `service_location_id`, `shift_start`, `shift_end`, `schedule_status`) VALUES (4,5,2,'2026-12-07 19:00:00','2026-12-08 07:00:00','PLANNED');
INSERT INTO `staff_schedule` (`schedule_id`, `employee_id`, `service_location_id`, `shift_start`, `shift_end`, `schedule_status`) VALUES (5,7,6,'2026-12-07 08:00:00','2026-12-07 16:00:00','CONFIRMED');
INSERT INTO `staff_schedule` (`schedule_id`, `employee_id`, `service_location_id`, `shift_start`, `shift_end`, `schedule_status`) VALUES (6,4,3,'2026-11-28 07:00:00','2026-11-28 15:00:00','COMPLETED');

-- user_account
INSERT INTO `user_account` (`user_id`, `employee_id`, `username`, `password_hash`, `account_status`, `last_login`, `is_active`, `created_at`, `updated_at`) VALUES (1,1,'nperera','$2b$12$DEMOPLACEHOLDERHASHnotrealAAAAAAAAAAAAAAAAAAAAAAAAAAAAA','ACTIVE','2026-12-04 08:35:00',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `user_account` (`user_id`, `employee_id`, `username`, `password_hash`, `account_status`, `last_login`, `is_active`, `created_at`, `updated_at`) VALUES (2,2,'sfernando','$2b$12$DEMOPLACEHOLDERHASHnotrealBBBBBBBBBBBBBBBBBBBBBBBBBBBBB','ACTIVE','2026-12-04 07:05:00',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `user_account` (`user_id`, `employee_id`, `username`, `password_hash`, `account_status`, `last_login`, `is_active`, `created_at`, `updated_at`) VALUES (3,3,'kwijesinghe','$2b$12$DEMOPLACEHOLDERHASHnotrealCCCCCCCCCCCCCCCCCCCCCCCCCCCCC','ACTIVE','2026-12-03 09:10:00',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `user_account` (`user_id`, `employee_id`, `username`, `password_hash`, `account_status`, `last_login`, `is_active`, `created_at`, `updated_at`) VALUES (4,4,'asilva','$2b$12$DEMOPLACEHOLDERHASHnotrealDDDDDDDDDDDDDDDDDDDDDDDDDDDDD','ACTIVE','2026-12-04 07:00:00',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `user_account` (`user_id`, `employee_id`, `username`, `password_hash`, `account_status`, `last_login`, `is_active`, `created_at`, `updated_at`) VALUES (5,5,'rjayasinghe','$2b$12$DEMOPLACEHOLDERHASHnotrealEEEEEEEEEEEEEEEEEEEEEEEEEEEEE','ACTIVE','2026-12-03 19:02:00',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `user_account` (`user_id`, `employee_id`, `username`, `password_hash`, `account_status`, `last_login`, `is_active`, `created_at`, `updated_at`) VALUES (6,6,'drathnayake','$2b$12$DEMOPLACEHOLDERHASHnotrealFFFFFFFFFFFFFFFFFFFFFFFFFFFFF','ACTIVE','2026-12-04 08:00:00',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `user_account` (`user_id`, `employee_id`, `username`, `password_hash`, `account_status`, `last_login`, `is_active`, `created_at`, `updated_at`) VALUES (7,7,'cbandara','$2b$12$DEMOPLACEHOLDERHASHnotrealGGGGGGGGGGGGGGGGGGGGGGGGGGGGG','ACTIVE','2026-12-04 08:05:00',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `user_account` (`user_id`, `employee_id`, `username`, `password_hash`, `account_status`, `last_login`, `is_active`, `created_at`, `updated_at`) VALUES (8,8,'pherath','$2b$12$DEMOPLACEHOLDERHASHnotrealHHHHHHHHHHHHHHHHHHHHHHHHHHHHH','ACTIVE','2026-12-02 10:00:00',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `user_account` (`user_id`, `employee_id`, `username`, `password_hash`, `account_status`, `last_login`, `is_active`, `created_at`, `updated_at`) VALUES (9,9,'idissanayake','$2b$12$DEMOPLACEHOLDERHASHnotrealIIIIIIIIIIIIIIIIIIIIIIIIIIIII','ACTIVE','2026-12-04 08:15:00',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `user_account` (`user_id`, `employee_id`, `username`, `password_hash`, `account_status`, `last_login`, `is_active`, `created_at`, `updated_at`) VALUES (10,10,'lrodrigo','$2b$12$DEMOPLACEHOLDERHASHnotrealJJJJJJJJJJJJJJJJJJJJJJJJJJJJJ','ACTIVE','2026-12-04 08:45:00',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');
INSERT INTO `user_account` (`user_id`, `employee_id`, `username`, `password_hash`, `account_status`, `last_login`, `is_active`, `created_at`, `updated_at`) VALUES (11,11,'hkarunaratne','$2b$12$DEMOPLACEHOLDERHASHnotrealKKKKKKKKKKKKKKKKKKKKKKKKKKKKK','ACTIVE','2026-12-04 09:00:00',1,'2026-12-06 12:04:15','2026-12-06 12:04:15');

-- access_role
INSERT INTO `access_role` (`role_id`, `role_name`, `description`) VALUES (1,'Doctor','Clinical read/write and ordering');
INSERT INTO `access_role` (`role_id`, `role_name`, `description`) VALUES (2,'Nurse','Observations, nursing care, administration');
INSERT INTO `access_role` (`role_id`, `role_name`, `description`) VALUES (3,'Pharmacist','Dispensing');
INSERT INTO `access_role` (`role_id`, `role_name`, `description`) VALUES (4,'Lab Technician','Specimens and results');
INSERT INTO `access_role` (`role_id`, `role_name`, `description`) VALUES (5,'Billing','Invoices and payments');
INSERT INTO `access_role` (`role_id`, `role_name`, `description`) VALUES (6,'Receptionist','Registration and appointments');
INSERT INTO `access_role` (`role_id`, `role_name`, `description`) VALUES (7,'Administrator','User and configuration management');

-- permission
INSERT INTO `permission` (`permission_id`, `permission_code`, `description`) VALUES (1,'PATIENT_READ','View patient record');
INSERT INTO `permission` (`permission_id`, `permission_code`, `description`) VALUES (2,'PATIENT_WRITE','Create/update patient record');
INSERT INTO `permission` (`permission_id`, `permission_code`, `description`) VALUES (3,'ORDER_CREATE','Create clinical orders');
INSERT INTO `permission` (`permission_id`, `permission_code`, `description`) VALUES (4,'RESULT_VERIFY','Verify lab results');
INSERT INTO `permission` (`permission_id`, `permission_code`, `description`) VALUES (5,'DISPENSE','Dispense medication');
INSERT INTO `permission` (`permission_id`, `permission_code`, `description`) VALUES (6,'INVOICE_MANAGE','Create invoices and payments');
INSERT INTO `permission` (`permission_id`, `permission_code`, `description`) VALUES (7,'AUDIT_READ','Read audit logs');
INSERT INTO `permission` (`permission_id`, `permission_code`, `description`) VALUES (8,'USER_ADMIN','Manage user accounts');

-- user_role
INSERT INTO `user_role` (`user_id`, `role_id`, `assigned_at`) VALUES (1,1,'2026-12-06 12:04:15');
INSERT INTO `user_role` (`user_id`, `role_id`, `assigned_at`) VALUES (2,1,'2026-12-06 12:04:15');
INSERT INTO `user_role` (`user_id`, `role_id`, `assigned_at`) VALUES (3,1,'2026-12-06 12:04:15');
INSERT INTO `user_role` (`user_id`, `role_id`, `assigned_at`) VALUES (4,2,'2026-12-06 12:04:15');
INSERT INTO `user_role` (`user_id`, `role_id`, `assigned_at`) VALUES (5,2,'2026-12-06 12:04:15');
INSERT INTO `user_role` (`user_id`, `role_id`, `assigned_at`) VALUES (6,3,'2026-12-06 12:04:15');
INSERT INTO `user_role` (`user_id`, `role_id`, `assigned_at`) VALUES (7,4,'2026-12-06 12:04:15');
INSERT INTO `user_role` (`user_id`, `role_id`, `assigned_at`) VALUES (8,1,'2026-12-06 12:04:15');
INSERT INTO `user_role` (`user_id`, `role_id`, `assigned_at`) VALUES (9,6,'2026-12-06 12:04:15');
INSERT INTO `user_role` (`user_id`, `role_id`, `assigned_at`) VALUES (10,5,'2026-12-06 12:04:15');
INSERT INTO `user_role` (`user_id`, `role_id`, `assigned_at`) VALUES (11,7,'2026-12-06 12:04:15');

-- role_permission
INSERT INTO `role_permission` (`role_id`, `permission_id`) VALUES (1,1);
INSERT INTO `role_permission` (`role_id`, `permission_id`) VALUES (1,2);
INSERT INTO `role_permission` (`role_id`, `permission_id`) VALUES (1,3);
INSERT INTO `role_permission` (`role_id`, `permission_id`) VALUES (1,4);
INSERT INTO `role_permission` (`role_id`, `permission_id`) VALUES (2,1);
INSERT INTO `role_permission` (`role_id`, `permission_id`) VALUES (2,2);
INSERT INTO `role_permission` (`role_id`, `permission_id`) VALUES (3,1);
INSERT INTO `role_permission` (`role_id`, `permission_id`) VALUES (3,5);
INSERT INTO `role_permission` (`role_id`, `permission_id`) VALUES (4,1);
INSERT INTO `role_permission` (`role_id`, `permission_id`) VALUES (4,4);
INSERT INTO `role_permission` (`role_id`, `permission_id`) VALUES (5,1);
INSERT INTO `role_permission` (`role_id`, `permission_id`) VALUES (5,6);
INSERT INTO `role_permission` (`role_id`, `permission_id`) VALUES (6,1);
INSERT INTO `role_permission` (`role_id`, `permission_id`) VALUES (6,2);
INSERT INTO `role_permission` (`role_id`, `permission_id`) VALUES (7,7);
INSERT INTO `role_permission` (`role_id`, `permission_id`) VALUES (7,8);

