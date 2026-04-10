-- 1. Tạo bảng Lớp học
CREATE TABLE Class (
    ClassID VARCHAR(20) PRIMARY KEY,
    ClassName NVARCHAR(100) NOT NULL,
    AcademicYear INT
);

-- 2. Tạo bảng Sinh viên
CREATE TABLE Student (
    StudentID VARCHAR(20) PRIMARY KEY, 
    FullName NVARCHAR(100) NOT NULL,
    BirthDate DATE,
    ClassID VARCHAR(20),
    CONSTRAINT FK_Student_Class FOREIGN KEY (ClassID) REFERENCES Class(ClassID)
);