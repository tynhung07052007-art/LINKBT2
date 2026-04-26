CREATE DATABASE dtb_managementBookworm; -- Khởi tạo nơi quản lý dữ liệu management
USE dtb_managementBookworm; -- Lệnh USE cho phép truy cập vào nơi quản lý và sử dụng management 
CREATE TABLE authors( -- authors is an entity, therefore it is mandatory to create a table for authors. 
	author_id INT PRIMARY KEY AUTO_INCREMENT, -- author_id is the primary key with the data type of integer, and the ID can auto-increment.
    full_name VARCHAR(200) NOT NULL, -- full_name is the full name with the data type VARCHAR, a character limit of 200, and it cannot be left empty.
    birth_day INT CHECK(birth_day > 0) NOT NULL, -- birth_day is the date of birth with the data type integer, 
    -- so INT should be used. A CHECK constraint must be applied to ensure that when entering data, 
    -- birth_day must be greater than 0 and it cannot be left empty.
    nationality VARCHAR(100) -- "Nationality should reasonably use the VARCHAR data type, 
    -- since it represents the place of origin.
);
CREATE TABLE books( -- Create a table named 'books'
	book_id INT PRIMARY KEY AUTO_INCREMENT,  -- book_id is the primary key, an integer that automatically increments for each new book
    book_name VARCHAR(200) NOT NULL,  -- book_name stores the title of the book, up to 200 characters, and cannot be empty
    category VARCHAR(200), -- category stores the genre or type of the book, up to 200 characters, optional
    author_id INT NOT NULL,  -- author_id is an integer that references the author of the book, cannot be empty
    price DECIMAL (10,2) NOT NULL DEFAULT 0 CHECK (price >= 0),
    -- price stores the book’s price with two decimal places, cannot be empty,
    -- defaults to 0, and must always be greater than or equal to 0
    publish_year DATE NOT NULL,
     -- publish_year stores the publication date of the book, must not be empty.
    CONSTRAINT fk_author FOREIGN KEY (author_id) REFERENCES authors(author_id) 
	-- Define a foreign key constraint: author_id in books must match an author_id in authors.
);
CREATE TABLE customers (     -- Create a table named customers.
    customer_id INT PRIMARY KEY AUTO_INCREMENT, 
    -- customer_id is the primary key, an integer that automatically increments for each new customer.
    full_name VARCHAR(200) NOT NULL, -- full_name stores the customer's name, up to 200 characters, and cannot be empty.        
    email VARCHAR(100) NOT NULL UNIQUE, -- email stores the customer's email address, up to 100 characters, must be unique and cannot be empty.      
    phone VARCHAR(20) NOT NULL UNIQUE, -- phone stores the customer's phone number, up to 20 characters, must be unique and cannot be empty.          
    registration_date DATE NOT NULL DEFAULT (CURRENT_DATE) 
    -- 'registration_date' stores the date the customer registered,
    -- cannot be empty, and defaults to the current date if not provided.
);
-- add 3 authors in the table
INSERT INTO authors (full_name, birth_day, nationality)
-- Insert new records into the 'authors' table, specifying the columns: full_name, birth_day, nationality
VALUES 
('Nguyễn Nhật Ánh', '1955-05-07', 'Việt Nam'), -- First record: full_name = Nguyễn Nhật Ánh, birth_day = May 7, 1955, nationality = Vietnam.
('Arthur Conan Doyle', '1859-05-22', 'Anh'),-- Second record: full_name = Arthur Conan Doyle, birth_day = May 22, 1859, nationality = England.
('Dale Carnegie', '1888-11-24', 'Mỹ');-- Third record: full_name = Dale Carnegie, birth_day = November 24, 1888, nationality = USA.

INSERT INTO books (book_name, category, author_id, price, publish_year)
-- Insert new records into the 'books' table, specifying the columns: book_name, category, author_id, price, publish_year.
VALUES
('Cho tôi xin một vé đi tuổi thơ', 'Văn học', 1, 50000, 2008),
-- First record: book_name = "Cho tôi xin một vé đi tuổi thơ", category = Literature, author_id = 1 (Nguyễn Nhật Ánh),
-- price = 50,000, publish_year = 2008
('Mắt biếc', 'Văn học', 1, 60000, 1990),
-- Second record: book_name = "Mắt biếc", category = Literature, author_id = 1 (Nguyễn Nhật Ánh),
-- price = 60,000, publish_year = 1990
('Sherlock Holmes: A Study in Scarlet', 'Trinh thám', 2, 120000, 1887),
-- Third record: book_name = "Sherlock Holmes: A Study in Scarlet", category = Detective, author_id = 2 (Arthur Conan Doyle),
-- price = 120,000, publish_year = 1887
('Sherlock Holmes: The Sign of Four', 'Trinh thám', 2, 130000, 1890),
('Sherlock Holmes: The Hound of the Baskervilles', 'Trinh thám', 2, 150000, 1902),
('Đắc nhân tâm', 'Kỹ năng', 3, 80000, 1936),
('How to Stop Worrying and Start Living', 'Kỹ năng', 3, 90000, 1948),
('The Quick and Easy Way to Effective Speaking', 'Kỹ năng', 3, 95000, 1962);

-- add 5 customers in the table 
INSERT INTO customers (full_name, email, phone)
VALUES
('Trần Văn A', 'vana@example.com', '0901234567'),
('Nguyễn Thị B', 'thib@example.com', '0902345678'),
('Lê Văn C', 'vanc@example.com', '0903456789'),
('Phạm Thị D', 'thid@example.com', '0904567890'),
('Hoàng Văn E', 'vane@example.com', '0905678901');

-- Try to add a new customer with an email that already exists
INSERT INTO customers (full_name, email, phone)
VALUES
('Nguyễn Văn F', 'vana@example.com', '0906789012');
-- The last INSERT line will fail because the email 'vana@example.com' already exists.
-- Since the 'email' column was declared UNIQUE, MySQL will return an error:
-- ERROR 1062 (23000): Duplicate entry 'vana@example.com' for key 'customers.email'
-- This demonstrates that the UNIQUE constraint works correctly, preventing duplicate data.

