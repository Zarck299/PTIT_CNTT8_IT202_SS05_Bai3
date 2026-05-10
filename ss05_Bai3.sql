create database ss05_db;
use ss05_db;
-- Phần phân tích:
/*
	-Input: Sử dụng các cột driver_id, driver_name, status, trust_score và distance_km để lọc
	-Output: Kết quả trả về bao gồm:id của tài xế, tên tài xế, trạng thái hoạt động, điểm tín nhiệm của tài xế và khoảng cách
     từ chỗ khách hàng đến tài xế
*/
create table Drivers(
	driver_id int primary key auto_increment,
    driver_name varchar(100) not null,
    status enum('active', 'inactive') not null,
    trust_score int not null default 0 check(trust_score between 0 and 100),
    distance_km decimal(5,2) not null default 0.00
);
select driver_id, driver_name, status, trust_score, distance_km 
from Drivers 
where status = 'active' and trust_score >= 80 
order by distance_km ASC, trust_score DESC;