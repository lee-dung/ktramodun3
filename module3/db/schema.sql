CREATE DATABASE IF NOT EXISTS matbang_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE matbang_db;

CREATE TABLE IF NOT EXISTS mat_bang (
                                        id INT AUTO_INCREMENT PRIMARY KEY,
                                        ma_mat_bang VARCHAR(20) NOT NULL UNIQUE,
    trang_thai VARCHAR(20) NOT NULL,
    dien_tich DOUBLE NOT NULL,
    tang INT NOT NULL,
    loai_mat_bang VARCHAR(50) NOT NULL,
    gia_tien DECIMAL(15,2) NOT NULL,
    ngay_bat_dau DATE NOT NULL,
    ngay_ket_thuc DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT chk_dien_tich CHECK (dien_tich > 20),
    CONSTRAINT chk_tang CHECK (tang >= 1 AND tang <= 15),
    CONSTRAINT chk_gia_tien CHECK (gia_tien > 1000000)
    ) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO mat_bang (ma_mat_bang, trang_thai, dien_tich, tang, loai_mat_bang, gia_tien, ngay_bat_dau, ngay_ket_thuc) VALUES
                                                                                                                          ('ABC-12-34', 'Trống', 50.5, 5, 'Văn phòng chia sẻ', 5000000, '2024-01-01', '2024-12-31'),
                                                                                                                          ('DEF-56-78', 'Hạ tầng', 75.0, 8, 'Văn phòng trọn gói', 8000000, '2024-02-01', '2025-02-01'),
                                                                                                                          ('GHI-90-12', 'Đầy đủ', 100.0, 10, 'Văn phòng chia sẻ', 12000000, '2024-03-01', '2025-03-01'),
                                                                                                                          ('JKL-34-56', 'Trống', 45.0, 3, 'Văn phòng trọn gối', 4500000, '2024-04-01', '2024-11-01'),
                                                                                                                          ('MNO-78-90', 'Đầy đủ', 120.0, 12, 'Văn phòng chia sẻ', 15000000, '2024-05-01', '2025-05-01');

