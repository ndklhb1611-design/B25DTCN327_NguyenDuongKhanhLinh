-- Tạo bảng trung gian Đăng ký môn học
CREATE TABLE Enrollment (
    StudentID VARCHAR(20),
    SubjectID VARCHAR(20),
    EnrollmentDate DATE DEFAULT GETDATE(),
    
    -- Thiết lập khóa chính hỗn hợp để tránh đăng ký trùng
    PRIMARY KEY (StudentID, SubjectID),
    
    -- Thiết lập các khóa ngoại
    CONSTRAINT FK_Enrollment_Student FOREIGN KEY (StudentID) REFERENCES Student_Basic(StudentID),
    CONSTRAINT FK_Enrollment_Subject FOREIGN KEY (SubjectID) REFERENCES Subject(SubjectID)
);