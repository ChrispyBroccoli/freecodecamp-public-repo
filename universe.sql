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
    name character varying(30),
    has_life boolean,
    age_in_millions_of_years integer NOT NULL,
    description text,
    distance_from_earth numeric(20,4),
    length_of_day integer
);


ALTER TABLE public.galaxy OWNER TO freecodecamp;

--
-- Name: galaxy_gal_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.galaxy_gal_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.galaxy_gal_id_seq OWNER TO freecodecamp;

--
-- Name: galaxy_gal_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.galaxy_gal_id_seq OWNED BY public.galaxy.galaxy_id;


--
-- Name: moon; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.moon (
    moon_id integer NOT NULL,
    name character varying(30),
    has_life boolean,
    age_in_millions_of_years integer NOT NULL,
    description text,
    distance_from_earth numeric(20,4),
    length_of_day integer,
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
    name character varying(30),
    has_life boolean,
    age_in_millions_of_years integer NOT NULL,
    description text,
    distance_from_earth numeric(20,4),
    length_of_day integer,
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
-- Name: rocket; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.rocket (
    rocket_id integer NOT NULL,
    active boolean NOT NULL,
    left_earth_times integer,
    planet_id integer,
    name character varying(30)
);


ALTER TABLE public.rocket OWNER TO freecodecamp;

--
-- Name: rocket_rocket_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.rocket_rocket_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.rocket_rocket_id_seq OWNER TO freecodecamp;

--
-- Name: rocket_rocket_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.rocket_rocket_id_seq OWNED BY public.rocket.rocket_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(30),
    has_life boolean,
    age_in_millions_of_years integer NOT NULL,
    description text,
    distance_from_earth numeric(20,4),
    length_of_day integer,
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
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_gal_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: rocket rocket_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.rocket ALTER COLUMN rocket_id SET DEFAULT nextval('public.rocket_rocket_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', true, 13600, 'Our home galaxy, containing the Solar System.', 0.0000, 0);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', false, 10000, 'The nearest major galaxy to the Milky Way.', 2537000.0000, 100000);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', false, 12000, 'A spiral galaxy located in the Local Group.', 2730000.0000, 30000);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', false, 400, 'A grand design spiral galaxy known for its prominent arms.', 23000000.0000, 200000);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', false, 13000, 'A galaxy famous for its bright nucleus and prominent dust lane.', 31000000.0000, 250000);
INSERT INTO public.galaxy VALUES (6, 'Pinwheel', false, 13000, 'A large face-on spiral galaxy with extensive star-forming regions.', 21000000.0000, 180000);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Luna', false, 4500, 'Earths natural satellite, responsible for ocean tides and influencing our seasons.', 384400.0000, 655, 1);
INSERT INTO public.moon VALUES (2, 'Phobos', false, 4500, 'A small irregular moon orbiting Mars.', 78000000.0000, 8, 2);
INSERT INTO public.moon VALUES (3, 'Deimos', false, 4500, 'The smaller and more distant of Mars two moons.', 78000000.0000, 30, 2);
INSERT INTO public.moon VALUES (4, 'Europa', false, 4500, 'An icy moon of Jupiter believed to contain a subsurface ocean.', 628000000.0000, 3600, 3);
INSERT INTO public.moon VALUES (5, 'Ganymede', false, 4500, 'The largest moon in the Solar System.', 628000000.0000, 4300, 3);
INSERT INTO public.moon VALUES (6, 'Callisto', false, 4500, 'A heavily cratered moon of Jupiter.', 628000000.0000, 4000, 3);
INSERT INTO public.moon VALUES (7, 'Io', false, 4500, 'A volcanically active moon of Jupiter.', 628000000.0000, 42, 3);
INSERT INTO public.moon VALUES (8, 'Titan', false, 4500, 'Saturns largest moon, featuring lakes of liquid methane.', 1270000000.0000, 382, 4);
INSERT INTO public.moon VALUES (9, 'Enceladus', false, 4500, 'An icy moon of Saturn with water-rich plumes.', 1270000000.0000, 1180, 4);
INSERT INTO public.moon VALUES (10, 'Mimas', false, 4500, 'A small moon of Saturn with a large impact crater.', 1270000000.0000, 1380, 4);
INSERT INTO public.moon VALUES (11, 'Triton', false, 4500, 'Neptunes largest moon, orbiting in a retrograde direction.', 4300000000.0000, 1410, 5);
INSERT INTO public.moon VALUES (12, 'Nereid', false, 4500, 'A distant irregular moon of Neptune with an unusual orbit.', 4300000000.0000, 360, 5);
INSERT INTO public.moon VALUES (13, 'Charon', false, 4500, 'The largest moon of Pluto, forming a binary dwarf planet system.', 5900000000.0000, 153, 6);
INSERT INTO public.moon VALUES (14, 'Hydra', false, 4500, 'A small irregular moon orbiting Pluto.', 5900000000.0000, 216, 6);
INSERT INTO public.moon VALUES (15, 'Nix', false, 4500, 'A small icy moon of Pluto.', 5900000000.0000, 216, 6);
INSERT INTO public.moon VALUES (16, 'Kepler-22b-I', false, 4000, 'A fictional hypothetical moon orbiting the exoplanet Kepler-22b.', 587000000.0000, 240, 7);
INSERT INTO public.moon VALUES (17, 'Kepler-10b-I', false, 11000, 'A fictional hypothetical moon orbiting the exoplanet Kepler-10b.', 560000000.0000, 300, 8);
INSERT INTO public.moon VALUES (18, 'TOI-700d-I', false, 1500, 'A fictional hypothetical moon orbiting TOI-700 d.', 101000000.0000, 200, 9);
INSERT INTO public.moon VALUES (19, 'WASP-12b-I', false, 2000, 'A fictional hypothetical moon orbiting WASP-12b.', 1400000000.0000, 180, 10);
INSERT INTO public.moon VALUES (20, 'Kepler-186f-I', false, 4000, 'A fictional hypothetical moon orbiting Kepler-186f.', 550000000.0000, 250, 11);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Mercury', false, 4500, 'The smallest planet in our Solar System, known for its extreme temperatures.', 91700000.0000, 4222, 1);
INSERT INTO public.planet VALUES (2, 'Venus', false, 4500, 'A rocky planet with a dense toxic atmosphere and extreme surface temperatures.', 41000000.0000, 2802, 1);
INSERT INTO public.planet VALUES (3, 'Kepler-22b', false, 4000, 'An exoplanet orbiting a Sun-like star in the habitable zone.', 587000000.0000, 290, 2);
INSERT INTO public.planet VALUES (4, 'Kepler-10b', false, 11000, 'A rocky exoplanet known for its extremely short orbital period.', 560000000.0000, 18, 2);
INSERT INTO public.planet VALUES (5, 'TOI-700 d', false, 1500, 'An Earth-sized exoplanet located in the habitable zone of its star.', 101000000.0000, 280, 3);
INSERT INTO public.planet VALUES (6, 'TOI-700 e', false, 1000, 'A small rocky exoplanet orbiting within the habitable zone.', 101000000.0000, 160, 3);
INSERT INTO public.planet VALUES (7, 'WASP-12b', false, 2000, 'A hot Jupiter exoplanet with an extremely close orbit around its host star.', 1400000000.0000, 27, 4);
INSERT INTO public.planet VALUES (8, 'WASP-17b', false, 3000, 'A gas giant exoplanet with an unusually low density.', 1300000000.0000, 70, 4);
INSERT INTO public.planet VALUES (9, 'HD 189733 b', false, 4500, 'A hot Jupiter famous for its extreme weather and blue appearance.', 630000000.0000, 53, 5);
INSERT INTO public.planet VALUES (10, 'HD 209458 b', false, 4000, 'A gas giant and one of the first exoplanets observed transiting its star.', 640000000.0000, 84, 5);
INSERT INTO public.planet VALUES (11, 'Kepler-186f', false, 4000, 'An Earth-sized exoplanet orbiting in the habitable zone of a red dwarf.', 550000000.0000, 130, 6);
INSERT INTO public.planet VALUES (12, 'Kepler-452b', false, 6000, 'A super-Earth exoplanet orbiting within the habitable zone of its star.', 1400000000.0000, 385, 6);


