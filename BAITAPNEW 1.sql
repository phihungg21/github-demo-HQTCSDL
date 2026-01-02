create database BaiTap
go

CREATE TABLE Employeesa2  (
   EmployeeID INT PRIMARY KEY IDENTITY(1,1), -- Khóa chính tự tăng
   Name NVARCHAR(100) NOT NULL, -- Tên nhân viên
   Position NVARCHAR(50) NOT NULL, -- Vị trí công việc
   Phone VARCHAR(15) UNIQUE NOT NULL, -- Số điện thoại
   Email VARCHAR(100) UNIQUE NOT NULL, -- Email
   HireDate DATE NOT NULL, -- Ngày tuyển dụng
   Salary DECIMAL(10, 2) NOT NULL -- Mức lương
);
INSERT INTO Employeesa2 (Name, Position, Phone, Email, HireDate, Salary)
VALUES 
(N'Nguyễn Văn A', N'Quản lý', '0987654321', 'a.nguyen@company.com', '2022-01-15', 2000.00),
(N'Trần Thị B', N'Nhân viên', '0987654322', 'b.tran@company.com', '2021-07-10', 1500.00),
(N'Lê Văn C', N'Nhân viên', '0987654323', 'c.le@company.com', '2023-03-25', 1600.00),
(N'Phạm Văn D', N'Tài xế', '0987654324', 'd.pham@company.com', '2020-09-01', 1400.00),
(N'Hoàng Thị E', N'Kế toán', '0987654325', 'e.hoang@company.com', '2021-11-18', 1800.00),
(N'Nguyễn Thị F', N'Giám sát', '0987654326', 'f.nguyen@company.com', '2019-05-20', 2200.00),
(N'Trương Văn G', N'Thực tập sinh', '0987654327', 'g.truong@company.com', '2023-12-01', 1000.00);
select *from Employeesa2
CREATE TABLE Usersa2 (
   UserID INT PRIMARY KEY IDENTITY(1,1), -- Khóa chính tự tăng
   Name NVARCHAR(100) NOT NULL CHECK (LEN(Name) >= 3), -- Tên người dùng
   Email VARCHAR(100) UNIQUE NOT NULL, -- Email
   Phone VARCHAR(15) UNIQUE NOT NULL, -- Số điện thoại
   Role NVARCHAR(20) NOT NULL DEFAULT N'Khách hàng', -- Vai trò
   JoinDate DATE DEFAULT CAST(GETDATE() AS DATE), -- Ngày gia nhập   
   Age INT CHECK (Age BETWEEN 18 AND 80), -- Giới hạn tuổi
   CHECK (Role IN (N'Khách hàng', N'Quản trị viên')), -- Vai trò chỉ có 2 giá trị
   CHECK (JoinDate >= '2000-01-01') -- Không cho phép ngày gia nhập trước năm 2000
);
INSERT INTO Usersa2 (Name, Email, Phone, Role, Age)
VALUES 
(N'Nguyễn Văn A', 'a.user@gmail.com', '0912345678', N'Khách hàng', 30),
(N'Trần Thị B', 'b.user@gmail.com', '0912345679', N'Khách hàng', 28),
(N'Lê Văn C', 'c.user@gmail.com', '0912345680', N'Quản trị viên', 35),
(N'Phạm Văn D', 'd.user@gmail.com', '0912345681', N'Khách hàng', 25),
(N'Hoàng Thị E', 'e.user@gmail.com', '0912345682', N'Khách hàng', 40),
(N'Nguyễn Thị F', 'f.user@gmail.com', '0912345683', N'Khách hàng', 29),
(N'Trương Văn G', 'g.user@gmail.com', '0912345684', N'Khách hàng', 50);

