-- ============================================================================
-- ONSCENT DATABASE FOR ICS2607 (Aligned with Revised PT3 ERD - 10 Tables)
-- Product Variants removed; price, qty, and size are in Products
-- Clean Transaction State: No orders or shopping cart items yet
-- Target DBMS: MySQL 8.0+ / MariaDB (XAMPP)
-- ============================================================================

CREATE DATABASE IF NOT EXISTS onscent_db;

USE onscent_db;

-- DROP TABLE IF EXISTS Payments;
-- DROP TABLE IF EXISTS OrderLine;
-- DROP TABLE IF EXISTS Orders;
-- DROP TABLE IF EXISTS CartItems;
-- DROP TABLE IF EXISTS ShoppingCart;
-- DROP TABLE IF EXISTS Ratings;
-- DROP TABLE IF EXISTS Address;
-- DROP TABLE IF EXISTS Products;
-- DROP TABLE IF EXISTS Users;
-- DROP TABLE IF EXISTS Categories;                                                                                              

-- 1. Categories
CREATE TABLE Categories (
  categoryID    INT AUTO_INCREMENT PRIMARY KEY,
  category_name VARCHAR(60)  NOT NULL UNIQUE,
  description   VARCHAR(255) NOT NULL
);

INSERT INTO Categories (categoryID, category_name, description) VALUES
  (1, 'Women''s Fragrance', 'Signature 50 ml Eau de Parfum collection for women.'),
  (2, 'Men''s Fragrance',   'Signature 50 ml Eau de Parfum collection for men.');

-- 2. Products (10 Perfumes, fixed 50 ml & ₱200.00, no SKU)
CREATE TABLE Products (
  productID      INT AUTO_INCREMENT PRIMARY KEY,
  categoryID     INT           NOT NULL,
  name           VARCHAR(80)   NOT NULL,
  description    TEXT          NOT NULL,
  scent_type     VARCHAR(255)  NOT NULL,
  image_URL      VARCHAR(255)  NOT NULL,
  is_best_seller BOOLEAN       NOT NULL DEFAULT FALSE,
  price          DECIMAL(10,2) NOT NULL DEFAULT 200.00,
  qty            INT           NOT NULL DEFAULT 20,
  size           VARCHAR(30)   NOT NULL DEFAULT '50 ml',
  CONSTRAINT fk_product_category FOREIGN KEY (categoryID)
    REFERENCES Categories(categoryID) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT chk_product_name  CHECK (CHAR_LENGTH(TRIM(name)) > 0),
  CONSTRAINT chk_product_price CHECK (price > 0),
  CONSTRAINT chk_product_qty   CHECK (qty >= 0)
);

INSERT INTO Products (productID, categoryID, name, description, scent_type, image_URL, is_best_seller, price, qty, size) VALUES
  (1,  2, 'LIEN',      'Crisp green aromatics and fresh spice layered over warm vanilla, amber, and smooth woods.', 'vanilla, aromatic, green, fresh spicy, amber, fruity, citrus, woody, sweet, fresh', 'images/lien.jpg', TRUE, 200.00, 25, '50 ml'),
  (2,  2, 'SHELBY',    'Bright fruity and citrus top notes anchored by smoky leather, oakmoss, and rich musk.', 'fruity, sweet, woody, leather, citrus, smoky, musky, tropical, fresh, mossy', 'images/shelby.jpg', TRUE, 200.00, 18, '50 ml'),
  (3,  2, 'CELINO',    'Vibrant fresh spice, zesty citrus, aromatic lavender, and a warm amber dry-down.', 'fresh spicy, amber, citrus, aromatic, musky, woody, lavender, herbal, warm spicy', 'images/celino.jpg', FALSE, 200.00, 22, '50 ml'),
  (4,  1, 'LINAEA',    'Luminous florals and juicy fruits brightened by sparkling citrus and aquatic freshness.', 'floral, fruity, citrus, amber, woody, musky, sweet, fresh, aquatic, fresh spicy', 'images/Linaia.jpg', TRUE, 200.00, 30, '50 ml'),
  (5,  1, 'STELLINE',  'Sweet orchard fruits and delicate petals balanced with a crisp herbal twist.', 'fruity, floral, sweet, herbal, sour', 'images/stelline.jpg', FALSE, 200.00, 20, '50 ml'),
  (6,  1, 'AMETHYSSE', 'Soft powdery iris and violet wrapped in creamy almond, warm vanilla, and earthy woods.', 'powdery, iris, vanilla, woody, almond, floral, green, violet, earthy, citrus', 'images/amattheyst.jpg', FALSE, 200.00, 16, '50 ml'),
  (7,  1, 'CELESTINE', 'Dreamy vanilla and radiant white florals lifted by sweet fruit and airy aquatic notes.', 'vanilla, white floral, fruity, sweet, powdery, citrus, aquatic, fresh, amber, musky', 'images/celestine.jpg', TRUE, 200.00, 28, '50 ml'),
  (8,  1, 'VELURIA',   'Crisp aldehydic freshness and bright citrus melting into clean white florals and silky musk.', 'musky, citrus, white floral, fresh, aldehydic, powdery, fruity, amber, woody, sweet', 'images/veluria.jpg', FALSE, 200.00, 24, '50 ml'),
  (9,  1, 'SOLARA',    'Sun-kissed fruity warmth paired with soft spice, gentle florals, and an aromatic woody trail.', 'fruity, woody, soft spicy, floral, aromatic', 'images/solara.jpg', FALSE, 200.00, 19, '50 ml'),
  (10, 1, 'MIRAYA',    'Golden honey, warm caramel, and velvety vanilla balanced with balsamic woods.', 'vanilla, sweet, caramel, honey, balsamic, powdery, musky, aromatic, woody', 'images/miraya.jpg', TRUE, 200.00, 27, '50 ml');

