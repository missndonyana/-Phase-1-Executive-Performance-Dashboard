-- data.sql
-- Mocking baseline data since CSVs weren't provided in full, plus the required additions.

-- 1. Baseline Suppliers
INSERT INTO Suppliers (supplier_id, farm_name, region) VALUES
(1, 'Karoo Sunshine Farms', 'Western Cape'),
(2, 'Eastern Cape Organics', 'Eastern Cape'),
(3, 'Northern Cape Agri', 'Northern Cape'),
(4, 'Stellenbosch Harvest', 'Western Cape'),
(5, 'Addo Fresh', 'Eastern Cape')
ON CONFLICT DO NOTHING;

-- 2. Baseline Orders (6 orders) + 4 additional orders = 10 total orders for Q4 2025
INSERT INTO Orders (order_id, supplier_id, order_date, total_price) VALUES
-- Baseline
(1, 1, '2025-10-05', 1500.00),
(2, 2, '2025-10-12', 2100.00),
(3, 3, '2025-10-15', 1800.00),
(4, 1, '2025-11-01', 2500.00),
(5, 4, '2025-11-10', 3200.00),
(6, 5, '2025-11-20', 1750.00),
-- Additional 4+ orders
(7, 2, '2025-12-01', 2200.00),
(8, 3, '2025-12-05', 1900.00),
(9, 4, '2025-12-10', 3100.00),
(10, 5, '2025-12-15', 2800.00),
(11, 1, '2025-12-20', 1600.00)
ON CONFLICT DO NOTHING;

-- 3. 3 Sales Targets (Western Cape, Eastern Cape, Northern Cape)
INSERT INTO Sales_Targets (region, quarter, target_amount) VALUES
('Western Cape', 'Q4-25', 8000.00),
('Eastern Cape', 'Q4-25', 6000.00),
('Northern Cape', 'Q4-25', 4000.00)
ON CONFLICT DO NOTHING;

-- 4. At least 5 harvest records
INSERT INTO Harvest_Log (supplier_id, crop_type, harvest_date, yield_kg) VALUES
(1, 'Tomatoes', '2025-10-01', 500.00),
(2, 'Potatoes', '2025-10-10', 1200.00),
(3, 'Carrots', '2025-10-15', 800.00),
(4, 'Apples', '2025-11-05', 2000.00),
(5, 'Oranges', '2025-11-15', 1500.00);

-- 5. Additional Certifications
INSERT INTO Certifications (supplier_id, certification_name, issue_date, expiry_date) VALUES
(1, 'GlobalG.A.P.', '2025-01-15', '2026-01-14'),
(2, 'Organic Certified', '2024-06-20', '2025-06-19'),
(3, 'FairTrade', '2025-03-10', '2026-03-09');
