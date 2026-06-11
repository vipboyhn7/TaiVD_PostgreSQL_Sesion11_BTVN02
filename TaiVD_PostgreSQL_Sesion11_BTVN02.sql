create database session11;

create schema btvn02;

set search_path to btvn02;

create table accounts
(
    account_id serial primary key,
    owner_name varchar(100),
    balance    numeric(10, 2)
);

insert into accounts (owner_name, balance)
values ('A', 500.00),
       ('B', 300.00);


--1. Thực hiện giao dịch chuyển tiền hợp lệ
--a. Dùng BEGIN; để bắt đầu transaction
--b. Cập nhật giảm số dư của A, tăng số dư của B
--c. Dùng COMMIT; để hoàn tất
begin;
update accounts
set balance = balance - 200
where account_id = 1;

update accounts
set balance = balance + 200
where account_id = 2;

commit;

--d. Kiểm tra số dư mới của cả hai tài khoản
select *
from accounts;

--2. Thử mô phỏng lỗi và Rollback
--a. Lặp lại quy trình trên, nhưng cố ý nhập sai account_id của người nhận
--b. Gọi ROLLBACK; khi xảy ra lỗi
begin;
update accounts
set balance = balance - 200
where account_id = 1;

update accounts
set balance = balance + 200
where account_id = 4;

rollback ;

--c. Kiểm tra lại số dư, đảm bảo không có thay đổi
select *
from accounts;