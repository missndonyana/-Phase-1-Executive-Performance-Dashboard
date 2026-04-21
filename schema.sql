-- schema.sql
-- Extension for Karoo Agricultural Database

-- Baseline Tables (assuming they didn't exist or need to be recreated)
CREATE TABLE IF NOT EXISTS Suppliers (
    supplier_id SERIAL PRIMARY KEY,
    farm_name VARCHAR(100) NOT NULL,
    region VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS Orders (
    order_id SERIAL PRIMARY KEY,
    supplier_id INT REFERENCES Suppliers(supplier_id),
    order_date DATE NOT NULL,
    total_price DECIMAL(12,2) NOT NULL
);

-- New Tables for Q4 Performance Report

CREATE TABLE IF NOT EXISTS Sales_Targets (
    region VARCHAR(50) NOT NULL,
    quarter VARCHAR(6) NOT NULL,
    target_amount DECIMAL(12,2) NOT NULL,
    PRIMARY KEY (region, quarter)
);

CREATE TABLE IF NOT EXISTS Certifications (
    cert_id SERIAL PRIMARY KEY,
    supplier_id INT NOT NULL,
    certification_name VARCHAR(100) NOT NULL,
    issue_date DATE NOT NULL,
    expiry_date DATE,
    FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id),
    UNIQUE (supplier_id, certification_name)
);

CREATE TABLE IF NOT EXISTS Harvest_Log (
    harvest_id SERIAL PRIMARY KEY,
    supplier_id INT NOT NULL,
    crop_type VARCHAR(50) NOT NULL,
    harvest_date DATE NOT NULL,
    yield_kg DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (supplier_id) REFERENCES Suppliers(supplier_id)
);
