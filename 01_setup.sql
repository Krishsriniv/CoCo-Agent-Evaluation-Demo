-- Setup for the Returns Desk agent demo
CREATE DATABASE IF NOT EXISTS RETURNS_DESK_DB;
CREATE SCHEMA IF NOT EXISTS RETURNS_DESK_DB.DEMO;
USE SCHEMA RETURNS_DESK_DB.DEMO;

CREATE OR REPLACE TABLE ORDERS (
  ORDER_ID NUMBER, ORDER_DATE DATE, CATEGORY VARCHAR, PRODUCT_NAME VARCHAR,
  AMOUNT NUMBER(10,2), STATUS VARCHAR, RETURN_DATE DATE);
INSERT INTO ORDERS VALUES
(1001,'2026-01-30','Apparel','Rain Jacket',70,'Delivered',NULL),
(1002,'2026-01-28','Electronics','Wireless Earbuds',59,'Delivered',NULL),
(1003,'2026-01-07','Home','Coffee Maker',65,'Returned','2026-01-23'),
(1004,'2026-01-10','Electronics','Smart Watch',129,'Delivered',NULL),
(1005,'2026-03-06','Electronics','Wireless Earbuds',59,'Returned','2026-03-29'),
(1006,'2026-02-10','Home','Table Lamp',35,'Delivered',NULL),
(1007,'2026-01-07','Electronics','Smart Watch',129,'Delivered',NULL),
(1008,'2026-01-31','Electronics','Bluetooth Speaker',45,'Returned','2026-02-06'),
(1009,'2026-02-09','Home','Bed Sheet Set',40,'Delivered',NULL),
(1010,'2026-02-11','Electronics','Wireless Earbuds',59,'Delivered',NULL),
(1011,'2026-01-11','Electronics','Bluetooth Speaker',45,'Delivered',NULL),
(1012,'2026-02-13','Electronics','Wireless Earbuds',59,'Returned','2026-03-09'),
(1013,'2026-02-23','Home','Kitchen Knife Set',55,'Returned','2026-03-16'),
(1014,'2026-01-24','Apparel','Cotton T-Shirt',22,'Returned','2026-02-01'),
(1015,'2026-01-10','Home','Coffee Maker',65,'Delivered',NULL),
(1016,'2026-03-02','Home','Kitchen Knife Set',55,'Returned','2026-03-19'),
(1017,'2026-01-12','Apparel','Running Shoes',85,'Delivered',NULL),
(1018,'2026-01-14','Electronics','Bluetooth Speaker',45,'Delivered',NULL),
(1019,'2026-02-16','Apparel','Running Shoes',85,'Returned','2026-03-08'),
(1020,'2026-01-26','Home','Bed Sheet Set',40,'Delivered',NULL),
(1021,'2026-02-11','Home','Kitchen Knife Set',55,'Delivered',NULL),
(1022,'2026-03-06','Electronics','Wireless Earbuds',59,'Returned','2026-03-31'),
(1023,'2026-01-08','Home','Table Lamp',35,'Delivered',NULL),
(1024,'2026-01-23','Apparel','Denim Jeans',48,'Delivered',NULL),
(1025,'2026-01-06','Home','Bed Sheet Set',40,'Delivered',NULL),
(1026,'2026-02-13','Apparel','Rain Jacket',70,'Returned','2026-02-17'),
(1027,'2026-01-13','Electronics','Bluetooth Speaker',45,'Delivered',NULL),
(1028,'2026-03-04','Apparel','Denim Jeans',48,'Delivered',NULL),
(1029,'2026-02-02','Electronics','Smart Watch',129,'Delivered',NULL),
(1030,'2026-02-26','Apparel','Rain Jacket',70,'Delivered',NULL),
(1031,'2026-02-19','Home','Bed Sheet Set',40,'Delivered',NULL),
(1032,'2026-01-19','Apparel','Denim Jeans',48,'Returned','2026-01-27'),
(1033,'2026-02-16','Electronics','Smart Watch',129,'Returned','2026-03-06'),
(1034,'2026-01-21','Home','Coffee Maker',65,'Returned','2026-01-28'),
(1035,'2026-02-13','Apparel','Cotton T-Shirt',22,'Delivered',NULL),
(1036,'2026-02-03','Electronics','Wireless Earbuds',59,'Delivered',NULL),
(1037,'2026-01-30','Home','Kitchen Knife Set',55,'Delivered',NULL),
(1038,'2026-02-14','Electronics','Phone Charger',19,'Delivered',NULL),
(1039,'2026-01-18','Electronics','Wireless Earbuds',59,'Delivered',NULL),
(1040,'2026-02-12','Electronics','Bluetooth Speaker',45,'Returned','2026-02-15');
