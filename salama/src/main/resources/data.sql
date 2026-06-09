-- ========== INSERTION DES DONNÉES D'EXEMPLE ==========
-- Données de test pour Forage Eau

-- Régions
INSERT INTO region (libelle) VALUES ('Nord');
INSERT INTO region (libelle) VALUES ('Sud');
INSERT INTO region (libelle) VALUES ('Est');
INSERT INTO region (libelle) VALUES ('Ouest');
INSERT INTO region (libelle) VALUES ('Centre');

-- Districts
INSERT INTO district (libelle, id_region) VALUES ('Antananarivo Renivohitra', 1);
INSERT INTO district (libelle, id_region) VALUES ('Antananarivo Avaradrano', 1);
INSERT INTO district (libelle, id_region) VALUES ('Antsirabe I', 1);
INSERT INTO district (libelle, id_region) VALUES ('Toliara II', 2);
INSERT INTO district (libelle, id_region) VALUES ('Fianarantsoa', 2);
INSERT INTO district (libelle, id_region) VALUES ('Sambava', 3);
INSERT INTO district (libelle, id_region) VALUES ('Antalaha', 3);
INSERT INTO district (libelle, id_region) VALUES ('Mahajanga I', 4);
INSERT INTO district (libelle, id_region) VALUES ('Antsiranana II', 4);

-- Communes
INSERT INTO commune (libelle, id_district) VALUES ('Antananarivo', 1);
INSERT INTO commune (libelle, id_district) VALUES ('Alasora', 1);
INSERT INTO commune (libelle, id_district) VALUES ('Ankadiefitra', 2);
INSERT INTO commune (libelle, id_district) VALUES ('Ambohidratrimo', 2);
INSERT INTO commune (libelle, id_district) VALUES ('Antsirabe', 3);
INSERT INTO commune (libelle, id_district) VALUES ('Ergara', 3);
INSERT INTO commune (libelle, id_district) VALUES ('Toliara', 4);
INSERT INTO commune (libelle, id_district) VALUES ('Ampanihy', 4);
INSERT INTO commune (libelle, id_district) VALUES ('Fianarantsoa', 5);
INSERT INTO commune (libelle, id_district) VALUES ('Manakara', 5);

-- Clients
INSERT INTO client (nom, adresse, contact) VALUES ('Jean Dupont', '123 Rue de la Paix, Antananarivo', '+261 20 1234567');
INSERT INTO client (nom, adresse, contact) VALUES ('Marie Lemoine', '456 Avenue des Fleurs, Fianarantsoa', '+261 20 2345678');
INSERT INTO client (nom, adresse, contact) VALUES ('Pierre Martin', '789 Boulevard du Centre, Toliara', '+261 20 3456789');
INSERT INTO client (nom, adresse, contact) VALUES ('Sophie Bernard', '321 Rue de l''Est, Sambava', '+261 20 4567890');

-- Statuts
INSERT INTO statut (libelle) VALUES ('Nouvelle');
INSERT INTO statut (libelle) VALUES ('En cours');
INSERT INTO statut (libelle) VALUES ('Suspendue');
INSERT INTO statut (libelle) VALUES ('Terminée');
INSERT INTO statut (libelle) VALUES ('Rejetée');

-- Demandes
INSERT INTO demande (reference, lieu, id_client, id_commune) VALUES ('REF-001', 'Quartier Nord', 1, 1);
INSERT INTO demande (reference, lieu, id_client, id_commune) VALUES ('REF-002', 'Zone Rurale', 2, 5);
INSERT INTO demande (reference, lieu, id_client, id_commune) VALUES ('REF-003', 'Banlieue Est', 3, 9);
INSERT INTO demande (reference, lieu, id_client, id_commune) VALUES ('REF-004', 'Centre-ville', 4, 2);

-- Historique des Statuts (Statut_Demande)
INSERT INTO statut_demande (date_changement, commentaire, id_demande, id_statut) VALUES (CURRENT_TIMESTAMP, 'Demande enregistrée', 1, 1);
INSERT INTO statut_demande (date_changement, commentaire, id_demande, id_statut) VALUES (DATE_ADD(CURRENT_TIMESTAMP, INTERVAL 2 DAY), 'Évaluation en cours', 1, 2);
INSERT INTO statut_demande (date_changement, commentaire, id_demande, id_statut) VALUES (CURRENT_TIMESTAMP, 'Demande reçue', 2, 1);
INSERT INTO statut_demande (date_changement, commentaire, id_demande, id_statut) VALUES (DATE_ADD(CURRENT_TIMESTAMP, INTERVAL 1 DAY), 'Travaux débutent', 2, 2);
INSERT INTO statut_demande (date_changement, commentaire, id_demande, id_statut) VALUES (CURRENT_TIMESTAMP, 'Demande initiale', 3, 1);
INSERT INTO statut_demande (date_changement, commentaire, id_demande, id_statut) VALUES (CURRENT_TIMESTAMP, 'Demande initiale', 4, 1);

