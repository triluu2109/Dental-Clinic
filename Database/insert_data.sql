-- Insert into Dental_Prosthetics table
INSERT INTO Dental_Prosthetics (category, type, material, price) VALUES
('Rang Su Don', 'Kim Loai', 'Metal', 3000000),
('Rang Su Don', 'Titan', 'Titanium', 6000000),
('Rang Su Don', 'Zirco', 'Zirconium', 12000000),
('Rang Su Don', 'Bio HPP', 'Bio HPP', 16000000),
('Gia rang su bat vit tren Multi Unit', 'Tru phuc hinh Multi Unit', 'N/A', 20000000),
('Abutment Zirconia', 'Zirconia', 'Zirconium', 4400000);

-- Insert into Implants table
INSERT INTO Implants (implant_type, manufacturer, price) VALUES
('Cay Ghep 1 Tru Implant', 'OSSTEM (KOREA)', 30000000),
('Cay Ghep 1 Tru Implant', 'RITTER (GERMANY)', 40000000),
('Cay Ghep 1 Tru Implant', 'SIC (SWISS/GERMANY)', 40000000),
('Cay Ghep 1 Tru Implant', 'NOBEL BIOCARE (USA/SWEDEN)', 48000000),
('Cay Ghep 1 Tru Implant', 'NOBEL ACTIVE/PARALLEL (USA/SWEDEN)', 58000000),
('Cay Ghep 1 Tru Implant', 'STRAUMANN SLActive (SWISS)', 64000000),
('Cay Ghep 1 Tru Implant', 'NOBEL TiUltra - ACTIVE/PARALLEL (USA/SWEDEN)', 64000000),
('Cay Ghep 1 Tru Implant', 'STRAUMANN BLX (SWISS)', 70000000),
('Cay Ghep 1 Tru Implant', 'Implant Zygoma NOBEL (USA)', 100000000);

-- Insert into Surgery_Procedures table
INSERT INTO Surgery_Procedures (procedure_name, cost, unit) VALUES
('Nho rang cua, rang nanh', 100000, 'Cai'),
('Nho rang coi nho', 120000, 'Cai'),
('Nho rang coi lon tren', 140000, 'Cai'),
('Nho rang coi lon duoi', 180000, 'Cai'),
('Nho rang lung lay', 100000, 'Cai'),
('Nho chan rang vinh vien', 120000, 'Cai'),
('Khau o rang', 100000, 'Cai'),
('Rang khon moc lech nho tieu phau', 600000, 'Cai'),
('Phau thuat dieu chinh xuong o rang', 400000, 'Cai'),
('Phau thuat cat chop', 600000, 'Cai'),
('Cao voi rang', 100000, '2 ham'),
('Dieu tri viem nha chu khong phau thuat', 200000, 'Vung ham'),
('Phau thuat lat vat lam sach', 200000, 'Lan'),
('Phau thuat nuou', 1000000, 'Rang');
