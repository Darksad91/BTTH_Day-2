create database book_worm;

use book_worm;

create table authors(
	author_id int unsigned primary key auto_increment,
    full_name char(50) not null,
    birth_year year,
    nationality varchar(100) default null
);

create table books (
	book_id int unsigned primary key auto_increment,
    book_name varchar(100) not null unique,
    category varchar(100) null,
    author_id int unsigned not null,
    price decimal(18,4) not null default 0 check (price >= 0),
    publish_year year,
    foreign key (author_id) references authors(author_id)
    on delete cascade 
);

create table customers (
	customer_id int unsigned primary key auto_increment,
    full_name char(50) not null,
    email char(50) not null unique,
    phone char(25) not null unique,
    registration_date datetime default current_timestamp
);
USE book_worm;

INSERT INTO authors (full_name, birth_year, nationality) VALUES ('Nguyen Nhat Anh', 1955, 'Vietnam');
INSERT INTO authors (full_name, birth_year, nationality) VALUES ('Agatha Christie', 1890, 'UK');
INSERT INTO authors (full_name, birth_year, nationality) VALUES ('Dale Carnegie', 1888, 'USA');

INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES ('Toi thay hoa vang tren co xanh', 'Van hoc', 1, 120000, 2010);
INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES ('Cho toi xin mot ve di tuoi tho', 'Van hoc', 1, 100000, 2008);
INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES ('Mat biec', 'Van hoc', 1, 110000, 1990);
INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES ('An mang tren chuyen tau', 'Trinh tham', 2, 150000, 1934);
INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES ('Muoi nguoi da den', 'Trinh tham', 2, 145000, 1939);
INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES ('Dac Nhan Tam', 'Ky nang', 3, 90000, 1936);
INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES ('Quang ganh lo di va vui song', 'Ky nang', 3, 85000, 1944);
INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES ('Phat trien ky nang lanh dao', 'Ky nang', 3, 95000, 1993);

INSERT INTO customers (full_name, email, phone) VALUES ('Nguyen Van A', 'khachhang1@gmail.com', '0901234567');
INSERT INTO customers (full_name, email, phone) VALUES ('Tran Thi B', 'khachhang2@gmail.com', '0901234568');
INSERT INTO customers (full_name, email, phone) VALUES ('Le Van C', 'khachhang3@gmail.com', '0901234569');
INSERT INTO customers (full_name, email, phone) VALUES ('Hoang Thi D', 'khachhang4@gmail.com', '0901234570');
INSERT INTO customers (full_name, email, phone) VALUES ('Vu Van E', 'khachhang5@gmail.com', '0901234571');

INSERT INTO customers (full_name, email, phone) VALUES ('Khach Hang Test', 'khachhang1@gmail.com', '0988888888');
select * from authors;
select * from books;
select * from customers;