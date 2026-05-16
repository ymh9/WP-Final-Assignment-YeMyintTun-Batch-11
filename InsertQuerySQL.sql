INSERT INTO [Role] ([RoleDescription], [ProgramPermission], [RegisteredSince]) VALUES
('Administrator', 'A', GETDATE()),
('Doctor', 'D', GETDATE()),
('Nurse', 'N', GETDATE()),
('Operator', 'O', GETDATE());


INSERT INTO [Person] ([PersonNo], [PersonType], [FullName], [Qualification], [Specializing], [StreetName], [Block], [Township], [City], [RegisteredSince]) VALUES
('P001', 'D', 'Dr. Myat Kyaw', 'MD, FRCSEd', 'Cardiology', 'Maple St', 'A1', 'Sanchaung', 'Yangon', GETDATE()),
('P002', 'N', 'Nurse Khin', 'BSc Nursing', NULL, 'Oak Ave', 'B2', 'Latha', 'Yangon', GETDATE()),
('P003', 'O', 'Ko Aung', 'B.A.', NULL, 'Pine Ln', 'C3', 'Kyauktada', 'Yangon', GETDATE()),
('P004', 'A', 'Ma Su', 'MBA', NULL, 'Birch Rd', 'D4', 'Pabedan', 'Yangon', GETDATE());

INSERT INTO [User] ([UserCode], [PersonNo], [Password], [RegisteredSince]) VALUES
('admin', 'P004', '0192023a7bbd73250516f069df18b500', GETDATE()),
('drmyat', 'P001', '703b02a2a8bb363f50386bb338892471', GETDATE()),
('n_khin', 'P002', 'f1a89f6f9e93ed813dded0135b82833d', GETDATE()),
('op_aung', 'P003', '1276f7ffe1197b27829a08e91c00e0a6', GETDATE());

INSERT INTO [UserRole] ([UserID], [RoleID]) VALUES
(2, 2),
(1, 1),
(3, 3), 
(4, 4);

INSERT INTO [Program] ([ProgramName], [Route], [Params], [RegisteredSince]) VALUES
('User Management', '/admin/users', NULL, GETDATE()),
('Patient Registration', '/opd/register', NULL, GETDATE()),
('Vitals Entry', '/vitals/entry', NULL, GETDATE()),
('Doctor Consultation', '/doctor/consult', NULL, GETDATE());

INSERT INTO [ProgramRole] ([ProgramID], [RoleID]) VALUES
(1, 1), 
(2, 2), 
(2, 3), 
(2, 4), 
(3, 3), 
(4, 2);

INSERT INTO [Patient] ([PatientNo], [FullName], [DOB], [Age], [Sex], [BloodGroup], [Alergy], [FatherName], [SpouseName], [StreetName], [Block], [Township], [City], [RegisteredSince]) VALUES
('PAT001', 'U Hla Tun', '1970-05-15', 55, 'M', 'O+', 'Penicillin', 'U Maung Maung', 'Daw Su Su', 'Myo St', 'B-10', 'Bahan', 'Yangon', GETDATE()),
('PAT002', 'Daw Mya Htay', '1985-11-20', 40, 'F', 'A-', 'None', 'U Tun Lwin', 'U Ko Lay', 'Shwe Gon St', 'A-05', 'Tamwe', 'Yangon', GETDATE()),
('PAT003', 'Ma Aye Mon', '1995-02-01', 30, 'F', 'B+', 'Ibuprofen', 'U Thein Zaw', NULL, '4th St', 'C-02', 'Hlaing', 'Yangon', GETDATE()), 
('PAT004', 'Ko Sithu', '2000-08-10', 25, 'M', 'AB', 'None', 'U Kyaw Swar', 'Ma Eaindra', 'Yar St', 'D-15', 'Insein', 'Yangon', GETDATE()),
('PAT005', 'U Win Shein', '1960-01-01', 65, 'M', 'O-', 'Latex', 'U Htay Aung', 'Daw Khin Hla', 'Bayintnaung St', 'E-08', 'Dagon', 'Yangon', GETDATE());

INSERT INTO [CostRate] ([CostCode], [CostName], [CostAmount], [CostType], [IorE], [AccountCode], [RegisteredSince]) VALUES
('OPD001', 'General Checkup Fee', 15000.00, 'OPD', 'I', '4001', GETDATE()),
('LAB001', 'Full Blood Count', 25000.00, 'LAB', 'I', '4002', GETDATE()),
('DRFEE01', 'Cardiologist Consultation', 50000.00, 'Doctor', 'I', '4003', GETDATE()),
('EXPRNT01', 'Printer Cartridge', 12000.00, 'OtherExpense', 'E', '5001', GETDATE()),
('OTFEE01', 'Minor Surgery Charge', 150000.00, 'OT', 'I', '4004', GETDATE());