-- Devis (Partie 2)
INSERT INTO devis (reference, date_devis, detail, id_client, id_demande) VALUES ('DEVIS-001', CURDATE(), 'Étude de faisabilité pour forage d''eau', 1, 1);
INSERT INTO devis (reference, date_devis, detail, id_client, id_demande) VALUES ('DEVIS-002', CURDATE(), 'Réalisation complète du forage', 1, 1);
INSERT INTO devis (reference, date_devis, detail, id_client, id_demande) VALUES ('DEVIS-003', DATE_ADD(CURDATE(), INTERVAL 1 DAY), 'Forage et équipement complet', 2, 2);
INSERT INTO devis (reference, date_devis, detail, id_client, id_demande) VALUES ('DEVIS-004', DATE_ADD(CURDATE(), INTERVAL 2 DAY), 'Étude hydrogéologique', 3, 3);

-- Détails des Devis (Detail_Devis)
-- DEVIS-001: Étude de faisabilité
INSERT INTO detail_devis (designation, quantite, prix_unitaire, montant, id_devis) VALUES ('Étude hydrogéologique complète', 1, 500000.00, 500000.00, 1);
INSERT INTO detail_devis (designation, quantite, prix_unitaire, montant, id_devis) VALUES ('Analyse de l''eau', 3, 50000.00, 150000.00, 1);
INSERT INTO detail_devis (designation, quantite, prix_unitaire, montant, id_devis) VALUES ('Rapport technique', 1, 100000.00, 100000.00, 1);

-- DEVIS-002: Réalisation complète
INSERT INTO detail_devis (designation, quantite, prix_unitaire, montant, id_devis) VALUES ('Forage 100 mètres', 1, 2000000.00, 2000000.00, 2);
INSERT INTO detail_devis (designation, quantite, prix_unitaire, montant, id_devis) VALUES ('Tuyauterie PVC 100mm', 100, 15000.00, 1500000.00, 2);
INSERT INTO detail_devis (designation, quantite, prix_unitaire, montant, id_devis) VALUES ('Pompe immergée 5kW', 1, 800000.00, 800000.00, 2);
INSERT INTO detail_devis (designation, quantite, prix_unitaire, montant, id_devis) VALUES ('Installation et mise en service', 1, 500000.00, 500000.00, 2);

-- DEVIS-003: Forage et équipement
INSERT INTO detail_devis (designation, quantite, prix_unitaire, montant, id_devis) VALUES ('Forage 80 mètres', 1, 1600000.00, 1600000.00, 3);
INSERT INTO detail_devis (designation, quantite, prix_unitaire, montant, id_devis) VALUES ('Tuyauterie PVC 75mm', 80, 12000.00, 960000.00, 3);
INSERT INTO detail_devis (designation, quantite, prix_unitaire, montant, id_devis) VALUES ('Pompe immergée 3kW', 1, 500000.00, 500000.00, 3);
INSERT INTO detail_devis (designation, quantite, prix_unitaire, montant, id_devis) VALUES ('Raccords et accessoires', 1, 300000.00, 300000.00, 3);

-- DEVIS-004: Étude hydrogéologique
INSERT INTO detail_devis (designation, quantite, prix_unitaire, montant, id_devis) VALUES ('Étude hydrogéologique complète', 1, 750000.00, 750000.00, 4);
INSERT INTO detail_devis (designation, quantite, prix_unitaire, montant, id_devis) VALUES ('Sondages géotechniques', 2, 200000.00, 400000.00, 4);
INSERT INTO detail_devis (designation, quantite, prix_unitaire, montant, id_devis) VALUES ('Rapport et recommandations', 1, 150000.00, 150000.00, 4);

-- ========== 3. VÉRIFICATION ==========
-- SELECT COUNT(*) as total_regions FROM region;
-- SELECT COUNT(*) as total_clients FROM client;
-- SELECT COUNT(*) as total_devis FROM devis;
-- SELECT COUNT(*) as total_detail_devis FROM detail_devis;
