--
-- PostgreSQL database dump
--

\restrict 4FX4NvAvAuNkYd8lK9EMVVCjRcub9fTbW3h7G8ehhfxUjBLiZu5UeFiAlVxgr1l

-- Dumped from database version 18.4
-- Dumped by pg_dump version 18.4

-- Started on 2026-05-22 02:32:18

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 219 (class 1259 OID 17274)
-- Name: base_etablissements; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.base_etablissements (
    id character varying(255),
    title character varying(255),
    updatedat character varying(255),
    nofinesset character varying(255),
    capacity character varying(255),
    legal_status character varying(255),
    isviatrajectoire character varying(255),
    isehpad character varying(255),
    isehpa character varying(255),
    isesld character varying(255),
    isra character varying(255),
    isaja character varying(255),
    ishcompl character varying(255),
    ishtempo character varying(255),
    isacc_jour character varying(255),
    isacc_nuit character varying(255),
    ishab_aide_soc character varying(255),
    isconv_apl character varying(255),
    isalzh character varying(255),
    isuhr character varying(255),
    ispasa character varying(255),
    ispuv character varying(255),
    isf1 character varying(255),
    isf1bis character varying(255),
    isf2 character varying(255),
    cerfa character varying(255),
    prixmin character varying(255),
    coordinates_id character varying(255),
    coordinates_title character varying(255),
    coordinates_ispublished character varying(255),
    coordinates_createdat character varying(255),
    coordinates_updatedat character varying(255),
    coordinates_street character varying(255),
    coordinates_postcode character varying(255),
    coordinates_deptcode character varying(255),
    coordinates_deptname character varying(255),
    coordinates_city character varying(255),
    coordinates_phone character varying(255),
    coordinates_emailcontact character varying(255),
    coordinates_gestionnaire character varying(255),
    coordinates_website character varying(255),
    coordinates_latitude character varying(255),
    coordinates_longitude character varying(255),
    ehpadprice_id character varying(255),
    ehpadprice_updatedat character varying(255),
    ehpadprice_prixhebpermcs character varying(255),
    ehpadprice_prixhebpermcd character varying(255),
    ehpadprice_prixhebpermcsa character varying(255),
    ehpadprice_prixhebpermcda character varying(255),
    ehpadprice_prixhebtempcs character varying(255),
    ehpadprice_prixhebtempcd character varying(255),
    ehpadprice_prixhebtempcsa character varying(255),
    ehpadprice_prixhebtempcda character varying(255),
    ehpadprice_tarifhebjour character varying(255),
    ehpadprice_tarifgir12 character varying(255),
    ehpadprice_tarifgir34 character varying(255),
    ehpadprice_tarifgir56 character varying(255),
    ehpadprice_autreprestation text,
    ehpadprice_autretarifprest text,
    raprice_id character varying(255),
    raprice_updatedat character varying(255),
    raprice_prixf1 character varying(255),
    raprice_prixf1ash character varying(255),
    raprice_prixf1bis character varying(255),
    raprice_prixf1bisash character varying(255),
    raprice_prixf2 character varying(255),
    raprice_prixf2ash character varying(255),
    raprice_autretarifprest text,
    raprice_prestobligatoire text,
    raprice character varying(255)
);


ALTER TABLE public.base_etablissements OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 17279)
-- Name: correspondance_code_communepostal; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.correspondance_code_communepostal (
    code_postal character varying(255),
    libelle_acheminement character varying(255),
    code_commune_insee character varying(255),
    nom_commune character varying(255),
    lignes_5 character varying(255)
);


ALTER TABLE public.correspondance_code_communepostal OWNER TO postgres;

--
-- TOC entry 235 (class 1259 OID 17499)
-- Name: dimlocalisationgeo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dimlocalisationgeo (
    idlocalisation integer NOT NULL,
    departement_nom character varying(255),
    region_nom character varying(255),
    code_insee character varying(255),
    departement_code character varying(255),
    commune_nom character varying(255)
);


ALTER TABLE public.dimlocalisationgeo OWNER TO postgres;

--
-- TOC entry 234 (class 1259 OID 17498)
-- Name: dimlocalisationgeo_idlocalisation_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dimlocalisationgeo_idlocalisation_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.dimlocalisationgeo_idlocalisation_seq OWNER TO postgres;

--
-- TOC entry 5081 (class 0 OID 0)
-- Dependencies: 234
-- Name: dimlocalisationgeo_idlocalisation_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dimlocalisationgeo_idlocalisation_seq OWNED BY public.dimlocalisationgeo.idlocalisation;


