-- Lab 04 seed data.
-- Deliberate edge cases:
--   * customers 2, 6, 10 have a NULL phone
--   * customer 9 has no account and no loan
--   * customer 10 has a loan but no account
--   * customer 4 has an account but no loan
--   * branch 7 has no accounts and no loans

INSERT INTO branch (branch_id, name, city) VALUES
    (1, 'Main Lagos',       'Lagos'),
    (2, 'Wuse',             'Abuja'),
    (3, 'Kano Central',     'Kano'),
    (4, 'Bodija',           'Ibadan'),
    (5, 'GRA Port Harcourt','Port Harcourt'),
    (6, 'Lekki',            'Lagos'),
    (7, 'Ikeja',            'Lagos');

INSERT INTO customer (customer_id, name, city, phone) VALUES
    (1,  'Ada Obi',      'Lagos',          '08011111111'),
    (2,  'Tunde Bello',  'Lagos',          NULL),
    (3,  'Chidi Eze',    'Abuja',          '08033333333'),
    (4,  'Funmi Ade',    'Lagos',          '08044444444'),
    (5,  'Musa Ibrahim', 'Abuja',          '08055555555'),
    (6,  'Ngozi Okafor', 'Kano',           NULL),
    (7,  'David Mark',   'Ibadan',         '08077777777'),
    (8,  'Amara Nwosu',  'Port Harcourt',  '08088888888'),
    (9,  'Kwame Mensah', 'Enugu',          '08099999999'),
    (10, 'Zara Ahmed',   'Abuja',          NULL);

INSERT INTO account (account_id, customer_id, branch_id, account_type, balance, opened_on) VALUES
    (1001, 1, 1, 'savings',  250000.00, '2020-01-15'),
    (1002, 2, 1, 'current',  120000.00, '2021-03-10'),
    (1003, 3, 2, 'savings',  500000.00, '2019-07-22'),
    (1004, 4, 6, 'savings',   75000.00, '2022-05-05'),
    (1005, 5, 2, 'current',  300000.00, '2020-11-30'),
    (1006, 6, 3, 'fixed',   1000000.00, '2018-09-01'),
    (1007, 7, 4, 'savings',   45000.00, '2023-01-20'),
    (1008, 1, 6, 'current',   60000.00, '2022-08-14'),
    (1009, 8, 5, 'savings',  900000.00, '2021-12-01'),
    (1010, 5, 2, 'savings',  150000.00, '2023-04-18');

INSERT INTO txn (txn_id, account_id, txn_time, amount, kind) VALUES
    (10001, 1001, '2024-01-02 10:00:00',  50000.00, 'credit'),
    (10002, 1001, '2024-01-05 14:30:00',  20000.00, 'debit'),
    (10003, 1001, '2024-01-10 09:15:00', 100000.00, 'credit'),
    (10004, 1002, '2024-01-03 11:00:00',  30000.00, 'debit'),
    (10005, 1002, '2024-01-08 16:45:00',  80000.00, 'credit'),
    (10006, 1003, '2024-01-04 12:00:00', 200000.00, 'credit'),
    (10007, 1003, '2024-01-12 10:30:00', 150000.00, 'debit'),
    (10008, 1004, '2024-01-06 08:45:00',  25000.00, 'credit'),
    (10009, 1004, '2024-01-15 17:20:00',  10000.00, 'debit'),
    (10010, 1005, '2024-01-07 13:10:00', 120000.00, 'credit'),
    (10011, 1005, '2024-01-18 15:00:00',  60000.00, 'debit'),
    (10012, 1006, '2024-01-09 09:00:00', 500000.00, 'credit'),
    (10013, 1006, '2024-01-20 11:30:00', 300000.00, 'debit'),
    (10014, 1007, '2024-01-11 10:15:00',  15000.00, 'credit'),
    (10015, 1007, '2024-01-22 14:00:00',   5000.00, 'debit'),
    (10016, 1008, '2024-01-13 12:45:00',  20000.00, 'credit'),
    (10017, 1008, '2024-01-24 16:30:00',  25000.00, 'debit'),
    (10018, 1009, '2024-01-14 09:30:00', 400000.00, 'credit'),
    (10019, 1009, '2024-01-25 10:00:00', 100000.00, 'debit'),
    (10020, 1010, '2024-01-16 11:15:00',  50000.00, 'credit'),
    (10021, 1010, '2024-01-26 13:45:00',  30000.00, 'debit'),
    (10022, 1001, '2024-02-01 10:00:00',  25000.00, 'credit'),
    (10023, 1002, '2024-02-02 11:30:00',  40000.00, 'debit'),
    (10024, 1003, '2024-02-03 09:45:00', 100000.00, 'credit'),
    (10025, 1004, '2024-02-04 15:15:00',  20000.00, 'debit'),
    (10026, 1005, '2024-02-05 12:00:00',  90000.00, 'credit'),
    (10027, 1006, '2024-02-06 14:30:00', 100000.00, 'debit'),
    (10028, 1007, '2024-02-07 16:00:00',  10000.00, 'credit'),
    (10029, 1008, '2024-02-08 09:00:00',  15000.00, 'debit'),
    (10030, 1009, '2024-02-09 10:30:00', 200000.00, 'credit');

INSERT INTO loan (loan_id, customer_id, branch_id, amount, status) VALUES
    (2001, 1,  1,  500000.00, 'active'),
    (2002, 3,  2, 1200000.00, 'active'),
    (2003, 5,  2,  300000.00, 'closed'),
    (2004, 7,  4,  200000.00, 'active'),
    (2005, 10, 2,  800000.00, 'defaulted'),
    (2006, 2,  6,  150000.00, 'active'),
    (2007, 6,  3,  400000.00, 'closed'),
    (2008, 8,  5,  600000.00, 'active');

-- Drill addition: a customer with an account in a different city from their own.
INSERT INTO account (account_id, customer_id, branch_id, account_type, balance, opened_on) VALUES
    (1011, 9, 2, 'savings', 200000.00, '2024-01-05');
