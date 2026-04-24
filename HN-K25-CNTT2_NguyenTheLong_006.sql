create database library_management;
use library_management;

-- create table
CREATE TABLE Users (
    user_id VARCHAR(5) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE Categories (
    category_id VARCHAR(5) PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Book (
    book_id VARCHAR(5) PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    category_id VARCHAR(5) NOT NULL,
    FOREIGN KEY (category_id)
        REFERENCES Categories (category_id),
    price DECIMAL(10 , 2 ) NOT NULL,
    stock INT NOT NULL
);

CREATE TABLE Borrows (
    borrow_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id VARCHAR(5) NOT NULL,
    book_id VARCHAR(5) NOT NULL,
    status VARCHAR(20) CHECK (status IN ('Borrowing' , 'Returned', 'Lost')),
    borrow_date DATE
);

-- Add data
insert into Users(user_id, full_name, email, phone) values
('U01', 'Nguyễn Văn An', 'a@m.com', '0912345678'),
('U02', 'Trần Thị Bích', 'b@m.com', '0923456789'),
('U03', 'Lê Hoàng Minh', 'mi@m.com', '0934567890'),
('U04', 'Phạm Thu Hà', 'h@m.com', '0945678901'),
('U05', 'Võ Quốc Huy', 'hu@m.com', '0956789012');

insert into Categories(category_id, category_name) values
('C01', 'IT'),
('C02', 'Literature'),
('C03', 'Science'),
('C04', 'History');

insert into Book(book_id, title, category_id, price, stock) values
('B01', 'Clean Code', 'C01', 250000, 10),
('B02', 'Design Pattern', 'C01', 300000, 5),
('B03', 'Tat Den', 'C02', 50000, 20),
('B04', 'Universe', 'C03', 150000, 8),
('B05', 'Sapiens', 'C04', 200000, 15);

insert into Borrows(user_id, book_id, borrow_date, status) values
('U01', 'B01', '2025-10-01', 'Borrowing'),
('U02', 'B03', '2025-10-02', 'Returned'),
('U01', 'B02', '2025-10-03','Returned'),
('U04', 'B05', '2025-10-04', 'Lost'),
('U05', 'B01', '2025-10-05', 'Borrowing');

-- 3
update Book
set stock = stock + 10, price = price * 1.05
where title = 'sapiens';

-- 4
update Users
set phone = '0999999999'
where user_id = 'U03';

-- 5
delete from Borrows
where status = 'Returned' and borrow_date < '2025-10-03';

-- 6
select book_id, title, price
from book
where (price between 100000 and 250000) and stock > 0;

-- 7
select full_name, email
from Users
where full_name like 'Nguyễn%';

-- 8
select borrow_id, user_id, borrow_date
from Borrows
order by borrow_date DESC;

-- 9
select book_id, title, price
from book
order by price desc
limit 3;


-- 10
select title, stock
from Book
limit 2 offset 2;

-- 11
select bo.borrow_id, u.full_name, b.title
from Borrows bo
join Users u on bo.user_id = u.user_id
join Book b on b.book_id = bo.book_id;


-- 12
select category_id, category_name
from Categories
where  not exists (
	select category_id from Book
);

-- 13
select status, count(borrow_id) as Total_Borrows
from Borrows 
group by status;


-- 14
select u.full_name
from Users u
join borrows bo on u.user_id = bo.user_id
group by bo.user_id
having count(*) >= 2;

-- 15
select book_id, title, price
from Book
where price < (
	select avg(price) from Book
);

-- 16
select full_name, phone
from Users
where user_id IN (
	select user_id
    from Borrows
    where book_id IN (
		select book_id
        from Book
        where title = 'Clean Code'
    )
);