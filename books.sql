
CREATE TABLE IF NOT EXISTS books (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    author VARCHAR(255) NOT NULL,
    isbn VARCHAR(50) DEFAULT '',
    copies INT DEFAULT 0,
    cover VARCHAR(255) DEFAULT '',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    price DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    borrow_fee DECIMAL(10, 2) NOT NULL DEFAULT 0.00
);


INSERT INTO books (id, title, author, isbn, copies, cover, created_at, price, borrow_fee) VALUES
(1, 'من المؤمنين رجال', 'عبد الرحمن مقبل', '', 100, 'images/covers/book-1.jpg', '2026-08-29 00:00:00', 350.00, 50.00),
(2, 'رجال ونساء في موكب الدعوة', 'عبده مصطفي دسوقي', '', 100, 'images/covers/book-2.jpg', '2026-08-29 00:00:00', 400.00, 40.00),
(3, 'من المؤمنات نساء', 'عبد الرحمن مقبل', '', 100, 'images/covers/book-4.jpg', '2026-08-29 00:00:00', 350.00, 50.00),
(4, 'إني تشكر الإسلام', 'د. محمد بن محمود السيد', '', 100, 'images/covers/book-5.jpg', '2026-08-29 00:00:00', 350.00, 50.00),
(5, 'الكتزال - أطلس الرحلات المدهشة', 'مريم باشات', '', 100, 'images/covers/book-6.jpg', '2026-08-29 00:00:00', 450.00, 45.00),
(8, 'يلامس القلوب قبل العقول، يحمل بين سطوره قصة انتظار، وصبر، ويقين بأن ما عند الله', 'احمد عطا', '', 100, 'images/covers/cover_6a92113e9e2d59.90199812.jpg', '2026-08-28 22:52:46', 350.00, 45.00);



CREATE TABLE IF NOT EXISTS borrows (
    id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT NOT NULL,
    user_id INT NOT NULL,
    borrowed_at DATETIME NOT NULL,
    due_date DATE DEFAULT NULL,
    fee DECIMAL(10, 2) DEFAULT 0.00,
    returned_at DATETIME DEFAULT NULL
);


INSERT INTO borrows (id, book_id, user_id, borrowed_at, due_date, fee, returned_at) VALUES
(1, 1, 1, '2026-08-28 23:01:57', NULL, 0.00, '2026-09-04 14:14:27'),
(2, 2, 1, '2026-08-28 23:09:42', '2026-09-11', 0.00, '2026-09-04 14:14:33'),
(3, 8, 1, '2026-08-28 23:12:25', '2026-09-11', 0.00, '2026-09-04 14:14:38'),
(4, 1, 1, '2026-08-28 23:23:48', '2026-09-11', 0.00, '2026-09-04 14:14:41'),
(5, 3, 1, '2026-08-28 23:24:29', '2026-09-11', 0.00, '2026-09-04 14:14:24'),
(6, 1, 3, '2026-08-28 23:40:56', '2026-09-11', 0.00, '2026-08-28 23:41:15'),
(7, 3, 3, '2026-08-29 00:22:21', '2026-09-12', 0.00, '2026-08-29 00:22:25'),
(8, 1, 3, '2026-09-04 13:55:38', '2026-09-18', 0.00, '2026-09-04 14:14:35'),
(9, 8, 3, '2026-09-05 07:29:29', '2026-09-30', 45.00, '2026-09-05 07:29:43'),
(10, 3, 3, '2026-09-05 13:33:00', '2026-09-19', 50.00, '2026-09-05 13:33:04'),
(11, 1, 10, '2026-11-02 15:40:53', '2026-11-16', 50.00, NULL);




CREATE TABLE IF NOT EXISTS purchases (
    id INT PRIMARY KEY AUTO_INCREMENT,
    book_id INT NOT NULL,
    user_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    unit_price DECIMAL(10, 2) NOT NULL,
    total DECIMAL(10, 2) NOT NULL,
    full_name VARCHAR(255) NOT NULL,
    phone VARCHAR(50) NOT NULL,
    address TEXT NOT NULL,
    notes TEXT DEFAULT '',
    purchased_at DATETIME NOT NULL
);