select *from Usersa2
CREATE TABLE Discountsa2 (
   DiscountID INT PRIMARY KEY IDENTITY(1,1), -- Khóa chính tự tăng
   Code VARCHAR(50) UNIQUE NOT NULL, -- Mã giảm giá
   Description NVARCHAR(255) NOT NULL, -- Mô tả ưu đãi
   DiscountAmount DECIMAL(10, 2) NOT NULL, -- Giá trị giảm giá
   StartDate DATE NOT NULL, -- Ngày bắt đầu
   EndDate DATE NOT NULL, -- Ngày kết thúc
   Status NVARCHAR(20) DEFAULT N'Đang hoạt động', -- Trạng thái ưu đãi
   CHECK (Status IN (N'Đang hoạt động', N'Đã hết hạn')), -- Trạng thái hợp lệ
   CHECK (EndDate >= StartDate) -- Ngày kết thúc phải sau ngày bắt đầu
);
-- Thêm cột EmployeeID vào bảng Discountsa2
ALTER TABLE Discountsa2
ADD EmployeeID INT;
-- Thêm khóa ngoại liên kết cột EmployeeID với EmployeeID trong bảng Employeesa2
ALTER TABLE Discountsa2
ADD CONSTRAINT FK_Discount_Employee FOREIGN KEY (EmployeeID) REFERENCES Employeesa2(EmployeeID);
INSERT INTO Discountsa2 (Code, Description, DiscountAmount, StartDate, EndDate, Status)
VALUES 
('DIS10', N'Giảm giá 10%', 10.00, '2025-01-01', '2025-03-31', N'Đang hoạt động'),
('DIS20', N'Giảm giá 20%', 20.00, '2025-02-01', '2025-04-30', N'Đang hoạt động'),
('DIS30', N'Giảm giá 30%', 30.00, '2025-01-15', '2025-05-15', N'Đang hoạt động'),
('DIS40', N'Giảm giá 40%', 40.00, '2024-12-01', '2025-02-28', N'Đã hết hạn'),
('DIS50', N'Giảm giá 50%', 50.00, '2025-03-01', '2025-06-30', N'Đang hoạt động'),
('DIS60', N'Giảm giá 60%', 60.00, '2025-03-15', '2025-07-31', N'Đang hoạt động')
select *from Discountsa2
CREATE TABLE Branchesa3 (
   BranchID INT PRIMARY KEY IDENTITY(1,1), -- Khóa chính tự tăng
   BranchName NVARCHAR(100) NOT NULL, -- Tên chi nhánh
   Location NVARCHAR(255) NOT NULL, -- Địa chỉ chi nhánh
   Phone VARCHAR(15) UNIQUE NOT NULL, -- Số điện thoại
   ManagerID INT, -- Mã quản lý chi nhánh
   FOREIGN KEY (ManagerID) REFERENCES Employeesa2(EmployeeID), -- Khóa ngoại liên kết với bảng Employeesa2
   OperatingHours NVARCHAR(50) NOT NULL, -- Giờ mở cửa
   BranchStatus NVARCHAR(20) NOT NULL DEFAULT N'Hoạt động', -- Trạng thái chi nhánh
   CHECK (BranchStatus IN (N'Hoạt động', N'Tạm ngừng')) -- Trạng thái hợp lệ

);
ALTER TABLE Maintenancea3
ADD CONSTRAINT FK_Maintenance_Branch FOREIGN KEY (Branch_ID) REFERENCES Branchesa3(BranchID);

-- Chèn dữ liệu vào bảng Branchesa2
INSERT INTO Branchesa3 (BranchName, Location, Phone, ManagerID, OperatingHours, BranchStatus)
VALUES 
(N'Chi nhánh A', N'Hà Nội', '0998765432', 1, N'08:00 - 20:00', N'Hoạt động'),
(N'Chi nhánh B', N'Hồ Chí Minh', '0998765433', 2, N'09:00 - 22:00', N'Hoạt động'),
(N'Chi nhánh C', N'Đà Nẵng', '0998765434', 3, N'07:00 - 21:00', N'Hoạt động'),
(N'Chi nhánh D', N'Cần Thơ', '0998765435', 4, N'10:00 - 19:00', N'Tạm ngừng'),
(N'Chi nhánh E', N'Hải Phòng', '0998765436', 5, N'06:00 - 18:00', N'Hoạt động'),
(N'Chi nhánh F', N'Bình Dương', '0998765437', 6, N'08:00 - 17:00', N'Hoạt động'),
(N'Chi nhánh G', N'Quảng Ninh', '0998765438', 7, N'09:00 - 18:00', N'Hoạt động');
select *from Branchesa3 

-- Tạo bảng Bookinga2
CREATE TABLE Bookinga3 (
   BookingID INT PRIMARY KEY IDENTITY(1,1), -- Khóa chính tự tăng
   UserID INT NOT NULL, -- Liên kết với bảng Users
   Status NVARCHAR(10) NOT NULL, -- Trạng thái đặt
   PaymentStatus NVARCHAR(15) NOT NULL, -- Trạng thái thanh toán  
   BookingDate DATE NOT NULL, -- Ngày đặt
   BookingTime TIME NOT NULL, -- Thời gian đặt sân
   FOREIGN KEY (UserID) REFERENCES Usersa2(UserID), -- Khóa ngoại liên kết với Users
   CHECK (Status IN (N'Đã đặt', N'Đã hủy')), -- Trạng thái chỉ có 'Đã đặt' hoặc 'Đã hủy'
   CHECK (PaymentStatus IN (N'Đã thanh toán', N'Chưa thanh toán')), -- Thanh toán chỉ có 2 trạng thái
   CHECK (BookingDate >= CAST(GETDATE() AS DATE)) -- Không cho phép ngày trong quá khứ
);

