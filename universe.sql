--
-- PostgreSQL database dump
--

-- Dumped from database version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)
-- Dumped by pg_dump version 12.22 (Ubuntu 12.22-0ubuntu0.20.04.4)

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

DROP DATABASE universe;
--
-- Name: universe; Type: DATABASE; Schema: -; Owner: freecodecamp
--

CREATE DATABASE universe WITH TEMPLATE = template0 ENCODING = 'UTF8' LC_COLLATE = 'C.UTF-8' LC_CTYPE = 'C.UTF-8';


ALTER DATABASE universe OWNER TO freecodecamp;

\connect universe

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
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
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(20) NOT NULL,
    has_life boolean DEFAULT false,
    age_in_millions_of_years integer,
    distance_from_earth_in_km integer NOT NULL,
    description text,
    size_in_km numeric(20,3)
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_galaxy_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(20) NOT NULL,
    has_life boolean DEFAULT false,
    age_in_millions_of_years integer,
    distance_from_earth_in_km integer NOT NULL,
    description text,
    size_in_km numeric(20,3),
    planet_id integer
);


ALTER TABLE public.moon OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.moon_moon_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.moon_moon_id_seq OWNER TO freecodecamp;

--
-- Name: moon_moon_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.moon_moon_id_seq OWNED BY public.moon.moon_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(20) NOT NULL,
    has_life boolean DEFAULT false,
    age_in_millions_of_years integer,
    distance_from_earth_in_km integer NOT NULL,
    description text,
    size_in_km numeric(20,3),
    star_id integer
);


ALTER TABLE public.planet OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.planet_planet_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.planet_planet_id_seq OWNER TO freecodecamp;

--
-- Name: planet_planet_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.planet_planet_id_seq OWNED BY public.planet.planet_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(20) NOT NULL,
    has_life boolean DEFAULT false,
    age_in_millions_of_years integer,
    distance_from_earth_in_km integer NOT NULL,
    description text,
    size_in_km numeric(20,3),
    galaxy_id integer
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_star_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_star_id_seq OWNER TO freecodecamp;

--
-- Name: star_star_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_star_id_seq OWNED BY public.star.star_id;


--
-- Name: temp; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.temp (
    temp_id integer NOT NULL,
    name character varying(20) NOT NULL,
    first integer NOT NULL
);


ALTER TABLE public.temp OWNER TO freecodecamp;

--
-- Name: temp_temp_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.temp_temp_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.temp_temp_id_seq OWNER TO freecodecamp;