-- 3. Users (Admin only — clean state)
CREATE TABLE Users (
  userID     INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(60)  NOT NULL,
  last_name  VARCHAR(60)  NOT NULL,
  email      VARCHAR(120) NOT NULL,
  password   VARCHAR(100) NOT NULL,
  CONSTRAINT uq_user_email UNIQUE (email),
  CONSTRAINT chk_nonblank_fname CHECK (CHAR_LENGTH(TRIM(first_name)) > 0),
  CONSTRAINT chk_nonblank_lname CHECK (CHAR_LENGTH(TRIM(last_name)) > 0)
);

INSERT INTO Users (first_name, last_name, email, password) VALUES
  ('Admin', 'Onscent', 'admin@onscent.ph', 'admin123');

-- 4. Address (Empty)
CREATE TABLE Address (
  addressID        INT AUTO_INCREMENT PRIMARY KEY,
  userID           INT          NOT NULL,
  shipping_address VARCHAR(200) NOT NULL,
  province         VARCHAR(60)  NOT NULL,
  city             VARCHAR(60)  NOT NULL,
  zip_code         CHAR(4)      NOT NULL,
  phone_num        VARCHAR(20)  NOT NULL,
  CONSTRAINT fk_address_user FOREIGN KEY (userID)
    REFERENCES Users(userID) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT chk_zip_format   CHECK (zip_code REGEXP '^[0-9]{4}$'),
  CONSTRAINT chk_phone_format CHECK (phone_num REGEXP '^\\+63 9[0-9]{2} [0-9]{3} [0-9]{4}$')
);

-- 5. Ratings (Empty)
CREATE TABLE Ratings (
  ratingsID   INT AUTO_INCREMENT PRIMARY KEY,
  productID   INT  NOT NULL,
  userID      INT  NOT NULL,
  rating      INT  NOT NULL,
  rating_date DATE NOT NULL,
  comment     TEXT NOT NULL,
  CONSTRAINT fk_rating_product FOREIGN KEY (productID)
    REFERENCES Products(productID) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_rating_user FOREIGN KEY (userID)
    REFERENCES Users(userID) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT chk_rating_range CHECK (rating BETWEEN 1 AND 5)
);

-- 6. ShoppingCart & CartItems (Empty)
CREATE TABLE ShoppingCart (
  cartID INT AUTO_INCREMENT PRIMARY KEY,
  userID INT NOT NULL UNIQUE,
  CONSTRAINT fk_cart_user FOREIGN KEY (userID)
    REFERENCES Users(userID) ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE CartItems (
  cartItemID INT AUTO_INCREMENT PRIMARY KEY,
  cartID     INT NOT NULL,
  productID  INT NOT NULL,
  cart_qty   INT NOT NULL,
  CONSTRAINT fk_ci_cart FOREIGN KEY (cartID)
    REFERENCES ShoppingCart(cartID) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_ci_product FOREIGN KEY (productID)
    REFERENCES Products(productID) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT chk_cart_qty CHECK (cart_qty > 0)
);

-- 7. Orders, OrderLine, Payments (Empty)
CREATE TABLE Orders (
  orderID      INT AUTO_INCREMENT PRIMARY KEY,
  userID       INT           NOT NULL,
  AddressID    INT           NOT NULL,
  total_amount DECIMAL(10,2) NOT NULL,
  `date`       DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
  status       ENUM('To Ship', 'To Receive', 'Completed', 'Cancelled') NOT NULL DEFAULT 'To Ship',
  CONSTRAINT fk_order_user FOREIGN KEY (userID)
    REFERENCES Users(userID) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT fk_order_address FOREIGN KEY (AddressID)
    REFERENCES Address(addressID) ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE OrderLine (
  orderID    INT           NOT NULL,
  productID  INT           NOT NULL,
  qty        INT           NOT NULL,
  unit_price DECIMAL(10,2) NOT NULL DEFAULT 200.00,
  PRIMARY KEY (orderID, productID),
  CONSTRAINT fk_ol_order FOREIGN KEY (orderID)
    REFERENCES Orders(orderID) ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT fk_ol_product FOREIGN KEY (productID)
    REFERENCES Products(productID) ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT chk_ol_qty CHECK (qty > 0)
);

CREATE TABLE Payments (
  paymentID        INT AUTO_INCREMENT PRIMARY KEY,
  orderID          INT           NOT NULL UNIQUE,
  payment_method   VARCHAR(30)   NOT NULL DEFAULT 'QRPh',
  amount           DECIMAL(10,2) NOT NULL,
  payment_date     DATE          NOT NULL,
  proof_of_payment VARCHAR(255)  NOT NULL,
  payment_status   ENUM('Pending', 'Verified', 'Rejected') NOT NULL DEFAULT 'Pending',
  CONSTRAINT fk_payment_order FOREIGN KEY (orderID)
    REFERENCES Orders(orderID) ON UPDATE CASCADE ON DELETE CASCADE
);