--
-- TOC entry 237 (class 1259 OID 17510)
-- Name: dimoffreprest; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dimoffreprest (
    idoffre integer NOT NULL,
    libelle_prestation text
);


ALTER TABLE public.dimoffreprest OWNER TO postgres;

--
-- TOC entry 236 (class 1259 OID 17509)
-- Name: dimoffreprest_idoffre_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dimoffreprest_idoffre_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.dimoffreprest_idoffre_seq OWNER TO postgres;

--
-- TOC entry 5082 (class 0 OID 0)
-- Dependencies: 236
-- Name: dimoffreprest_idoffre_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dimoffreprest_idoffre_seq OWNED BY public.dimoffreprest.idoffre;


--
-- TOC entry 228 (class 1259 OID 17452)
-- Name: dimstruct; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.dimstruct (
    idstruct integer NOT NULL,
    nofiness character varying(255),
    nomentite character varying(255),
    statutjuridique character varying(255),
    operateur character varying(255)
);


ALTER TABLE public.dimstruct OWNER TO postgres;

--
-- TOC entry 227 (class 1259 OID 17451)
-- Name: dimstruct_idstruct_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.dimstruct_idstruct_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.dimstruct_idstruct_seq OWNER TO postgres;

--
-- TOC entry 5083 (class 0 OID 0)
-- Dependencies: 227
-- Name: dimstruct_idstruct_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.dimstruct_idstruct_seq OWNED BY public.dimstruct.idstruct;


--
-- TOC entry 221 (class 1259 OID 17284)
-- Name: donnees_communes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.donnees_communes (
    reg character varying(255),
    region character varying(255),
    dep character varying(255),
    codarr character varying(255),
    codcan character varying(255),
    codcom character varying(255),
    com character varying(255),
    commune character varying(255),
    pmun character varying(255),
    pcap character varying(255),
    ptot character varying(255)
);


ALTER TABLE public.donnees_communes OWNER TO postgres;

--
-- TOC entry 232 (class 1259 OID 17472)
-- Name: factoffreetab; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.factoffreetab (
    idfact integer NOT NULL,
    idetat integer,
    idprest integer,
    prixhebpermcs numeric,
    prixhebpermcd numeric
);


ALTER TABLE public.factoffreetab OWNER TO postgres;

--
-- TOC entry 231 (class 1259 OID 17471)
-- Name: factoffreetab_idfact_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.factoffreetab_idfact_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.factoffreetab_idfact_seq OWNER TO postgres;

--
-- TOC entry 5084 (class 0 OID 0)
-- Dependencies: 231
-- Name: factoffreetab_idfact_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.factoffreetab_idfact_seq OWNED BY public.factoffreetab.idfact;


--
-- TOC entry 230 (class 1259 OID 17462)
-- Name: factpoprevenu; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.factpoprevenu (
    idfact integer NOT NULL,
    anneedata character varying(255),
    popjeunes6579 character varying(255),
    popages80plus character varying(255),
    nbrefoyers character varying(255),
    revtotalfiscal character varying(255),
    idlocalisation integer,
    code_insee character varying(255),
    id_geographie integer
);


ALTER TABLE public.factpoprevenu OWNER TO postgres;

--
-- TOC entry 229 (class 1259 OID 17461)
-- Name: factpoprevenu_idfact_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.factpoprevenu_idfact_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.factpoprevenu_idfact_seq OWNER TO postgres;

--
-- TOC entry 5085 (class 0 OID 0)
-- Dependencies: 229
-- Name: factpoprevenu_idfact_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.factpoprevenu_idfact_seq OWNED BY public.factpoprevenu.idfact;


--
-- TOC entry 225 (class 1259 OID 17304)
-- Name: inseeage; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inseeage (
    insee character varying(255),
    nom character varying(255),
    epci character varying(255),
    dep character varying(255),
    reg character varying(255),
    f0_2 character varying(255),
    f3_5 character varying(255),
    f6_10 character varying(255),
    f11_17 character varying(255),
    f18_24 character varying(255),
    f25_39 character varying(255),
    f40_54 character varying(255),
    f55_64 character varying(255),
    f65_79 character varying(255),
    "F80+" character varying(255),
    h0_2 character varying(255),
    h3_5 character varying(255),
    h6_10 character varying(255),
    h11_17 character varying(255),
    h18_24 character varying(255),
    h25_39 character varying(255),
    h40_54 character varying(255),
    h55_64 character varying(255),
    h65_79 character varying(255),
    "H80+" character varying(255)
);


ALTER TABLE public.inseeage OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 17289)
-- Name: inseecommune; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inseecommune (
    com character varying(255),
    reg character varying(255),
    dep character varying(255),
    ctcd character varying(255),
    arr character varying(255),
    tncc character varying(255),
    ncc character varying(255),
    nccenr character varying(255),
    libelle character varying(255),
    can character varying(255),
    type_com character varying(255)
);