--
-- Name: temp_temp_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.temp_temp_id_seq OWNED BY public.temp.temp_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Name: temp temp_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.temp ALTER COLUMN temp_id SET DEFAULT nextval('public.temp_temp_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Galaxy1', false, 1000, 2000000, 'helooooo', 10.300);
INSERT INTO public.galaxy VALUES (2, 'Galaxy2', false, 1000, 2000000, 'helooooo', 10.300);
INSERT INTO public.galaxy VALUES (3, 'Galaxy3', false, 1000, 2000000, 'helooooo', 10.300);
INSERT INTO public.galaxy VALUES (4, 'Galaxy4', false, 1000, 2000000, 'helooooo', 10.300);
INSERT INTO public.galaxy VALUES (5, 'Galaxy5', false, 1000, 2000000, 'helooooo', 10.300);
INSERT INTO public.galaxy VALUES (6, 'Milky WAY', false, 1000, 2000000, 'helooooo', 10.300);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (3, 'Luna', false, 6, 300000, 'big Dawg', 30000.240, 1);
INSERT INTO public.moon VALUES (4, 'Kerris1', false, 6, 300000, 'big Dawg', 30000.240, 1);
INSERT INTO public.moon VALUES (5, 'Kerris2', false, 6, 300000, 'big Dawg', 30000.240, 1);
INSERT INTO public.moon VALUES (6, 'Kerris3', false, 6, 300000, 'big Dawg', 30000.240, 1);
INSERT INTO public.moon VALUES (7, 'Kerris4', false, 6, 300000, 'big Dawg', 30000.240, 1);
INSERT INTO public.moon VALUES (8, 'Kerris5', false, 6, 300000, 'big Dawg', 30000.240, 1);
INSERT INTO public.moon VALUES (9, 'Kerris6', false, 6, 300000, 'big Dawg', 30000.240, 1);
INSERT INTO public.moon VALUES (10, 'Kerris7', false, 6, 300000, 'big Dawg', 30000.240, 1);
INSERT INTO public.moon VALUES (11, 'Kerris8', false, 6, 300000, 'big Dawg', 30000.240, 1);
INSERT INTO public.moon VALUES (12, 'Kerris9', false, 6, 300000, 'big Dawg', 30000.240, 1);
INSERT INTO public.moon VALUES (13, 'Kerris10', false, 6, 300000, 'big Dawg', 30000.240, 1);
INSERT INTO public.moon VALUES (14, 'Kerris11', false, 6, 300000, 'big Dawg', 30000.240, 1);
INSERT INTO public.moon VALUES (15, 'Kerris12', false, 6, 300000, 'big Dawg', 30000.240, 1);
INSERT INTO public.moon VALUES (16, 'Kerris13', false, 6, 300000, 'big Dawg', 30000.240, 1);
INSERT INTO public.moon VALUES (17, 'Kerris14', false, 6, 300000, 'big Dawg', 30000.240, 1);
INSERT INTO public.moon VALUES (18, 'Kerris15', false, 6, 300000, 'big Dawg', 30000.240, 1);
INSERT INTO public.moon VALUES (19, 'Kerris16', false, 6, 300000, 'big Dawg', 30000.240, 1);
INSERT INTO public.moon VALUES (20, 'Kerris17', false, 6, 300000, 'big Dawg', 30000.240, 1);
INSERT INTO public.moon VALUES (21, 'Kerris18', false, 6, 300000, 'big Dawg', 30000.240, 1);
INSERT INTO public.moon VALUES (22, 'Kerris19', false, 6, 300000, 'big Dawg', 30000.240, 1);
INSERT INTO public.moon VALUES (23, 'Luna2', false, 6, 300000, 'big Dawg', 30000.240, 1);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (2, 'saturn', false, 4, 0, 'decent place', 30000000.250, 6);
INSERT INTO public.planet VALUES (3, 'jupiter', false, 4, 1, 'i remember you jupiter', 300000.890, 6);
INSERT INTO public.planet VALUES (4, 'mars', false, 4, 1, 'garbage place', 1500.800, 6);
INSERT INTO public.planet VALUES (5, 'mercury', false, 4, 1, 'biiiig', 300000000.900, 6);
INSERT INTO public.planet VALUES (6, 'venus', false, 4, 0, 'i dont know this', 3000.500, 6);
INSERT INTO public.planet VALUES (7, 'uranus', false, 4, 1, 'hhhhhhhh', 30000000.850, 6);
INSERT INTO public.planet VALUES (8, 'Neptune', false, 4, 1, 'garbage place', 300000.340, 6);
INSERT INTO public.planet VALUES (9, 'pluto', false, 4, 2, 'garbage place', 6.900, 6);
INSERT INTO public.planet VALUES (10, 'kerris1', false, 4, 0, 'garbage place', 3000.000, 6);
INSERT INTO public.planet VALUES (11, 'kerris2', false, 4, 0, 'garbage place', 3000.000, 6);
INSERT INTO public.planet VALUES (12, 'kerris3', false, 4, 0, 'garbage place', 3000.000, 6);
INSERT INTO public.planet VALUES (1, 'earth', true, 4, 0, 'garbage place', 3000.000, 6);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Star1', false, 1000, 2000000, 'helooooo', 10.300, 1);
INSERT INTO public.star VALUES (2, 'Star2', false, 1000, 2000000, 'helooooo', 10.300, 2);
INSERT INTO public.star VALUES (3, 'Star3', false, 1000, 2000000, 'helooooo', 10.300, 3);
INSERT INTO public.star VALUES (4, 'Star4', false, 1000, 2000000, 'helooooo', 10.300, 4);
INSERT INTO public.star VALUES (5, 'Star5', false, 1000, 2000000, 'helooooo', 10.300, 5);
INSERT INTO public.star VALUES (6, 'Sun', false, 1000, 2000000, 'helooooo', 10.300, 6);


--
-- Data for Name: temp; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.temp VALUES (1, 'a', 1);
INSERT INTO public.temp VALUES (2, 'b', 2);
INSERT INTO public.temp VALUES (3, 'c', 3);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 23, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


--
-- Name: temp_temp_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.temp_temp_id_seq', 3, true);


--
-- Name: galaxy galaxy_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_name_key UNIQUE (name);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_name_key UNIQUE (name);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: planet planet_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_name_key UNIQUE (name);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: star star_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_name_key UNIQUE (name);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: temp temp_first_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.temp
    ADD CONSTRAINT temp_first_key UNIQUE (first);


--
-- Name: temp temp_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.temp
    ADD CONSTRAINT temp_name_key UNIQUE (name);


--
-- Name: temp temp_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.temp
    ADD CONSTRAINT temp_pkey PRIMARY KEY (temp_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id) ON DELETE CASCADE;


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id) ON DELETE CASCADE;


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

