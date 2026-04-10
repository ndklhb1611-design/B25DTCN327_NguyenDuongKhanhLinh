-- 1. Tạo bảng Sinh viên (Đơn giản)
CREATE TABLE Student_Basic (
    StudentID VARCHAR(20) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL
);

-- 2. Tạo bảng Môn học
CREATE TABLE Subject (
    SubjectID VARCHAR(20) PRIMARY KEY,
    SubjectName NVARCHAR(100) NOT NULL UNIQUE, -- Tên môn học không được trùng
    Credits INT NOT NULL,
    
    -- Ràng buộc số tín chỉ phải lớn hơn 0
    CONSTRAINT CHK_Credits CHECK (Credits > 0)
);