-- Chèn dữ liệu vào bảng Bookinga2
INSERT INTO Bookinga3 (UserID, Status, PaymentStatus, BookingDate, BookingTime)
VALUES 
(1, N'Đã đặt', N'Đã thanh toán', '2025-01-05', '10:00:00'),
(2, N'Đã hủy', N'Chưa thanh toán', '2025-01-06', '11:00:00'),
(3, N'Đã đặt', N'Đã thanh toán', '2025-01-07', '12:00:00'),
(4, N'Đã đặt', N'Chưa thanh toán', '2025-01-08', '13:00:00'),
(5, N'Đã hủy', N'Chưa thanh toán', '2025-01-09', '14:00:00'),
(6, N'Đã đặt', N'Đã thanh toán', '2025-01-10', '15:00:00'),
(7, N'Đã hủy', N'Chưa thanh toán', '2025-01-11', '16:00:00');
select *from  Bookinga3

-- Tạo bảng Financea3
CREATE TABLE Financea3 (
   TransactionID INT PRIMARY KEY IDENTITY(1,1), -- Khóa chính tự tăng
   BookingID INT NOT NULL, -- Liên kết với bảng Booking
   Amount DECIMAL(10, 2) NOT NULL, -- Số tiền giao dịch
   TransactionDate DATE DEFAULT CAST(GETDATE() AS DATE), -- Ngày giao dịch
   PaymentMethod NVARCHAR(20) NOT NULL, -- Phương thức thanh toán
   Status NVARCHAR(20) DEFAULT N'Đang chờ', -- Trạng thái giao dịch
   FOREIGN KEY (BookingID) REFERENCES Bookinga3(BookingID), -- Khóa ngoại liên kết với bảng BookingA2
   CHECK (PaymentMethod IN (N'Thẻ tín dụng', N'Tiền mặt')), -- Phương thức thanh toán hợp lệ
   CHECK (Status IN (N'Đã hoàn thành', N'Đang chờ')) -- Trạng thái hợp lệ
);

-- Chèn dữ liệu vào bảng Financea2
INSERT INTO Financea3 (BookingID, Amount, TransactionDate, PaymentMethod, Status)
VALUES 
(1, 200.00, '2025-01-05', N'Thẻ tín dụng', N'Đã hoàn thành'),
(2, 150.00, '2025-01-06', N'Tiền mặt', N'Đang chờ'),
(3, 300.00, '2025-01-07', N'Thẻ tín dụng', N'Đã hoàn thành'),
(4, 120.00, '2025-01-08', N'Tiền mặt', N'Đang chờ'),
(5, 100.00, '2025-01-09', N'Tiền mặt', N'Đang chờ'),
(6, 250.00, '2025-01-10', N'Thẻ tín dụng', N'Đã hoàn thành'),
(7, 180.00, '2025-01-11', N'Tiền mặt', N'Đã hoàn thành');
select *from Financea3 
CREATE TABLE Maintenancea3 (
   MaintenanceID INT PRIMARY KEY IDENTITY(1,1), -- Khóa chính tự tăng
   Date DATE NOT NULL, -- Ngày bảo trì
   Description NVARCHAR(MAX) NOT NULL, -- Mô tả công việc bảo trì
   Cost DECIMAL(10, 2) NOT NULL, -- Chi phí bảo trì
   Status VARCHAR(20) DEFAULT 'Đang thực hiện', -- Trạng thái bảo trì
   CHECK (Status IN ('Đã hoàn thành', 'Đang thực hiện')) -- Trạng thái hợp lệ
);
INSERT INTO Maintenancea3 (Date, Description, Cost, Status)   -- Bao tri
VALUES 
('2025-01-05', N'Kiểm tra hệ thống điện', 150.00, 'Đã hoàn thành'),
('2025-01-10', N'Bảo trì điều hòa', 200.00, 'Đang thực hiện'),
('2025-01-15', N'Sửa chữa đường ống nước', 120.00, 'Đã hoàn thành'),
('2025-01-20', N'Vệ sinh văn phòng', 80.00, 'Đang thực hiện'),
('2025-01-25', N'Kiểm tra hệ thống phòng cháy', 170.00, 'Đã hoàn thành'),
('2025-01-30', N'Sơn lại tường', 300.00, 'Đang thực hiện'),
('2025-02-05', N'Bảo trì hệ thống máy chủ', 500.00, 'Đã hoàn thành');
select *from Maintenancea3 