INSERT INTO purchases (id, book_id, user_id, quantity, unit_price, total, full_name, phone, address, notes, purchased_at) VALUES
(1, 3, 3, 1, 350.00, 350.00, 'foud Ziad', '01551109322', 'القليوبيه شبرا الخيمه قسم تاني مسطرد', '', '2026-09-02 04:00:34'),
(2, 1, 3, 1, 350.00, 350.00, 'foud Ziad', '01551109322', 'القليوبيه شبرا الخيمه قسم تاني مسطرد', '', '2026-09-02 04:07:03'),
(3, 5, 3, 1, 450.00, 450.00, 'foud Ziad', '01551109322', 'القليوبيه شبرا الخيمه قسم تاني مسطرد', '', '2026-09-04 14:21:51'),
(4, 1, 3, 1, 350.00, 350.00, 'foud Ziad', '01551109322', 'القليوبيه شبرا الخيمه قسم تاني مسطرد', '', '2026-09-05 07:27:29'),
(5, 4, 3, 1, 350.00, 350.00, 'foud Ziad', '01551109322', 'القليوبيه شبرا الخيمه قسم تاني مسطرد', '', '2026-09-05 07:29:01'),
(6, 4, 6, 1, 350.00, 350.00, 'eyadoooo', '34567890', 'rewtrewtrew', '', '2026-09-05 13:36:55');




CREATE TABLE IF NOT EXISTS users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255) NOT NULL,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('admin', 'member') DEFAULT 'member',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (id, name, username, email, password, role, created_at) VALUES
(1, 'foud Ziad', 'ZiadAlaa', 'ziadalaamarzouk960@gmail.com', '$2y$10$gjr4Q9WYZlZi3Mf..8OwUeYE1g7iFhM8kWk0EuRytE5Qx8nCOluje', 'admin', '2026-08-28 22:42:27'),
(2, 'foud Ziad', 'ZiadAlaaMarzouk', 'ziadalaamarzouk9600@gmail.com', '$2y$10$bcDLhHB/5QcPHOPbJmMte.Kv2pMkdznebt8AqYVB1G/JTWN8Dg/Xi', 'admin', '2026-08-28 23:26:56'),
(3, 'foud Ziad', 'ziadalaamarzouk960@gmail.com', 'ziadalaamarzouk90060@gmail.com', '$2y$10$oD3VbCwoK0RnZIH7e1kfiuARhMSIOM1cgvzwk7FHrmIneBWaaIxfG', 'admin', '2026-08-28 23:29:07'),
(4, 'زياد علاء', 'malakalaa', 'ziadalaamarzouk90600@gmail.com', '$2y$10$9djCCg6kYzDX0.EYnvHgzettBnrxwKtjczxyn7nUS/IFcVjhc29cq', 'member', '2026-08-29 07:18:46'),
(5, 'MohamedAlaaMohamedAli', 'MohamedAlaa', 'ziadalaamarzouk960000@gmail.com', '$2y$10$IXOth0K15Mr8TQzahcU0muNr4C/UBHjiLmoVMaEGvbaa3FUrtYZf2', 'member', '2026-09-05 13:27:32'),
(6, 'eyadoooo', 'eyad', 'eyad@test.com', '$2y$10$Wo0E6X08Xye7FJ51MEwI9e/m.24PscNU863ww5qQXUbPRDv9Tr2l.', 'member', '2026-09-05 13:36:24'),
(7, 'foad', 'jhfj', 'Fwad8414@gmail.com', '$2y$10$ZZHLcWJmpnfBBIjlM7mTHOGjoVkAcPo6KXvZiDDqrOSmYWGmpe1c.', 'member', '2026-11-02 10:02:55'),
(8, 'foud', 'asdfg', 'fdgfz@hsh.fjhdg', '$2y$10$Ovr1K3QR2fXDBwf9PEbUJObLrugxRFWvOYtUSLnzOjeFL6PGHHCc2', 'member', '2026-11-02 10:07:22'),
(9, 'foud', 'foud', 'asdf@asdfg.sdg', '$2y$10$u.BNZ6O3TDU.hsEA4F.9rOFrmJXifOpIN7bUoMbX2V4oPR5vi9v16', 'member', '2026-11-02 14:27:37'),
(10, 'saif', 'uiop', 'zxcv@bnm.asd', '$2y$10$TjhHNUQ4RaY8e3WGDRxkGOQJGwONvWONzLd6ifrO9dL.41WACOkIK', 'member', '2026-11-02 14:32:27');