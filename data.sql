-- 校园马拉松报名系统 - 数据库初始化脚本

CREATE DATABASE IF NOT EXISTS marathon_db
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_unicode_ci;

USE marathon_db;

DROP TABLE IF EXISTS marathon_runner;

CREATE TABLE marathon_runner (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL COMMENT '姓名',
    student_id VARCHAR(20) NOT NULL COMMENT '学号',
    phone VARCHAR(11) NOT NULL COMMENT '手机号',
    event_category VARCHAR(20) NOT NULL COMMENT '参赛项目 (5km/10km/half/full)',
    status VARCHAR(20) NOT NULL DEFAULT 'PENDING' COMMENT '状态 (PENDING/APPROVED/REJECTED)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 测试数据
INSERT INTO marathon_runner (name, student_id, phone, event_category, status) VALUES
('张三', '2024001', '13800138001', '5km', 'APPROVED'),
('李四', '2024002', '13800138002', '10km', 'PENDING'),
('王五', '2024003', '13800138003', 'half', 'APPROVED');
