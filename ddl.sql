
CREATE DATABASE IF NOT EXISTS ecommerce_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE ecommerce_db;

-- 1. Đối tượng người dùng (users)
CREATE TABLE users (
    user_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    fullname VARCHAR(100) NOT NULL,
    status BOOLEAN NOT NULL DEFAULT TRUE, -- TRUE: Active, FALSE: Block
    password VARCHAR(255) NOT NULL,
    avatar VARCHAR(255) NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    address VARCHAR(255) NOT NULL,
    created_at DATE NOT NULL DEFAULT (CURRENT_DATE),
    updated_at DATE NULL,
    is_deleted BOOLEAN NOT NULL DEFAULT FALSE, -- FALSE (0): Hoạt động, TRUE (1): Bị xóa
    CONSTRAINT chk_users_username_len CHECK (CHAR_LENGTH(username) BETWEEN 6 AND 100),
    CONSTRAINT chk_users_username_alnum CHECK (username REGEXP '^[A-Za-z0-9_]+$')
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2. Đối tượng quyền (Role)
CREATE TABLE `Role` (
    role_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    role_name ENUM('ADMIN', 'USER', 'MANAGER') NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Bảng trung gian phân quyền người dùng - quyền (N-N)
CREATE TABLE user_roles (
    user_id BIGINT NOT NULL,
    role_id BIGINT NOT NULL,
    PRIMARY KEY (user_id, role_id),
    CONSTRAINT fk_user_roles_user FOREIGN KEY (user_id)
        REFERENCES users(user_id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_user_roles_role FOREIGN KEY (role_id)
        REFERENCES `Role`(role_id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3. Đối tượng danh mục (Category)
CREATE TABLE Category (
    category_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT NULL,
    status BIT(1) NOT NULL DEFAULT b'1' -- b'1': Active, b'0': Inactive
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 4. Đối tượng sản phẩm (products)
CREATE TABLE products (
    product_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0,
    image VARCHAR(255) NULL,
    category_id BIGINT NOT NULL,
    created_at DATE NOT NULL DEFAULT (CURRENT_DATE),
    updated_at DATE NULL,
    CONSTRAINT chk_products_price CHECK (unit_price >= 0),
    CONSTRAINT chk_products_stock CHECK (stock_quantity >= 0),
    CONSTRAINT fk_products_category FOREIGN KEY (category_id)
        REFERENCES Category(category_id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 5. Đối tượng đơn hàng (orders)
CREATE TABLE orders (
    order_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    serial_number VARCHAR(100) NOT NULL UNIQUE,
    user_id BIGINT NOT NULL,
    total_price DECIMAL(10, 2) NOT NULL,
    status ENUM('WAITING', 'CONFIRM', 'DELIVERY', 'SUCCESS', 'CANCEL', 'DENIED')
        NOT NULL DEFAULT 'WAITING',
    note VARCHAR(100) NULL,
    receive_name VARCHAR(100) NOT NULL,
    receive_address VARCHAR(255) NOT NULL,
    receive_phone VARCHAR(15) NOT NULL,
    created_at DATE NOT NULL DEFAULT (CURRENT_DATE),
    received_at DATE NULL,
    CONSTRAINT chk_orders_total_price CHECK (total_price >= 0),
    CONSTRAINT fk_orders_user FOREIGN KEY (user_id)
        REFERENCES users(user_id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Trigger tự động gán received_at = created_at + 4 ngày nếu không truyền vào
DELIMITER $$
CREATE TRIGGER trg_orders_before_insert
BEFORE INSERT ON orders
FOR EACH ROW
BEGIN
    IF NEW.created_at IS NULL THEN
        SET NEW.created_at = CURRENT_DATE;
    END IF;
    IF NEW.received_at IS NULL THEN
        SET NEW.received_at = DATE_ADD(NEW.created_at, INTERVAL 4 DAY);
    END IF;
END$$
DELIMITER ;

-- 6. Đơn hàng chi tiết (order_details)
CREATE TABLE order_details (
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    name VARCHAR(100) NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    order_quantity INT NOT NULL,
    PRIMARY KEY (order_id, product_id),
    CONSTRAINT chk_order_details_qty CHECK (order_quantity > 0),
    CONSTRAINT chk_order_details_price CHECK (unit_price >= 0),
    CONSTRAINT fk_order_details_order FOREIGN KEY (order_id)
        REFERENCES orders(order_id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_order_details_product FOREIGN KEY (product_id)
        REFERENCES products(product_id) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 7. Giỏ hàng (shoping_cart)
CREATE TABLE shoping_cart (
    shoping_cart_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    order_quantity INT NOT NULL,
    CONSTRAINT chk_shoping_cart_qty CHECK (order_quantity > 0),
    CONSTRAINT uq_shoping_cart_user_product UNIQUE (user_id, product_id),
    CONSTRAINT fk_shoping_cart_product FOREIGN KEY (product_id)
        REFERENCES products(product_id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_shoping_cart_user FOREIGN KEY (user_id)
        REFERENCES users(user_id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 8. Địa chỉ giao hàng (Address)
CREATE TABLE Address (
    address_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    full_address VARCHAR(255) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    receive_name VARCHAR(50) NOT NULL,
    CONSTRAINT fk_address_user FOREIGN KEY (user_id)
        REFERENCES users(user_id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 9. Danh sách yêu thích (Wish_List)
CREATE TABLE Wish_List (
    wish_list_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    CONSTRAINT uq_wish_list_user_product UNIQUE (user_id, product_id),
    CONSTRAINT fk_wish_list_user FOREIGN KEY (user_id)
        REFERENCES users(user_id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_wish_list_product FOREIGN KEY (product_id)
        REFERENCES products(product_id) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;