-- Tạo bảng Feedbacka2
CREATE TABLE Feedbacka4 (
   FeedbackID INT PRIMARY KEY IDENTITY(1,1), -- Khóa chính tự tăng
   CustomerID INT NOT NULL, -- Mã khách hàng
   ServiceID INT NOT NULL, -- Mã dịch vụ (sân bãi, nhân viên)
   RatingScore INT CHECK (RatingScore BETWEEN 1 AND 5), -- Điểm đánh giá
   FeedbackContent NVARCHAR(MAX) NOT NULL, -- Nội dung phản hồi
   FeedbackDate DATE DEFAULT CAST(GETDATE() AS DATE), -- Ngày nhận phản hồi
   ResponseStatus NVARCHAR(20) DEFAULT N'Chưa phản hồi', -- Trạng thái phản hồi
   TimelinessScore INT CHECK (TimelinessScore BETWEEN 1 AND 5), -- Điểm đánh giá về tính kịp thời
   FOREIGN KEY (CustomerID) REFERENCES Usersa2(UserID), -- Khóa ngoại liên kết với bảng Usersa2
   CHECK (ResponseStatus IN (N'Chưa phản hồi', N'Đã phản hồi')) -- Trạng thái hợp lệ
);
-- Thêm cột EmployeeID vào bảng Feedbacka4
ALTER TABLE Feedbacka4
ADD EmployeeID INT;

-- Thêm khóa ngoại liên kết cột EmployeeID trong bảng Feedbacka4 với EmployeeID trong bảng Employeesa2
ALTER TABLE Feedbacka4
ADD CONSTRAINT FK_Feedback_Employee FOREIGN KEY (EmployeeID) REFERENCES Employeesa2(EmployeeID);

-- Chèn dữ liệu vào bảng Feedbacka2
INSERT INTO Feedbacka4 (CustomerID, ServiceID, RatingScore, FeedbackContent, TimelinessScore)
VALUES 
(1, 1, 5, N'Dịch vụ rất tốt!', 5),
(2, 2, 4, N'Nhân viên nhiệt tình.', 4),
(3, 3, 3, N'Chất lượng ổn, nhưng cần cải thiện.', 3),
(4, 4, 2, N'Không hài lòng với dịch vụ.', 2),
(5, 5, 1, N'Thái độ nhân viên không tốt.', 1),
(6, 6, 5, N'Dịch vụ xuất sắc!', 5),
(7, 7, 4, N'Thời gian phục vụ nhanh.', 4);
select *from Feedbacka4
drop table Feedbacka4
-- Tạo lại bảng MembershipPlansa14
CREATE TABLE MembershipPlansa15 (
   PlanID INT PRIMARY KEY IDENTITY(1,1), -- Khóa chính tự tăng
   PlanName NVARCHAR(100) NOT NULL, -- Tên gói thành viên
   Price DECIMAL(10, 2) NOT NULL, -- Giá của gói thành viên
   Benefits NVARCHAR(MAX) NOT NULL, -- Quyền lợi và dịch vụ đi kèm
   MemberID INT NOT NULL, -- Liên kết với bảng Users (khách hàng)
   StartDate DATE NOT NULL, -- Ngày bắt đầu gói thành viên
   EndDate DATE NOT NULL, -- Ngày kết thúc gói thành viên
   FOREIGN KEY (MemberID) REFERENCES Usersa2(UserID), -- Khóa ngoại liên kết với bảng Usersa2
   CHECK (EndDate >= StartDate) -- Ngày kết thúc phải sau ngày bắt đầu
);

-- Chèn dữ liệu vào bảng MembershipPlansa14
INSERT INTO MembershipPlansa15 (PlanName, Price, Benefits, MemberID, StartDate, EndDate) 
VALUES 
(N'Gói Tiêu chuẩn', 500.00, N'Ưu đãi 10%', 1, '2025-01-01', '2025-06-30'),
(N'Gói Cao cấp', 1000.00, N'Ưu đãi 20%', 2, '2025-02-01', '2025-07-31'),
(N'Gói VIP', 1500.00, N'Tặng quà sinh nhật', 3, '2025-03-01', '2025-08-31'),
(N'Gói Thử nghiệm', 0.00, N'Dùng thử miễn phí 1 tháng', 4, '2025-01-15', '2025-02-14'),
(N'Gói Học sinh', 300.00, N'Giảm giá 50%', 5, '2025-01-20', '2025-06-20'),
(N'Gói Gia đình', 800.00, N'Tặng kèm thêm 1 thành viên', 6, '2025-01-25', '2025-07-25'),
(N'Gói Doanh nghiệp', 2000.00, N'Dịch vụ ưu tiên', 7, '2025-02-01', '2025-08-01');
select *from MembershipPlansa15 
drop table MembershipPlansa15