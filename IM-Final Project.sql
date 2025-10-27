

CREATE TABLE Product (
    product_id int NOT NULL,
    produt_type varchar(50) NOT NULL,
    product_name varchar(255),
    price decimal (10,2),
    PRIMARY KEY (product_id)
)

CREATE TABLE Account (
    account_id INT NOT NULL,
    account_type VARCHAR2(20) CHECK (account_type IN ('admin', 'employee')),
    account_name VARCHAR2(100),
    PRIMARY KEY (account_id)
)

CREATE TABLE Transaction (
    reference_number INT NOT NULL,
    transaction_date DATE DEFAULT SYSDATE,
    customer_name VARCHAR2(100),
    account_id INT,
    PRIMARY KEY (reference_number),
    FOREIGN KEY (account_id) REFERENCES Account(account_id)
)

CREATE TABLE Sales (
    sales_id INT NOT NULL,
    reference_number int,
    product_id int,
    quantity int,
    unit_price decimal (10,2),
    subtotal_price decimal (10,2),
    PRIMARY KEY (sales_id),
    FOREIGN KEY (product_id) REFERENCES Product(product_id),
    FOREIGN KEY (reference_number) REFERENCES Transaction (reference_number)
)