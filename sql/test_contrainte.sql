-- Clé primaire en double
UPDATE users SET id = 2 WHERE id = 1;

-- Identifiant NULL
UPDATE users SET id = NULL WHERE id = 1;

-- Username NULL
UPDATE users SET username = NULL WHERE id = 1;

-- Email NULL
UPDATE users SET email = NULL WHERE id = 1;

-- Email en double
UPDATE users SET email = 'theo@example.com' WHERE id = 2;

-- Password NULL
UPDATE users SET password = NULL WHERE id = 1;

-- Balance NULL
UPDATE users SET balance = NULL WHERE id = 1;

-- Balance négative
UPDATE users SET balance = -50 WHERE id = 1;


												-- parti transaction

-- Clé primaire en double
UPDATE transactions SET id = 2 WHERE id = 1;

-- Identifiant NULL
UPDATE transactions SET id = NULL WHERE id = 1;

-- Sender NULL
UPDATE transactions SET sender = NULL WHERE id = 1;

-- Receiver NULL
UPDATE transactions SET receiver = NULL WHERE id = 1;

-- Sender inexistant
UPDATE transactions SET sender = 99999 WHERE id = 1;

-- Receiver inexistant
UPDATE transactions SET receiver = 99999 WHERE id = 1;

-- Montant NULL
UPDATE transactions SET amount = NULL WHERE id = 1;

-- Montant négatif
UPDATE transactions SET amount = -50 WHERE id = 1;

-- Montant égal à zéro
UPDATE transactions SET amount = 0 WHERE id = 1;

-- Transaction vers soi-même
UPDATE transactions SET receiver = sender WHERE id = 1;


												-- parti contacts

-- Contact en double
INSERT INTO contacts VALUES (1, 2);

-- User1 NULL
INSERT INTO contacts VALUES (NULL, 2);

-- User2 NULL
INSERT INTO contacts VALUES (1, NULL);

-- User1 inexistant
INSERT INTO contacts VALUES (99999, 2);

-- User2 inexistant
INSERT INTO contacts VALUES (1, 99999);

-- Ajout de soi-même
INSERT INTO contacts VALUES (1, 1);