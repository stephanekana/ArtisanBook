-- ============================================================
--  ArtisanBook — Base de données complète
--  Développé par Stéphane Kana
--  Version 1.0 — Plateforme de réservation pour artisans
-- ============================================================

-- ============================================================
--  CONFIGURATION
-- ============================================================
SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;
SET time_zone = '+00:00';

-- ============================================================
--  TABLE : pays
--  Liste des pays couverts par la plateforme
-- ============================================================
CREATE TABLE IF NOT EXISTS pays (
    id          INT UNSIGNED     AUTO_INCREMENT PRIMARY KEY,
    code_iso    CHAR(2)          NOT NULL UNIQUE COMMENT 'Code ISO 3166-1 alpha-2',
    nom         VARCHAR(100)     NOT NULL,
    devise_code CHAR(3)          NOT NULL COMMENT 'Code ISO 4217',
    devise_sym  VARCHAR(10)      NOT NULL,
    region      ENUM('afrique','europe','amerique','asie','oceanie','moyen-orient') NOT NULL,
    actif       TINYINT(1)       NOT NULL DEFAULT 1,
    cree_le     DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Pays couverts par ArtisanBook';

INSERT INTO pays (code_iso, nom, devise_code, devise_sym, region) VALUES
('SN', 'Sénégal',            'XOF', 'F CFA',  'afrique'),
('CI', 'Côte d\'Ivoire',     'XOF', 'F CFA',  'afrique'),
('NG', 'Nigeria',            'NGN', '₦',      'afrique'),
('GH', 'Ghana',              'GHS', '₵',      'afrique'),
('MA', 'Maroc',              'MAD', 'MAD',    'afrique'),
('KE', 'Kenya',              'KES', 'KSh',    'afrique'),
('FR', 'France',             'EUR', '€',      'europe'),
('BE', 'Belgique',           'EUR', '€',      'europe'),
('CA', 'Canada',             'CAD', '$',      'amerique'),
('US', 'États-Unis',         'USD', '$',      'amerique'),
('BR', 'Brésil',             'BRL', 'R$',     'amerique'),
('AE', 'Émirats Arabes Unis','AED', 'AED',    'moyen-orient');

-- ============================================================
--  TABLE : categories
--  Catégories de métiers artisanaux
-- ============================================================
CREATE TABLE IF NOT EXISTS categories (
    id          INT UNSIGNED     AUTO_INCREMENT PRIMARY KEY,
    slug        VARCHAR(60)      NOT NULL UNIQUE,
    nom         VARCHAR(100)     NOT NULL,
    description TEXT,
    emoji       VARCHAR(10),
    couleur     VARCHAR(7)       COMMENT 'Hex color',
    actif       TINYINT(1)       NOT NULL DEFAULT 1,
    cree_le     DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Catégories de métiers';

INSERT INTO categories (slug, nom, description, emoji, couleur) VALUES
('coiffure',    'Coiffeurs & Salons de beauté', 'Coupes, tresses, soins capillaires, nail art', '💇‍♀️', '#e87bb5'),
('mecanique',   'Mécaniciens & Garages',        'Vidange, freins, diagnostic, carrosserie',    '🔧',    '#6aabf7'),
('couture',     'Tailleurs & Couturiers',        'Confection sur mesure, retouches, tenues',    '🪡',    '#6dd98a'),
('plomberie',   'Plombiers',                     'Fuites, installations, canalisations',        '🚰',    '#f0c97a'),
('electricite', 'Électriciens',                  'Câblage, tableaux, dépannages urgents',       '⚡',    '#ffa500'),
('maconnerie',  'Maçonnerie & BTP',              'Construction, rénovation, carrelage',         '🏗️',   '#a0a0a0'),
('peinture',    'Peintres',                      'Intérieur, extérieur, déco, ravalement',      '🎨',    '#ff6b6b'),
('menuiserie',  'Menuisiers',                    'Portes, fenêtres, meubles sur mesure',        '🪵',    '#d4a574'),
('jardinage',   'Jardiniers & Paysagistes',      'Entretien, création d\'espaces verts',        '🌱',    '#4caf50'),
('informatique','Techniciens Informatique',      'Réparation, installation, réseau',            '💻',    '#9c27b0');

-- ============================================================
--  TABLE : clients
--  Clients enregistrés sur la plateforme
-- ============================================================
CREATE TABLE IF NOT EXISTS clients (
    id              INT UNSIGNED     AUTO_INCREMENT PRIMARY KEY,
    uuid            CHAR(36)         NOT NULL UNIQUE DEFAULT (UUID()),
    prenom          VARCHAR(80)      NOT NULL,
    nom             VARCHAR(80)      NOT NULL,
    email           VARCHAR(180)     NOT NULL UNIQUE,
    telephone       VARCHAR(25)      NOT NULL,
    pays_id         INT UNSIGNED     NOT NULL,
    ville           VARCHAR(100),
    adresse         TEXT,
    photo_url       VARCHAR(500),
    statut          ENUM('actif','suspendu','supprime') NOT NULL DEFAULT 'actif',
    email_verifie   TINYINT(1)       NOT NULL DEFAULT 0,
    tel_verifie     TINYINT(1)       NOT NULL DEFAULT 0,
    total_rdv       INT UNSIGNED     NOT NULL DEFAULT 0,
    note_moyenne    DECIMAL(3,2)     DEFAULT NULL,
    langue          CHAR(5)          NOT NULL DEFAULT 'fr',
    newsletter      TINYINT(1)       NOT NULL DEFAULT 1,
    cree_le         DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP,
    mis_a_jour      DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (pays_id) REFERENCES pays(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Clients de la plateforme';

INSERT INTO clients (prenom, nom, email, telephone, pays_id, ville, email_verifie, tel_verifie, total_rdv) VALUES
('Awa',         'Fall',     'awa.fall@email.sn',    '+221 77 100 0001', 1, 'Dakar',      1, 1, 12),
('Moussa',      'Diallo',   'moussa@email.ci',      '+225 07 200 0002', 2, 'Abidjan',    1, 1, 8),
('Fatou',       'Mbaye',    'fatou.m@email.sn',     '+221 78 300 0003', 1, 'Saint-Louis',1, 0, 5),
('Jean-Baptiste','Koffi',   'jb.koffi@email.ci',    '+225 05 400 0004', 2, 'Bouaké',     1, 1, 21),
('Nadia',       'Benali',   'nadia.b@email.ma',     '+212 6 500 0005',  5, 'Casablanca', 1, 1, 3),
('Aïssatou',    'Barry',    'aissatou@email.gn',    '+224 6 600 0006',  1, 'Conakry',    0, 1, 2),
('Thomas',      'Nguyen',   'thomas.n@email.fr',    '+33 6 70 00 00 07',7, 'Paris',      1, 1, 7),
('Amara',       'Traoré',   'amara.t@email.ml',     '+223 7 800 0008',  1, 'Bamako',     1, 0, 15);

-- ============================================================
--  TABLE : artisans
--  Artisans inscrits sur la plateforme
-- ============================================================
CREATE TABLE IF NOT EXISTS artisans (
    id              INT UNSIGNED     AUTO_INCREMENT PRIMARY KEY,
    uuid            CHAR(36)         NOT NULL UNIQUE DEFAULT (UUID()),
    prenom          VARCHAR(80)      NOT NULL,
    nom             VARCHAR(80)      NOT NULL,
    nom_boutique    VARCHAR(150),
    email           VARCHAR(180)     NOT NULL UNIQUE,
    telephone       VARCHAR(25)      NOT NULL,
    pays_id         INT UNSIGNED     NOT NULL,
    categorie_id    INT UNSIGNED     NOT NULL,
    ville           VARCHAR(100),
    adresse         TEXT,
    description     TEXT,
    photo_url       VARCHAR(500),
    disponible_urgence TINYINT(1)   NOT NULL DEFAULT 0,
    verifie         TINYINT(1)       NOT NULL DEFAULT 0,
    certifie        TINYINT(1)       NOT NULL DEFAULT 0,
    statut          ENUM('actif','inactif','suspendu','en_attente') NOT NULL DEFAULT 'en_attente',
    abonnement      ENUM('gratuit','pro','entreprise') NOT NULL DEFAULT 'gratuit',
    note_moyenne    DECIMAL(3,2)     DEFAULT NULL,
    total_avis      INT UNSIGNED     NOT NULL DEFAULT 0,
    total_rdv       INT UNSIGNED     NOT NULL DEFAULT 0,
    chiffre_affaires DECIMAL(12,2)  NOT NULL DEFAULT 0.00,
    devise          CHAR(3)          NOT NULL DEFAULT 'XOF',
    cree_le         DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP,
    mis_a_jour      DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (pays_id) REFERENCES pays(id),
    FOREIGN KEY (categorie_id) REFERENCES categories(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Artisans de la plateforme';

INSERT INTO artisans (prenom, nom, nom_boutique, email, telephone, pays_id, categorie_id, ville, verifie, certifie, statut, abonnement, note_moyenne, total_avis, total_rdv, devise) VALUES
('Aminata', 'Diop',    'Salon Aminata',        'salon.aminata@email.sn', '+221 77 111 1111', 1, 1, 'Dakar',        1, 1, 'actif', 'pro',        4.90, 248, 312, 'XOF'),
('Moussa',  'Touré',   'Garage Moussa Auto',   'garage.moussa@email.ci', '+225 07 222 2222', 2, 2, 'Abidjan',      1, 1, 'actif', 'pro',        4.70, 182, 220, 'XOF'),
('Fatoumata','Koné',   'Atelier Fatoumata',    'atelier.fat@email.ng',   '+234 80 333 3333', 3, 3, 'Lagos',        1, 1, 'actif', 'pro',        5.00,  95, 140, 'NGN'),
('Awa',     'Sarr',    'Beauty House Awa',      'beauty.awa@email.gh',    '+233 24 444 4444', 4, 1, 'Accra',        1, 0, 'actif', 'gratuit',    4.60,  67,  80, 'GHS'),
('Karim',   'Idrissi', 'Auto Expert Karim',     'auto.karim@email.ma',    '+212 6 555 5555',  5, 2, 'Casablanca',   1, 1, 'actif', 'entreprise', 4.80, 203, 290, 'MAD'),
('Aïssatou','Camara',  'Mode Africaine Aïssatou','mode.ais@email.gn',    '+224 6 666 6666',  1, 3, 'Conakry',      1, 1, 'actif', 'pro',        4.70, 112, 155, 'XOF'),
('Ibrahima', 'Bah',    'Plomberie Ibou',        'plomb.ibou@email.sn',   '+221 76 777 7777', 1, 4, 'Dakar',        1, 0, 'actif', 'gratuit',    4.40,  38,  55, 'XOF'),
('Sophie',  'Martin',  'Electro Pro Paris',     'electro.soph@email.fr', '+33 6 88 88 88 88',7, 5, 'Paris',        1, 1, 'actif', 'pro',        4.90,  89, 110, 'EUR');

-- ============================================================
--  TABLE : horaires
--  Horaires d'ouverture des artisans par jour
-- ============================================================
CREATE TABLE IF NOT EXISTS horaires (
    id          INT UNSIGNED     AUTO_INCREMENT PRIMARY KEY,
    artisan_id  INT UNSIGNED     NOT NULL,
    jour        TINYINT UNSIGNED NOT NULL COMMENT '0=Lundi, 6=Dimanche',
    ouvert      TINYINT(1)       NOT NULL DEFAULT 1,
    heure_debut TIME             DEFAULT '08:00:00',
    heure_fin   TIME             DEFAULT '18:00:00',
    pause_debut TIME             DEFAULT NULL,
    pause_fin   TIME             DEFAULT NULL,
    UNIQUE KEY uq_artisan_jour (artisan_id, jour),
    FOREIGN KEY (artisan_id) REFERENCES artisans(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Horaires hebdomadaires des artisans';

-- Horaires pour Salon Aminata (artisan_id=1)
INSERT INTO horaires (artisan_id, jour, ouvert, heure_debut, heure_fin) VALUES
(1, 0, 1, '08:00', '19:00'),
(1, 1, 1, '08:00', '19:00'),
(1, 2, 1, '08:00', '19:00'),
(1, 3, 1, '08:00', '19:00'),
(1, 4, 1, '08:00', '19:00'),
(1, 5, 1, '09:00', '17:00'),
(1, 6, 0, '00:00', '00:00');

-- ============================================================
--  TABLE : services
--  Services proposés par les artisans
-- ============================================================
CREATE TABLE IF NOT EXISTS services (
    id              INT UNSIGNED     AUTO_INCREMENT PRIMARY KEY,
    artisan_id      INT UNSIGNED     NOT NULL,
    nom             VARCHAR(150)     NOT NULL,
    description     TEXT,
    prix            DECIMAL(10,2)    NOT NULL,
    devise          CHAR(3)          NOT NULL DEFAULT 'XOF',
    duree_minutes   SMALLINT UNSIGNED NOT NULL DEFAULT 60,
    actif           TINYINT(1)       NOT NULL DEFAULT 1,
    cree_le         DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (artisan_id) REFERENCES artisans(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Services proposés par les artisans';

INSERT INTO services (artisan_id, nom, prix, devise, duree_minutes) VALUES
(1, 'Coupe + Brushing',       3500,  'XOF', 60),
(1, 'Soin cuir chevelu',      2000,  'XOF', 45),
(1, 'Tresses naturelles',     8000,  'XOF', 120),
(1, 'Coloration',             6000,  'XOF', 90),
(2, 'Vidange + filtres',      15000, 'XOF', 45),
(2, 'Freins (2 roues)',       25000, 'XOF', 90),
(2, 'Diagnostic électronique',5000,  'XOF', 30),
(3, 'Robe sur mesure',        35000, 'NGN', 240),
(3, 'Retouche vêtement',      5000,  'NGN', 60),
(3, 'Costume complet',        80000, 'NGN', 480);

-- ============================================================
--  TABLE : reservations
--  Rendez-vous pris par les clients avec les artisans
-- ============================================================
CREATE TABLE IF NOT EXISTS reservations (
    id              INT UNSIGNED     AUTO_INCREMENT PRIMARY KEY,
    reference       VARCHAR(20)      NOT NULL UNIQUE COMMENT 'Référence lisible ex: RDV-2025-001234',
    client_id       INT UNSIGNED     NOT NULL,
    artisan_id      INT UNSIGNED     NOT NULL,
    service_id      INT UNSIGNED,
    date_rdv        DATE             NOT NULL,
    heure_debut     TIME             NOT NULL,
    heure_fin       TIME             NOT NULL,
    statut          ENUM('en_attente','confirme','en_cours','termine','annule_client','annule_artisan','no_show') NOT NULL DEFAULT 'en_attente',
    note_client     TEXT             COMMENT 'Demandes spéciales du client',
    prix_final      DECIMAL(10,2)    NOT NULL DEFAULT 0.00,
    devise          CHAR(3)          NOT NULL DEFAULT 'XOF',
    rappel_sms_envoye TINYINT(1)    NOT NULL DEFAULT 0,
    rappel_24h_envoye TINYINT(1)    NOT NULL DEFAULT 0,
    rappel_1h_envoye  TINYINT(1)    NOT NULL DEFAULT 0,
    paye            TINYINT(1)       NOT NULL DEFAULT 0,
    mode_paiement   ENUM('mobile_money','carte','especes','virement','crypto') DEFAULT NULL,
    cree_le         DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP,
    mis_a_jour      DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (client_id)  REFERENCES clients(id),
    FOREIGN KEY (artisan_id) REFERENCES artisans(id),
    FOREIGN KEY (service_id) REFERENCES services(id),
    INDEX idx_date_rdv   (date_rdv),
    INDEX idx_artisan    (artisan_id, date_rdv),
    INDEX idx_client     (client_id),
    INDEX idx_statut     (statut)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Réservations et rendez-vous';

-- Quelques réservations de démonstration
INSERT INTO reservations (reference, client_id, artisan_id, service_id, date_rdv, heure_debut, heure_fin, statut, prix_final, devise, paye, mode_paiement, rappel_sms_envoye, rappel_24h_envoye, rappel_1h_envoye) VALUES
('RDV-2025-000001', 1, 1, 1, '2025-01-15', '09:00', '10:00', 'termine',  3500,  'XOF', 1, 'mobile_money', 1, 1, 1),
('RDV-2025-000002', 2, 2, 5, '2025-01-16', '10:00', '10:45','termine',  15000, 'XOF', 1, 'especes',      1, 1, 1),
('RDV-2025-000003', 3, 1, 3, '2025-01-17', '14:00', '16:00','termine',  8000,  'XOF', 1, 'mobile_money', 1, 1, 1),
('RDV-2025-000004', 4, 5, 7, '2025-01-20', '09:30', '10:00','confirme', 5000,  'MAD', 0, NULL,           1, 0, 0),
('RDV-2025-000005', 1, 3, 8, '2025-01-22', '10:00', '14:00','confirme', 35000, 'NGN', 0, NULL,           1, 0, 0),
('RDV-2025-000006', 5, 8, NULL,'2025-01-23','11:00', '12:00','en_attente',0,   'EUR', 0, NULL,           0, 0, 0),
('RDV-2025-000007', 8, 1, 2, '2025-01-24', '15:30', '16:15','termine',  2000,  'XOF', 1, 'mobile_money', 1, 1, 1),
('RDV-2025-000008', 7, 8, NULL,'2025-01-25','09:00', '10:00','annule_client',0,'EUR', 0, NULL,           1, 1, 0);

-- ============================================================
--  TABLE : avis
--  Notes et commentaires des clients sur les artisans
-- ============================================================
CREATE TABLE IF NOT EXISTS avis (
    id              INT UNSIGNED     AUTO_INCREMENT PRIMARY KEY,
    reservation_id  INT UNSIGNED     NOT NULL UNIQUE,
    client_id       INT UNSIGNED     NOT NULL,
    artisan_id      INT UNSIGNED     NOT NULL,
    note            TINYINT UNSIGNED NOT NULL CHECK (note BETWEEN 1 AND 5),
    commentaire     TEXT,
    reponse_artisan TEXT,
    verifie         TINYINT(1)       NOT NULL DEFAULT 0,
    visible         TINYINT(1)       NOT NULL DEFAULT 1,
    cree_le         DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (reservation_id) REFERENCES reservations(id),
    FOREIGN KEY (client_id)      REFERENCES clients(id),
    FOREIGN KEY (artisan_id)     REFERENCES artisans(id),
    INDEX idx_artisan_note (artisan_id, note)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Avis clients sur les artisans';

INSERT INTO avis (reservation_id, client_id, artisan_id, note, commentaire, reponse_artisan, verifie, visible) VALUES
(1, 1, 1, 5, 'Service excellent ! Aminata est très professionnelle et le salon est propre. Je reviendrai sans hésiter.', 'Merci beaucoup Awa, c\'est toujours un plaisir de vous accueillir !', 1, 1),
(2, 2, 2, 5, 'Moussa a diagnostiqué et réparé ma voiture en moins d\'une heure. Tarif honnête, je recommande.', NULL, 1, 1),
(3, 3, 1, 4, 'Tresses magnifiques, durée un peu longue mais le résultat en vaut la peine.', 'Merci pour votre avis ! Pour les grandes tresses, le temps est normal. À bientôt !', 1, 1),
(7, 8, 1, 5, 'Soin capillaire de grande qualité. Ma tête se sentait revigorée après. Super !', NULL, 1, 1);

-- ============================================================
--  TABLE : sms_rappels
--  Journal de tous les SMS envoyés via la plateforme
-- ============================================================
CREATE TABLE IF NOT EXISTS sms_rappels (
    id              INT UNSIGNED     AUTO_INCREMENT PRIMARY KEY,
    reservation_id  INT UNSIGNED     NOT NULL,
    destinataire    VARCHAR(25)      NOT NULL,
    type_rappel     ENUM('confirmation','rappel_24h','rappel_1h','annulation','personnalise') NOT NULL,
    message         TEXT             NOT NULL,
    statut_envoi    ENUM('envoye','echec','en_attente') NOT NULL DEFAULT 'en_attente',
    fournisseur     VARCHAR(50)      DEFAULT 'twilio',
    message_id_ext  VARCHAR(200)     COMMENT 'ID retourné par le fournisseur SMS',
    cout            DECIMAL(8,5)     DEFAULT 0.00 COMMENT 'Coût en USD',
    envoye_le       DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (reservation_id) REFERENCES reservations(id),
    INDEX idx_reservation (reservation_id),
    INDEX idx_statut (statut_envoi)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Journal des SMS de rappel envoyés';

INSERT INTO sms_rappels (reservation_id, destinataire, type_rappel, message, statut_envoi, cout) VALUES
(1, '+221771000001', 'confirmation', 'ArtisanBook : Votre RDV avec Salon Aminata est confirmé pour le 15 jan. à 09h00. Réf: RDV-2025-000001', 'envoye', 0.00850),
(1, '+221771000001', 'rappel_24h',   'ArtisanBook : Rappel - Votre RDV demain à 09h00 avec Salon Aminata. Code: RDV-2025-000001', 'envoye', 0.00850),
(2, '+225072000002', 'confirmation', 'ArtisanBook : RDV confirmé avec Garage Moussa Auto le 16 jan. à 10h00. Réf: RDV-2025-000002', 'envoye', 0.00920),
(3, '+221783000003', 'confirmation', 'ArtisanBook : Votre RDV avec Salon Aminata est confirmé pour le 17 jan. à 14h00. Réf: RDV-2025-000003', 'envoye', 0.00850);

-- ============================================================
--  TABLE : paiements
--  Transactions de paiement
-- ============================================================
CREATE TABLE IF NOT EXISTS paiements (
    id              INT UNSIGNED     AUTO_INCREMENT PRIMARY KEY,
    reservation_id  INT UNSIGNED     NOT NULL,
    client_id       INT UNSIGNED     NOT NULL,
    montant         DECIMAL(12,2)    NOT NULL,
    devise          CHAR(3)          NOT NULL,
    mode            ENUM('mobile_money','carte','especes','virement','crypto') NOT NULL,
    fournisseur     VARCHAR(80)      COMMENT 'Orange Money, Wave, MTN, Stripe...',
    reference_ext   VARCHAR(200)     COMMENT 'ID de transaction externe',
    statut          ENUM('initie','en_attente','reussi','echoue','rembourse') NOT NULL DEFAULT 'initie',
    frais           DECIMAL(10,2)    NOT NULL DEFAULT 0.00,
    net_artisan     DECIMAL(12,2)    NOT NULL DEFAULT 0.00 COMMENT 'Montant reversé à l\'artisan',
    cree_le         DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP,
    mis_a_jour      DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (reservation_id) REFERENCES reservations(id),
    FOREIGN KEY (client_id)      REFERENCES clients(id),
    INDEX idx_statut (statut),
    INDEX idx_client (client_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Transactions de paiement';

INSERT INTO paiements (reservation_id, client_id, montant, devise, mode, fournisseur, statut, frais, net_artisan) VALUES
(1, 1, 3500,  'XOF', 'mobile_money', 'Wave',        'reussi', 35.00, 3465.00),
(2, 2, 15000, 'XOF', 'especes',      NULL,           'reussi',  0.00, 14700.00),
(3, 3, 8000,  'XOF', 'mobile_money', 'Orange Money', 'reussi', 80.00, 7840.00),
(7, 8, 2000,  'XOF', 'mobile_money', 'Wave',         'reussi', 20.00, 1960.00);

-- ============================================================
--  TABLE : plans_abonnement
--  Plans d'abonnement pour les artisans
-- ============================================================
CREATE TABLE IF NOT EXISTS plans_abonnement (
    id              INT UNSIGNED     AUTO_INCREMENT PRIMARY KEY,
    nom             VARCHAR(60)      NOT NULL,
    slug            VARCHAR(30)      NOT NULL UNIQUE,
    prix_mensuel    DECIMAL(10,2)    NOT NULL,
    prix_annuel     DECIMAL(10,2)    NOT NULL,
    devise          CHAR(3)          NOT NULL DEFAULT 'XOF',
    max_rdv_mois    INT              DEFAULT NULL COMMENT 'NULL = illimité',
    max_services    INT              DEFAULT NULL,
    rappels_sms     TINYINT(1)       NOT NULL DEFAULT 0,
    crm_clients     TINYINT(1)       NOT NULL DEFAULT 0,
    multi_devises   TINYINT(1)       NOT NULL DEFAULT 0,
    priorite_visible TINYINT(1)      NOT NULL DEFAULT 0,
    support_dedie   TINYINT(1)       NOT NULL DEFAULT 0,
    actif           TINYINT(1)       NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Plans d\'abonnement artisans';

INSERT INTO plans_abonnement (nom, slug, prix_mensuel, prix_annuel, devise, max_rdv_mois, max_services, rappels_sms, crm_clients, multi_devises, priorite_visible, support_dedie) VALUES
('Démarrage',    'gratuit',    0,      0,       'XOF', 30,   5,  0, 0, 0, 0, 0),
('Professionnel','pro',        9900,   95040,   'XOF', NULL, 50, 1, 1, 1, 1, 0),
('Entreprise',   'entreprise', 24900,  239040,  'XOF', NULL, NULL,1, 1, 1, 1, 1);

-- ============================================================
--  TABLE : crm_clients_artisan
--  Gestion CRM : clients suivis par artisan
-- ============================================================
CREATE TABLE IF NOT EXISTS crm_clients_artisan (
    id              INT UNSIGNED     AUTO_INCREMENT PRIMARY KEY,
    artisan_id      INT UNSIGNED     NOT NULL,
    client_id       INT UNSIGNED     NOT NULL,
    etiquette       ENUM('nouveau','regulier','vip','inactif') NOT NULL DEFAULT 'nouveau',
    notes_privees   TEXT             COMMENT 'Notes internes de l\'artisan sur ce client',
    total_depenses  DECIMAL(12,2)    NOT NULL DEFAULT 0.00,
    total_rdv       INT UNSIGNED     NOT NULL DEFAULT 0,
    dernier_rdv     DATE             DEFAULT NULL,
    premier_rdv     DATE             DEFAULT NULL,
    prefere_horaire VARCHAR(100),
    UNIQUE KEY uq_artisan_client (artisan_id, client_id),
    FOREIGN KEY (artisan_id) REFERENCES artisans(id) ON DELETE CASCADE,
    FOREIGN KEY (client_id)  REFERENCES clients(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='CRM : relation artisan-client';

INSERT INTO crm_clients_artisan (artisan_id, client_id, etiquette, total_depenses, total_rdv, dernier_rdv, premier_rdv) VALUES
(1, 1, 'vip',      9500, 3, '2025-01-15', '2024-06-01'),
(1, 3, 'regulier', 8000, 1, '2025-01-17', '2025-01-17'),
(1, 8, 'nouveau',  2000, 1, '2025-01-24', '2025-01-24'),
(2, 2, 'vip',     15000, 1, '2025-01-16', '2025-01-16'),
(5, 4, 'nouveau',     0, 0, NULL, NULL);

-- ============================================================
--  TABLE : favoris
--  Artisans mis en favoris par les clients
-- ============================================================
CREATE TABLE IF NOT EXISTS favoris (
    id          INT UNSIGNED     AUTO_INCREMENT PRIMARY KEY,
    client_id   INT UNSIGNED     NOT NULL,
    artisan_id  INT UNSIGNED     NOT NULL,
    cree_le     DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uq_favori (client_id, artisan_id),
    FOREIGN KEY (client_id)  REFERENCES clients(id) ON DELETE CASCADE,
    FOREIGN KEY (artisan_id) REFERENCES artisans(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Artisans favoris des clients';

INSERT INTO favoris (client_id, artisan_id) VALUES (1,1),(1,3),(2,2),(4,5),(7,8);

-- ============================================================
--  TABLE : notifications
--  Notifications in-app pour clients et artisans
-- ============================================================
CREATE TABLE IF NOT EXISTS notifications (
    id              INT UNSIGNED     AUTO_INCREMENT PRIMARY KEY,
    destinataire_type ENUM('client','artisan') NOT NULL,
    destinataire_id INT UNSIGNED     NOT NULL,
    type            VARCHAR(50)      NOT NULL COMMENT 'rdv_confirme, rdv_annule, nouveau_avis, paiement_recu...',
    titre           VARCHAR(200)     NOT NULL,
    message         TEXT,
    lue             TINYINT(1)       NOT NULL DEFAULT 0,
    data_json       JSON             COMMENT 'Données contextuelles',
    cree_le         DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_destinataire (destinataire_type, destinataire_id, lue)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
  COMMENT='Notifications in-app';

INSERT INTO notifications (destinataire_type, destinataire_id, type, titre, message, lue) VALUES
('client',   1, 'rdv_confirme',   'RDV confirmé 🎉',         'Votre rendez-vous avec Salon Aminata est confirmé pour le 15 jan. à 09h00.', 1),
('artisan',  1, 'nouveau_rdv',    'Nouveau RDV 📅',           'Awa Fall a réservé une Coupe + Brushing pour le 15 jan. à 09h00.',           1),
('artisan',  1, 'nouveau_avis',   'Nouvel avis 5 étoiles ⭐', 'Awa Fall vous a laissé un avis 5/5 : "Service excellent !"',                 0),
('client',   2, 'paiement_valide','Paiement validé ✅',       'Votre paiement de 15 000 F pour Garage Moussa Auto a été validé.',            1),
('artisan',  2, 'paiement_recu',  'Paiement reçu 💰',         'Vous avez reçu 14 700 F pour le RDV du 16 jan. avec Moussa Diallo.',          0);

-- ============================================================
--  VUES utiles
-- ============================================================

-- Vue : tableau de bord artisan
CREATE OR REPLACE VIEW v_dashboard_artisan AS
SELECT
    a.id                AS artisan_id,
    a.prenom,
    a.nom,
    a.nom_boutique,
    a.note_moyenne,
    a.total_avis,
    a.total_rdv,
    COUNT(CASE WHEN r.statut = 'confirme'   THEN 1 END) AS rdv_a_venir,
    COUNT(CASE WHEN r.statut = 'en_cours'   THEN 1 END) AS rdv_en_cours,
    COUNT(CASE WHEN r.statut = 'termine'
          AND r.date_rdv >= DATE_SUB(CURDATE(), INTERVAL 30 DAY) THEN 1 END) AS rdv_mois,
    COALESCE(SUM(CASE WHEN p.statut='reussi'
          AND p.cree_le >= DATE_SUB(NOW(), INTERVAL 30 DAY) THEN p.net_artisan END), 0) AS ca_mois,
    COALESCE(SUM(CASE WHEN p.statut='reussi' THEN p.net_artisan END), 0) AS ca_total
FROM artisans a
LEFT JOIN reservations r ON r.artisan_id = a.id
LEFT JOIN paiements    p ON p.reservation_id = r.id
GROUP BY a.id;

-- Vue : statistiques globales plateforme
CREATE OR REPLACE VIEW v_stats_plateforme AS
SELECT
    (SELECT COUNT(*) FROM artisans WHERE statut='actif')              AS artisans_actifs,
    (SELECT COUNT(*) FROM clients  WHERE statut='actif')              AS clients_actifs,
    (SELECT COUNT(*) FROM reservations WHERE statut='termine')        AS rdv_termines,
    (SELECT COUNT(*) FROM reservations WHERE statut IN ('confirme','en_attente')) AS rdv_a_venir,
    (SELECT COALESCE(SUM(net_artisan),0) FROM paiements WHERE statut='reussi') AS ca_total_plateforme,
    (SELECT COUNT(*) FROM pays WHERE actif=1)                         AS pays_couverts,
    (SELECT COALESCE(AVG(note),0) FROM avis WHERE visible=1)          AS note_moyenne_globale;

-- ============================================================
--  PROCÉDURES STOCKÉES
-- ============================================================

DELIMITER $$

-- Confirmer un RDV et envoyer le SMS
CREATE PROCEDURE IF NOT EXISTS sp_confirmer_reservation(IN p_reservation_id INT)
BEGIN
    DECLARE v_telephone VARCHAR(25);
    DECLARE v_reference VARCHAR(20);

    SELECT c.telephone, r.reference
    INTO   v_telephone, v_reference
    FROM   reservations r
    JOIN   clients c ON c.id = r.client_id
    WHERE  r.id = p_reservation_id;

    UPDATE reservations
    SET    statut = 'confirme', mis_a_jour = NOW()
    WHERE  id = p_reservation_id AND statut = 'en_attente';

    IF ROW_COUNT() > 0 THEN
        INSERT INTO sms_rappels (reservation_id, destinataire, type_rappel, message, statut_envoi)
        VALUES (p_reservation_id, v_telephone, 'confirmation',
                CONCAT('ArtisanBook : Votre RDV est confirmé. Réf : ', v_reference), 'en_attente');
    END IF;
END$$

-- Recalculer la note d'un artisan
CREATE PROCEDURE IF NOT EXISTS sp_maj_note_artisan(IN p_artisan_id INT)
BEGIN
    DECLARE v_note   DECIMAL(3,2);
    DECLARE v_total  INT;

    SELECT AVG(note), COUNT(*)
    INTO   v_note, v_total
    FROM   avis
    WHERE  artisan_id = p_artisan_id AND visible = 1;

    UPDATE artisans
    SET    note_moyenne = v_note,
           total_avis   = v_total,
           mis_a_jour   = NOW()
    WHERE  id = p_artisan_id;
END$$

DELIMITER ;

-- ============================================================
--  INDEX supplémentaires pour la performance
-- ============================================================
ALTER TABLE artisans ADD INDEX idx_categorie_pays (categorie_id, pays_id);
ALTER TABLE artisans ADD INDEX idx_note (note_moyenne DESC);
ALTER TABLE artisans ADD INDEX idx_statut_abonnement (statut, abonnement);
ALTER TABLE reservations ADD INDEX idx_date_statut (date_rdv, statut);
ALTER TABLE avis ADD FULLTEXT INDEX ft_commentaire (commentaire);

SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================
--  FIN DE LA BASE DE DONNÉES ArtisanBook
--  Développé par Stéphane Kana
-- ============================================================
