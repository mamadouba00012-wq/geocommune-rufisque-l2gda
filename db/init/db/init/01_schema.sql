CREATE EXTENSION IF NOT EXISTS postgis;
CREATE EXTENSION IF NOT EXISTS pgrouting;

CREATE TABLE IF NOT EXISTS utilisateurs (
    id_utilisateur SERIAL PRIMARY KEY,
    nom VARCHAR(120) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    mot_de_passe_hash TEXT NOT NULL,
    role VARCHAR(20) NOT NULL CHECK (role IN ('citoyen', 'agent'))
);

CREATE TABLE IF NOT EXISTS parcelles (
    id_parcelle SERIAL PRIMARY KEY,
    code_cadastral VARCHAR(50) UNIQUE NOT NULL,
    proprietaire_fictif VARCHAR(150),
    titre_foncier VARCHAR(100),
    surface_m2 DOUBLE PRECISION,
    usage_sol VARCHAR(80),
    geom GEOMETRY(Polygon, 32628) NOT NULL
);

CREATE TABLE IF NOT EXISTS batiments (
    id_batiment SERIAL PRIMARY KEY,
    id_parcelle INTEGER REFERENCES parcelles(id_parcelle) ON DELETE SET NULL,
    periode_construction VARCHAR(30) CHECK (periode_construction IN ('avant_2018', '2018_2025')),
    surface_m2 DOUBLE PRECISION,
    population_estimee INTEGER DEFAULT 0,
    expose_inondation BOOLEAN DEFAULT FALSE,
    geom GEOMETRY(Polygon, 32628) NOT NULL
);

CREATE TABLE IF NOT EXISTS zones_exposees (
    id_zone SERIAL PRIMARY KEY,
    type_alea VARCHAR(60) DEFAULT 'inondation_post_hivernage',
    altitude_moy_m DOUBLE PRECISION,
    source_donnee VARCHAR(80),
    geom GEOMETRY(MultiPolygon, 32628) NOT NULL
);

CREATE TABLE IF NOT EXISTS equipements_sante (
    id_equipement SERIAL PRIMARY KEY,
    nom VARCHAR(150) NOT NULL,
    type_structure VARCHAR(50) CHECK (type_structure IN ('poste_sante', 'centre_sante')),
    est_simule_p_median BOOLEAN DEFAULT FALSE,
    geom GEOMETRY(Point, 32628) NOT NULL
);

CREATE TABLE IF NOT EXISTS troncons_routiers (
    id_troncon SERIAL PRIMARY KEY,
    nom_voie VARCHAR(150),
    source INTEGER,
    target INTEGER,
    longueur_m DOUBLE PRECISION,
    temps_trajet_min DOUBLE PRECISION,
    geom GEOMETRY(LineString, 32628) NOT NULL
);

CREATE INDEX IF NOT EXISTS idx_parcelles_geom ON parcelles USING GIST (geom);
CREATE INDEX IF NOT EXISTS idx_batiments_geom ON batiments USING GIST (geom);
CREATE INDEX IF NOT EXISTS idx_zones_exposees_geom ON zones_exposees USING GIST (geom);
CREATE INDEX IF NOT EXISTS idx_equipements_sante_geom ON equipements_sante USING GIST (geom);
CREATE INDEX IF NOT EXISTS idx_troncons_routiers_geom ON troncons_routiers USING GIST (geom);