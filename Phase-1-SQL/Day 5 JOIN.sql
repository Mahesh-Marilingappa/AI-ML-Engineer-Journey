--- LEFT JOIN

-- ================= AUTHORS =================
CREATE TABLE authors (
    authorId INT PRIMARY KEY,
    name VARCHAR(50),
    surname VARCHAR(50),
    country VARCHAR(30)
);

INSERT INTO authors VALUES
(1, 'Chetan', 'Bhagat', 'India'),
(2, 'J.K.', 'Rowling', 'UK'),
(3, 'George', 'Orwell', 'UK'),
(4, 'Yuval', 'Harari', 'Israel'),
(5, 'Arundhati', 'Roy', 'India'),
(6, 'Stephen', 'King', 'USA'),
(7, 'Paulo', 'Coelho', 'Brazil');

-- ================= BOOKS =================
CREATE TABLE books (
    bookId INT PRIMARY KEY,
    name VARCHAR(100),
    pagecount INT,
    authorId INT,
    genre VARCHAR(30),
    publishYear INT
);

INSERT INTO books VALUES
(101, 'Five Point Someone', 270, 1, 'Fiction', 2004),
(102, '2 States', 320, 1, 'Fiction', 2009),
(103, 'Harry Potter 1', 223, 2, 'Fantasy', 1997),
(104, 'Harry Potter 2', 251, 2, 'Fantasy', 1998),
(105, '1984', 328, 3, 'Dystopian', 1949),
(106, 'Animal Farm', 112, 3, 'Satire', 1945),
(107, 'Sapiens', 498, 4, 'History', 2011),
(108, 'Homo Deus', 450, 4, 'History', 2016),
(109, 'The God of Small Things', 340, 5, 'Fiction', 1997),
(110, 'The Shining', 447, 6, 'Horror', 1977),
(111, 'The Alchemist', 208, 7, 'Fiction', 1988),
(112, 'Untitled Draft', 95, 99, 'Unknown', 2020);   -- 👈 authorId 99 does NOT exist (for FULL JOIN demo)

-- ================= BORROWS =================
CREATE TABLE borrows (
    borrowId INT PRIMARY KEY,
    bookId INT,
    memberName VARCHAR(50),
    borrowDate DATE,
    returnDate DATE
);

INSERT INTO borrows VALUES
(1, 101, 'Rohit', '2024-01-05', '2024-01-20'),
(2, 103, 'Priya', '2024-01-10', '2024-01-25'),
(3, 105, 'Amit',  '2024-02-01', '2024-02-15'),
(4, 105, 'Sneha', '2024-02-10', '2024-02-20'),
(5, 107, 'Rohit', '2024-03-01', '2024-03-15'),
(6, 110, 'Vikram','2024-03-05', NULL),             -- not returned yet
(7, 112, 'Priya', '2024-03-12', '2024-03-25'),      -- book by unknown author
(8, 200, 'Anjali','2024-04-01', NULL);              -- bookId 200 does NOT exist (for orphan demo)



select * from 
books LEFT JOIN authors ON books.authorId = authors.authorId

select 
b.name as book_name,
b.pagecount as pages,
a.name as first_name,
a.surname as last_name
from 
books b LEFT JOIN authors a ON b.authorId = a.authorId

---- RIGHT JOIN

select *
from 
books b RIGHT JOIN authors a ON a.authorId = b.authorId

--- FULL JOIN

select *
from
books b FULL JOIN authors a on a.authorId = b.authorId


---- Join with more than 2 tables
select * from books
select * from authors
select * from borrows


select *
from 
	books b JOIN authors a ON b.authorId = a.authorId
				JOIN borrows br ON br.bookId = b.bookId

-----


select a.name, count(b.bookId)
from 
	books b JOIN authors a ON b.authorId = a.authorId
				JOIN borrows br ON br.bookId = b.bookId
where pagecount > 100
group by a.name
having count(b.bookId) = 1
order by a.name desc


select a.name,count(b.bookId)
from
	books b JOIN authors a ON b.authorId=a.authorId
					JOIN 
		borrows br ON br.bookId=b.bookId 
		WHERE pagecount > 100 
		group by a.name 
		HAVING COUNT(b.bookId)=1 
		ORDER BY a.name DESC