INSERT INTO [PatientVital] ([BP], [Oximeter], [Weight], [RespRate], [Height], [OperatorNo], [DateTime]) VALUES
('120/80', 98.5, 75.2, 16, 170.5, 'P002', DATEADD(HOUR, -48, GETDATE())), 
('135/90', 97.0, 62.1, 18, 160.0, 'P002', DATEADD(HOUR, -24, GETDATE())), 
('110/70', 99.0, 55.0, 14, 168.0, 'P003', GETDATE()),                     
('150/100', 96.5, 88.0, 20, 175.0, 'P002', GETDATE());

INSERT INTO [PatientCheckInOut] ([PatientNo], [PatientVitalID], [DoctorNo], [CIN_TIME], [COUT_TIME], [DateTime], [isServed], [isBilled]) VALUES
('PAT001', 1, 'P001', '09:00:00', '10:00:00', DATEADD(DAY, -2, GETDATE()), 1, 1),
('PAT002', 2, 'P001', '10:30:00', '11:00:00', GETDATE(), 1, 1),
('PAT003', 3, 'P001', '11:00:00', '14:00:00', GETDATE(), 1, 1),
('PAT004', NULL, NULL, '12:00:00', '12:30:00', GETDATE(), 1, 0), 
('PAT005', 4, 'P001', '13:00:00', NULL, GETDATE(), 0, 0); 


INSERT INTO [IncomeBill] ([PatientNo], [TotalAmount], [OperatorNo], [DateTime], [IsPosted], [PostedDate]) VALUES
('PAT001', 90000.00, 'P003', DATEADD(DAY, -2, GETDATE()), 1, DATEADD(DAY, -1, GETDATE())), 
('PAT002', 65000.00, 'P003', GETDATE(), 0, NULL),                                           
('PAT003', 165000.00, 'P003', GETDATE(), 0, NULL),
('PAT004', 15000.00, 'P003', GETDATE(), 0, NULL);  

INSERT INTO [IncomeBillItem] ([IncomeBillID], [CostCode], [Amount]) VALUES
(1, 'OPD001', 15000.00), 
(1, 'DRFEE01', 50000.00), 
(1, 'LAB001', 25000.00),
(2, 'OPD001', 15000.00), 
(2, 'DRFEE01', 50000.00),
(3, 'OTFEE01', 150000.00), 
(3, 'OPD001', 15000.00),
(4, 'OPD001', 15000.00);

INSERT INTO [ExpenseBill] ([PatientNo], [TotalAmount], [OperatorNo], [DateTime], [IsPosted], [PostedDate]) VALUES
(NULL, 12000.00, 'P003', GETDATE(), 0, NULL);


INSERT INTO [ExpenseBillItem] ([ExpenseBillID], [CostCode], [Amount]) VALUES
(1, 'EXPRNT01', 12000.00);	


INSERT INTO [PostingTransaction] ([PDATE], [AccountCode], [Total], [OperatorNo], [CheckedPersonNo]) VALUES
(DATEADD(DAY, -1, GETDATE()), '4001', 15000.00, 'P003', 'P004'),
(DATEADD(DAY, -1, GETDATE()), '4003', 50000.00, 'P003', 'P004'),
(DATEADD(DAY, -1, GETDATE()), '4002', 25000.00, 'P003', 'P004');

INSERT INTO [PatientDocument] ([DocumentContent], [DocumentType]) VALUES
(0x53616D706C6542696E617279436F6E74656E74466F72464243,'FBC Result'),
(0x526566657272616C4C657474657242696E617279, 'Referral Letter');


INSERT INTO [PatientLabRecord] ([DateTime], [DoctorNo], [IncomeBillID], [isCollected], [PatientDocumentID]) VALUES
(DATEADD(DAY, -1, GETDATE()), 'P001', 1, 1, 1);


INSERT INTO [ClinicDocument] ([DocumentContent], [DocumentName]) VALUES
(0x506F6C69637944617461, 'Clinic Policy 2025');

INSERT INTO [TicketHeader] ([ClinicName], [HeaderLine1], [HeaderLine2], [HeaderLine3], [LabOPD]) VALUES
('Clinic A', '123 Main Street, Yangon', 'Phone: 09 xxx xxxx', 'Opening Hours: 9am-5pm', 'OPD'),
('Clinic A', 'LAB RESULTS', 'Certified and Accredited', 'Dr. Signature Required', 'LAB');


INSERT INTO [TicketFooter] ([ClinicName], [FooterLine1], [FooterLine2], [FooterLine3], [LabOPD]) VALUES
('Clinic A', 'Thank you for your visit.', 'Follow up in 7 days.', 'www.clinica.com', 'OPD'),
('Clinic A', 'Please consult your doctor.', 'Results are confidential.', 'Powered by DB System', 'LAB');


