create table accounts (
	account_id serial primary key,
	owner_name varchar(100),
	balance numeric(10,2)
);

insert into accounts (owner_name, balance) values
('A', 500.00), ('B', 300.00);

-- Thực hiện giao dịch chuyển tiền hợp lệ
begin;
	-- Giảm số dư của A
	update accounts set balance = balance - 100.00 where account_id = 1;
	-- Tăng số dư của B
	update accounts set balance = balance + 100.00 where account_id = 2;
	-- Nếu không có lỗi
	commit;
	-- Kiểm tra số dư mới của 2 tài khoản
	select * from accounts;

-- Thử mô phỏng lỗi và Rollback
begin;
	-- Lặp lại quy trình trên, nhưng cố ý nhập sai account_id người nhận
	-- Giảm số dư của A
	update accounts set balance = balance - 100.00 where account_id = 1;
	-- Tăng số dư của B
	update accounts set balance = balance + 100.00 where account_id = 3;
	-- Nếu có lỗi
	rollback;
	-- Kiểm tra số dư mới của 2 tài khoản
	select * from accounts;