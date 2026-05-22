-- 1. Supprime l'ancienne table pour repartir sur des bases saines
DROP TABLE IF EXISTS public.mapetatprest;

-- 2. Recrée la table avec les noms exacts configurés dans Pentaho
CREATE TABLE public.mapetatprest (
    id_etablissement INT,
    id_prestation INT,
    PRIMARY KEY (id_etablissement, id_prestation)
);