ALTER TABLE public.inseecommune OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 17294)
-- Name: inseedepartement; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inseedepartement (
    dep character varying(255),
    reg character varying(255),
    cheflieu character varying(255),
    tncc character varying(255),
    ncc character varying(255),
    nccenr character varying(255),
    libelle character varying(255)
);


ALTER TABLE public.inseedepartement OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 17299)
-- Name: inseeregion; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.inseeregion (
    reg character varying(255),
    cheflieu character varying(255),
    tncc character varying(255),
    ncc character varying(255),
    nccenr character varying(255),
    libelle character varying(255)
);


ALTER TABLE public.inseeregion OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 17309)
-- Name: ircom_communes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ircom_communes (
    dep character varying(255),
    commune character varying(255),
    libelle_commune character varying(255),
    tranche_revenu character varying(255),
    nb_foyers character varying(255),
    revenu_fiscal_total character varying(255),
    impot_net character varying(255),
    nb_foyers_imposes character varying(255),
    revenu_imposes character varying(255),
    salaires_nb character varying(255),
    salaires_montant character varying(255),
    retraites_nb character varying(255),
    retraites_montant character varying(255)
);


ALTER TABLE public.ircom_communes OWNER TO postgres;

--
-- TOC entry 233 (class 1259 OID 17481)
-- Name: mapetatprest; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.mapetatprest (
    idetat integer NOT NULL,
    idprest integer NOT NULL
);


ALTER TABLE public.mapetatprest OWNER TO postgres;

--
-- TOC entry 4915 (class 2604 OID 17502)
-- Name: dimlocalisationgeo idlocalisation; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dimlocalisationgeo ALTER COLUMN idlocalisation SET DEFAULT nextval('public.dimlocalisationgeo_idlocalisation_seq'::regclass);


--
-- TOC entry 4916 (class 2604 OID 17513)
-- Name: dimoffreprest idoffre; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dimoffreprest ALTER COLUMN idoffre SET DEFAULT nextval('public.dimoffreprest_idoffre_seq'::regclass);


--
-- TOC entry 4912 (class 2604 OID 17455)
-- Name: dimstruct idstruct; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dimstruct ALTER COLUMN idstruct SET DEFAULT nextval('public.dimstruct_idstruct_seq'::regclass);


--
-- TOC entry 4914 (class 2604 OID 17475)
-- Name: factoffreetab idfact; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.factoffreetab ALTER COLUMN idfact SET DEFAULT nextval('public.factoffreetab_idfact_seq'::regclass);


--
-- TOC entry 4913 (class 2604 OID 17465)
-- Name: factpoprevenu idfact; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.factpoprevenu ALTER COLUMN idfact SET DEFAULT nextval('public.factpoprevenu_idfact_seq'::regclass);


--
-- TOC entry 4926 (class 2606 OID 17507)
-- Name: dimlocalisationgeo dimlocalisationgeo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dimlocalisationgeo
    ADD CONSTRAINT dimlocalisationgeo_pkey PRIMARY KEY (idlocalisation);


--
-- TOC entry 4928 (class 2606 OID 17518)
-- Name: dimoffreprest dimoffreprest_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dimoffreprest
    ADD CONSTRAINT dimoffreprest_pkey PRIMARY KEY (idoffre);


--
-- TOC entry 4918 (class 2606 OID 17460)
-- Name: dimstruct dimstruct_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.dimstruct
    ADD CONSTRAINT dimstruct_pkey PRIMARY KEY (idstruct);


--
-- TOC entry 4922 (class 2606 OID 17480)
-- Name: factoffreetab factoffreetab_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.factoffreetab
    ADD CONSTRAINT factoffreetab_pkey PRIMARY KEY (idfact);


--
-- TOC entry 4920 (class 2606 OID 17470)
-- Name: factpoprevenu factpoprevenu_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.factpoprevenu
    ADD CONSTRAINT factpoprevenu_pkey PRIMARY KEY (idfact);


--
-- TOC entry 4924 (class 2606 OID 17487)
-- Name: mapetatprest mapetatprest_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.mapetatprest
    ADD CONSTRAINT mapetatprest_pkey PRIMARY KEY (idetat, idprest);


-- Completed on 2026-05-22 02:32:18

--
-- PostgreSQL database dump complete
--

\unrestrict 4FX4NvAvAuNkYd8lK9EMVVCjRcub9fTbW3h7G8ehhfxUjBLiZu5UeFiAlVxgr1l

