-- CREATE DATABASE
create database libraryManagementSystem;
-- Ativando o banco
use libraryManagementSystem;

CREATE TABLE tbl_publisher(
pk_publisherID INT PRIMARY KEY AUTO_INCREMENT,
publisher_name VARCHAR(255) NOT NULL,
publisher_Address VARCHAR(255) NOT NULL,
publisherPhome VARCHAR(255) NOT NULL
);

CREATE TABLE tbl_book (
pk_bookId INT PRIMARY KEY AUTO_INCREMENT,
bookTitle VARCHAR(255)NOT NULL,
fk_publisherID INT NOT NULL,
FOREIGN KEY (fk_publisherID) REFERENCES tbl_publisher(pk_publisherID)
);

CREATE TABLE tbm_book_authors(
book_author_AuthorID INT PRIMARY KEY,
book_author_BookID INT,
book_authors_AuthorName VARCHAR,
FOREIGN KEY (book_author_AuthorName) REFERENCES tbl_book (b)
);

