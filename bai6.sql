CREATE TABLE BOOK (
    book_id CHAR(5) PRIMARY KEY,                 
    book_name VARCHAR(200) NOT NULL,             
    quantity INT CHECK (quantity >= 0),          
    price DECIMAL(10,2) DEFAULT 5000             
);
ALTER TABLE BOOK
ADD NgayNhap DATE;
CREATE TABLE BORROW_BOOKS (
    borrow_id INT AUTO_INCREMENT PRIMARY KEY,        
    book_id CHAR(5) NOT NULL,                        
    borrow_date DATE DEFAULT(CURRENT_DATE),         
    FOREIGN KEY (book_id) REFERENCES BOOK(book_id) 
);
