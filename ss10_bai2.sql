USE rikkei_clinic_db;

DROP TABLE IF EXISTS patients;

-- 2. TẠO BẢNG PATIENTS

CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    age INT NOT NULL,
    phone VARCHAR(15) NOT NULL,
    room_number VARCHAR(10),
    hiv_status VARCHAR(20),
    mental_health_history TEXT
);

-- 3. CHÈN DỮ LIỆU MẪU

INSERT INTO patients (
    patient_id,
    full_name,
    age,
    phone,
    room_number,
    hiv_status,
    mental_health_history
)
VALUES
(1, 'Nguyen Van A', 45, '0901234567', '101A', 'Negative', 'None'),

(2, 'Tran Thi B', 30, '0912345678', '102B', 'Positive', 'Depression 2020'),

(3, 'Le Hoang C', 50, '0923456789', '103A', 'Negative', 'Anxiety');

-- 4. TRUY VẤN HIỆN TẠI (CHƯA TỐI ƯU)

SELECT
    patient_id,
    full_name,
    age,
    room_number
FROM patients
WHERE full_name = 'Tran Thi B';

-- 5. KIỂM TRA EXECUTION PLAN TRƯỚC KHI TẠO INDEX

EXPLAIN
SELECT
    patient_id,
    full_name,
    age,
    room_number
FROM patients
WHERE full_name = 'Tran Thi B';

-- Kết quả mong đợi:
-- type = ALL
-- => MySQL phải quét toàn bộ bảng (Full Table Scan)

-- rows = số lượng bản ghi phải quét
-- Khi dữ liệu lớn sẽ rất chậm

-- 6. TẠO INDEX TỐI ƯU TRA CỨU

CREATE INDEX idx_patient_name
ON patients(full_name);

-- 7. KIỂM TRA LẠI EXECUTION PLAN

EXPLAIN
SELECT
    patient_id,
    full_name,
    age,
    room_number
FROM patients
WHERE full_name = 'Tran Thi B';

-- Sau khi tạo INDEX:

-- type sẽ chuyển từ:
-- ALL  -> ref

-- Ý nghĩa:
-- MySQL đã sử dụng INDEX thay vì quét toàn bộ bảng

-- rows sẽ giảm mạnh
-- => Chỉ cần quét các dòng liên quan

-- Hiệu năng tìm kiếm được cải thiện đáng kể
-- đặc biệt khi bảng có hàng trăm nghìn hoặc hàng triệu bản ghi