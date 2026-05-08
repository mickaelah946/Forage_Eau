-- Données test - exécutées APRÈS création des tables par Hibernate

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

-- Historique des Statuts
INSERT INTO statut_demande (date_changement, commentaire, id_demande, id_statut) VALUES (CURRENT_TIMESTAMP, 'Demande enregistrée', 1, 1);
INSERT INTO statut_demande (date_changement, commentaire, id_demande, id_statut) VALUES (DATEADD(DAY, 2, CURRENT_TIMESTAMP), 'Évaluation en cours', 1, 2);
INSERT INTO statut_demande (date_changement, commentaire, id_demande, id_statut) VALUES (CURRENT_TIMESTAMP, 'Demande reçue', 2, 1);
INSERT INTO statut_demande (date_changement, commentaire, id_demande, id_statut) VALUES (DATEADD(DAY, 1, CURRENT_TIMESTAMP), 'Travaux débutent', 2, 2);
INSERT INTO statut_demande (date_changement, commentaire, id_demande, id_statut) VALUES (CURRENT_TIMESTAMP, 'Demande initiale', 3, 1);
INSERT INTO statut_demande (date_changement, commentaire, id_demande, id_statut) VALUES (CURRENT_TIMESTAMP, 'Demande initiale', 4, 1);

-- Devis (Quotes)
INSERT INTO devis (reference, date_devis, detail, id_client, id_demande) VALUES ('DEVIS-001', CURRENT_DATE, 'Forage puits eau', 1, 1);
INSERT INTO devis (reference, date_devis, detail, id_client, id_demande) VALUES ('DEVIS-002', CURRENT_DATE, 'Forage eau souterraine', 2, 2);
INSERT INTO devis (reference, date_devis, detail, id_client, id_demande) VALUES ('DEVIS-003', CURRENT_DATE, 'Forage profond', 3, 3);
INSERT INTO devis (reference, date_devis, detail, id_client, id_demande) VALUES ('DEVIS-004', CURRENT_DATE, 'Forage standard', 4, 4);

-- Détails Devis (Quote Items)
-- Devis 1
INSERT INTO detail_devis (designation, quantite, prix_unitaire, montant, id_devis) VALUES ('Forage 100m', 1, 5000000, 5000000, 1);
INSERT INTO detail_devis (designation, quantite, prix_unitaire, montant, id_devis) VALUES ('Tuyauterie PVC', 100, 50000, 5000000, 1);
INSERT INTO detail_devis (designation, quantite, prix_unitaire, montant, id_devis) VALUES ('Pompe immergée', 1, 2000000, 2000000, 1);

-- Devis 2
INSERT INTO detail_devis (designation, quantite, prix_unitaire, montant, id_devis) VALUES ('Forage 150m', 1, 7500000, 7500000, 2);
INSERT INTO detail_devis (designation, quantite, prix_unitaire, montant, id_devis) VALUES ('Tuyauterie acier', 150, 80000, 12000000, 2);
INSERT INTO detail_devis (designation, quantite, prix_unitaire, montant, id_devis) VALUES ('Débit mètre', 1, 1500000, 1500000, 2);

-- Devis 3
INSERT INTO detail_devis (designation, quantite, prix_unitaire, montant, id_devis) VALUES ('Forage 200m', 1, 10000000, 10000000, 3);
INSERT INTO detail_devis (designation, quantite, prix_unitaire, montant, id_devis) VALUES ('Main d''œuvre forage', 20, 100000, 2000000, 3);
INSERT INTO detail_devis (designation, quantite, prix_unitaire, montant, id_devis) VALUES ('Casing acier', 100, 50000, 5000000, 3);

-- Devis 4
INSERT INTO detail_devis (designation, quantite, prix_unitaire, montant, id_devis) VALUES ('Forage 80m', 1, 4000000, 4000000, 4);
INSERT INTO detail_devis (designation, quantite, prix_unitaire, montant, id_devis) VALUES ('Tuyauterie PVC', 80, 50000, 4000000, 4);
INSERT INTO detail_devis (designation, quantite, prix_unitaire, montant, id_devis) VALUES ('Installation', 1, 1000000, 1000000, 4);