--
-- Data for Name: rocket; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.rocket VALUES (1, true, 15, 3, NULL);
INSERT INTO public.rocket VALUES (2, false, 8, 1, NULL);
INSERT INTO public.rocket VALUES (3, true, 4, 4, NULL);
INSERT INTO public.rocket VALUES (4, false, 2, 6, NULL);
INSERT INTO public.rocket VALUES (5, true, 0, 5, NULL);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', true, 4600, 'The star at the centre of our Solar System.', 0.0000, 0, 1);
INSERT INTO public.star VALUES (2, 'Alpheratz', false, 60, 'A binary star system located in the Andromeda Galaxy.', 9700000.0000, 12, 2);
INSERT INTO public.star VALUES (3, 'HD 104985', false, 5000, 'A giant star located in the Triangulum Galaxy.', 30000000.0000, 48, 3);
INSERT INTO public.star VALUES (4, 'SN 2005cs', false, 10, 'A red supergiant that exploded as a supernova in the Whirlpool Galaxy.', 23000000.0000, 0, 4);
INSERT INTO public.star VALUES (5, 'HIP 65426', false, 14, 'A young star known for hosting a directly imaged exoplanet.', 385000000.0000, 30, 5);
INSERT INTO public.star VALUES (6, 'NGC 5457-1', false, 100, 'A massive luminous star located in the Pinwheel Galaxy.', 21000000.0000, 24, 6);


--
-- Name: galaxy_gal_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_gal_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: rocket_rocket_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.rocket_rocket_id_seq', 5, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 6, true);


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
-- Name: rocket rocket_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.rocket
    ADD CONSTRAINT rocket_name_key UNIQUE (name);


--
-- Name: rocket rocket_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.rocket
    ADD CONSTRAINT rocket_pkey PRIMARY KEY (rocket_id);


--
-- Name: rocket rocket_rocket_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.rocket
    ADD CONSTRAINT rocket_rocket_id_key UNIQUE (rocket_id);


--
-- Name: rocket rocket_rocket_id_key1; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.rocket
    ADD CONSTRAINT rocket_rocket_id_key1 UNIQUE (rocket_id);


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
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: rocket rocket_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.rocket
    ADD CONSTRAINT rocket_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: star star_gal_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_gal_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

