CREATE EXTENSION IF NOT EXISTS pgcrypto;

INSERT INTO users (username, email, password, balance) 	VALUES

	    ('Theo', 'theo@example.com', crypt('Test123!', gen_salt('bf')), 500.00),
	    ('Paul', 'paul@example.com', crypt('Test123!', gen_salt('bf')), 250.50),
	    ('Lucas', 'lucas@example.com', crypt('Test123!', gen_salt('bf')), 120.00),
	    ('Emma', 'emma@example.com', crypt('Test123!', gen_salt('bf')), 850.75),
	    ('Hugo', 'hugo@example.com', crypt('Test123!', gen_salt('bf')), 15.00),
	    ('Chloe', 'chloe@example.com', crypt('Test123!', gen_salt('bf')), 0.00),
	    ('Louis', 'louis@example.com', crypt('Test123!', gen_salt('bf')), 1500.00),
	    ('Jade', 'jade@example.com', crypt('Test123!', gen_salt('bf')), 75.25),
	    ('Nathan', 'nathan@example.com', crypt('Test123!', gen_salt('bf')), 320.00),
	    ('Lea', 'lea@example.com', crypt('Test123!', gen_salt('bf')), 0.00);


INSERT INTO transactions (sender, receiver, description, amount)
VALUES
    (1, 2, 'Restaurant', 25.50),
    (2, 1, 'Remboursement courses', 12.00),
    (3, 4, 'Cinema', 15.00),
    (4, 3, 'Cadeau anniversaire', 40.00),
    (1, 3, 'Pizza', 18.50),
    (5, 2, 'Cafe', 3.50),
    (7, 8, 'Concert', 65.00),
    (8, 7, 'Transport', 20.00),
    (9, 1, 'Location vacances', 150.00),
    (1, 4, 'Courses', 35.25),
    (2, 5, 'Dejeuner', 12.50),
    (3, 1, 'Remboursement', 22.00),
    (4, 7, 'Hotel', 120.00),
    (7, 4, 'Essence', 45.00),
    (8, 9, 'Sortie', 28.00),
    (9, 8, 'Restaurant', 32.50),
    (1, 2, 'Bowling', 14.00),
    (2, 3, 'Cadeau commun', 50.00),
    (3, 4, 'Abonnement', 10.99),
    (4, 1, 'Remboursement', 75.00),
    (5, 1, 'Boulangerie', 4.20),
    (7, 9, 'Billets de train', 89.90),
    (9, 7, 'Parking', 8.00),
    (4, 8, 'Shopping', 110.00),
    (8, 4, 'Petit dejeuner', 9.50),
    (5, 2, 'Boisson', 2.50),
    (1, 3, 'Jeu video', 29.99),
    (3, 1, 'Remboursement jeu', 15.00),
    (7, 8, 'Weekend', 300.00),
    (9, 1, NULL, 5.00);


INSERT INTO contacts (user1, user2)
VALUES
    (1, 2),
    (1, 3),
    (1, 4),
    (2, 1),
    (2, 3),
    (2, 5),
    (3, 1),
    (3, 4),
    (4, 1),
    (4, 3),
    (4, 7),
    (4, 8),
    (5, 1),
    (5, 2),
    (7, 4),
    (7, 8),
    (7, 9),
    (8, 4),
    (9, 1),
    (9, 7);