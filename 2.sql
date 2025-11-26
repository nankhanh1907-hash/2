[Student]                  [Enrollment]                  [Course]
+------------------+       +---------------------+       +------------------+
| Mã sinh viên (PK)|       | Mã sinh viên (FK)   |       | Mã khóa học (PK)|
| Tên              |1----N | Mã khóa học (FK)    |N----1| Tên khóa học    |
| Ngày sinh        |       | Ngày đăng ký        |       | Giá             |
+------------------+       +---------------------+       +------------------+
                          (PK: Mã sinh viên, Mã khóa học)
                          [Teacher]                 [Subject]                  [Enrollment]                  [Student]
+----------------+       +-----------------+       +-----------------+       +----------------+
| Mã GV (PK)     |1-----1| Mã MH (PK)      |       | Mã SV (FK)      |       | Mã SV (PK)     |
| Tên            |       | Tên             |1-----N| Mã MH (FK)      |N------| Tên            |
|                |       | Mã GV (FK)      |       | Ngày đăng ký    |       |                |
+----------------+       +-----------------+       +-----------------+       +----------------+
                                  |                         |
                                  +------------N-------------+
                                  [Customer]               [Order]                  [OrderDetail]                [Product]
+------------------+     +------------------+     +------------------+     +------------------+
| Mã KH (PK)       |1    | Mã đơn hàng (PK) |     | Mã đơn hàng (FK) |     | Mã SP (PK)       |
| Tên              |----N| Ngày đặt hàng    |1----N| Mã SP (FK)       |N----| Tên SP           |
| Địa chỉ          |     | Tổng số tiền     |     | Số lượng         |     | Giá              |
| Email            |     | Mã KH (FK)       |     | Đơn giá          |     |                  |
+------------------+     +------------------+     +------------------+     +------------------+
[Instructor]               [Course]                  [Enrollment]                  [Student]
+------------------+       +------------------+       +------------------+       +------------------+
| InstructorID (PK)|1----N| CourseID (PK)     |       | EnrollmentID (PK)|       | StudentID (PK)   |
| Name             |       | Title            |1----N| StudentID (FK)   |N----1| Name             |
| Email            |       | Description      |       | CourseID (FK)    |       | Email            |
|                  |       | InstructorID (FK)|       | EnrollmentDate   |       | JoinDate         |
+------------------+       +------------------+       | Progress         |       +------------------+
                                 +------------------+
                                 CREATE TABLE Instructor (
    InstructorID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(255) NOT NULL UNIQUE
);
CREATE TABLE Course (
    CourseID INT PRIMARY KEY AUTO_INCREMENT,
    Title VARCHAR(255) NOT NULL,
    Description TEXT,
    InstructorID INT NOT NULL,
    FOREIGN KEY (InstructorID) REFERENCES Instructor(InstructorID)
);
CREATE TABLE Enrollment (
    EnrollmentID INT PRIMARY KEY AUTO_INCREMENT,
    StudentID INT NOT NULL,
    CourseID INT NOT NULL,
    EnrollmentDate DATE NOT NULL,
    Progress DECIMAL(5,2) DEFAULT 0.00 CHECK (Progress >= 0 AND Progress <= 100),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID),
    UNIQUE KEY unique_enrollment (StudentID, CourseID)
);