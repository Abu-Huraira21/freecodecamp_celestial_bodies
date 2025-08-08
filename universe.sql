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
    name character varying(40) NOT NULL,
    star_count_in_billions integer,
    galaxy_diameter_in_light_years numeric(10,3),
    galaxy_info text,
    is_alive boolean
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
    name character varying(40) NOT NULL,
    crater_count integer,
    planet_id integer NOT NULL,
    has_tidal_locking boolean NOT NULL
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
-- Name: orbit; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.orbit (
    orbit_id integer NOT NULL,
    planet_id integer NOT NULL,
    name character varying(100) NOT NULL,
    orbital_time_days numeric(10,2) NOT NULL,
    eccentricity numeric(5,3) NOT NULL
);


ALTER TABLE public.orbit OWNER TO freecodecamp;

--
-- Name: orbit_orbit_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.orbit_orbit_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.orbit_orbit_id_seq OWNER TO freecodecamp;

--
-- Name: orbit_orbit_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.orbit_orbit_id_seq OWNED BY public.orbit.orbit_id;


--
-- Name: planet; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.planet (
    planet_id integer NOT NULL,
    name character varying(40),
    moon_count integer,
    star_id integer NOT NULL,
    is_habitable boolean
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
    name character varying(40),
    planet_count integer,
    is_active boolean,
    galaxy_id integer NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_galaxy_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_galaxy_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_galaxy_id_seq OWNER TO freecodecamp;

--
-- Name: star_galaxy_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_galaxy_id_seq OWNED BY public.star.galaxy_id;


--
-- Name: star_start_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_start_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_start_id_seq OWNER TO freecodecamp;

--
-- Name: star_start_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_start_id_seq OWNED BY public.star.star_id;


--
-- Name: galaxy galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy ALTER COLUMN galaxy_id SET DEFAULT nextval('public.galaxy_galaxy_id_seq'::regclass);


--
-- Name: moon moon_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon ALTER COLUMN moon_id SET DEFAULT nextval('public.moon_moon_id_seq'::regclass);


--
-- Name: orbit orbit_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.orbit ALTER COLUMN orbit_id SET DEFAULT nextval('public.orbit_orbit_id_seq'::regclass);


--
-- Name: planet planet_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet ALTER COLUMN planet_id SET DEFAULT nextval('public.planet_planet_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_start_id_seq'::regclass);


--
-- Name: star galaxy_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN galaxy_id SET DEFAULT nextval('public.star_galaxy_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 400, 100500.731, 'It is the galaxy that is home to our Earth. The same galaxy which appears in the night sky.', true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 1000, 220000.456, 'Nearest spiral galaxy to the Milky Way and on a collision course with it.', true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 40, 60000.125, 'A member of the Local Group, it is the third-largest galaxy in the group.', true);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 160, 76000.789, 'A face-on spiral galaxy interacting with a smaller galaxy companion.', true);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 800, 49000.321, 'A spiral galaxy with a bright nucleus and large central bulge, resembling a sombrero hat.', true);
INSERT INTO public.galaxy VALUES (6, 'Large Magellanic Cloud', 30, 14000.875, 'A satellite galaxy of the Milky Way and visible from the Southern Hemisphere.', true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (4, 'Moon', 300000, 1, true);
INSERT INTO public.moon VALUES (5, 'Phobos', 300, 2, true);
INSERT INTO public.moon VALUES (6, 'Deimos', 50, 2, true);
INSERT INTO public.moon VALUES (7, 'Io', 450, 3, true);
INSERT INTO public.moon VALUES (8, 'Europa', 200, 3, true);
INSERT INTO public.moon VALUES (9, 'Ganymede', 600, 3, true);
INSERT INTO public.moon VALUES (10, 'Callisto', 800, 3, true);
INSERT INTO public.moon VALUES (11, 'Himalia', 150, 3, false);
INSERT INTO public.moon VALUES (12, 'Leda', 20, 3, false);
INSERT INTO public.moon VALUES (13, 'Lysithea', 25, 3, false);
INSERT INTO public.moon VALUES (14, 'Elara', 80, 3, false);
INSERT INTO public.moon VALUES (15, 'Ananke', 50, 3, false);
INSERT INTO public.moon VALUES (16, 'Carme', 60, 3, false);
INSERT INTO public.moon VALUES (17, 'Pasiphae', 55, 3, false);
INSERT INTO public.moon VALUES (18, 'Sinope', 45, 3, false);
INSERT INTO public.moon VALUES (19, 'Themisto', 40, 3, false);
INSERT INTO public.moon VALUES (20, 'Carpo', 15, 3, false);
INSERT INTO public.moon VALUES (21, 'Metis', 100, 3, true);
INSERT INTO public.moon VALUES (22, 'Adrastea', 80, 3, true);
INSERT INTO public.moon VALUES (23, 'Amalthea', 200, 3, true);
INSERT INTO public.moon VALUES (24, 'Thebe', 150, 3, true);


--
-- Data for Name: orbit; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.orbit VALUES (1, 1, 'Earth Orbit', 365.25, 0.017);
INSERT INTO public.orbit VALUES (2, 2, 'Mars Orbit', 687.00, 0.093);
INSERT INTO public.orbit VALUES (3, 3, 'Jupiter Orbit', 4331.00, 0.049);
INSERT INTO public.orbit VALUES (4, 4, 'Proxima Centauri b Orbit', 11.20, 0.040);
INSERT INTO public.orbit VALUES (5, 5, 'Proxima Centauri c Orbit', 1900.00, 0.100);
INSERT INTO public.orbit VALUES (6, 7, 'Sirius I Orbit', 400.00, 0.020);
INSERT INTO public.orbit VALUES (7, 8, 'Sirius II Orbit', 800.00, 0.050);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 1, 1, true);
INSERT INTO public.planet VALUES (2, 'Mars', 2, 1, false);
INSERT INTO public.planet VALUES (3, 'Jupiter', 95, 1, false);
INSERT INTO public.planet VALUES (4, 'Proxima Centauri b', 0, 2, true);
INSERT INTO public.planet VALUES (5, 'Proxima Centauri c', 0, 2, false);
INSERT INTO public.planet VALUES (6, 'Proxima Centauri d', 0, 2, false);
INSERT INTO public.planet VALUES (7, 'Sirius I', 0, 3, false);
INSERT INTO public.planet VALUES (8, 'Sirius II', 1, 3, false);
INSERT INTO public.planet VALUES (9, 'Sirius III', 0, 3, false);
INSERT INTO public.planet VALUES (10, 'Andro‑Alpha‑I', 0, 4, false);
INSERT INTO public.planet VALUES (11, 'Andro‑Alpha‑II', 2, 4, false);
INSERT INTO public.planet VALUES (12, 'Andro‑Alpha‑III', 1, 4, false);
INSERT INTO public.planet VALUES (13, 'Andro‑Beta‑I', 0, 5, false);
INSERT INTO public.planet VALUES (14, 'Andro‑Beta‑II', 0, 5, false);
INSERT INTO public.planet VALUES (15, 'Andro‑Beta‑III', 3, 5, false);
INSERT INTO public.planet VALUES (16, 'Andro‑Gamma‑I', 1, 6, false);
INSERT INTO public.planet VALUES (17, 'Andro‑Gamma‑II', 0, 6, false);
INSERT INTO public.planet VALUES (18, 'Andro‑Gamma‑III', 0, 6, false);
INSERT INTO public.planet VALUES (19, 'Tri‑Alpha‑I', 0, 7, false);
INSERT INTO public.planet VALUES (20, 'Tri‑Alpha‑II', 1, 7, false);
INSERT INTO public.planet VALUES (21, 'Tri‑Alpha‑III', 2, 7, false);
INSERT INTO public.planet VALUES (22, 'Tri‑Beta‑I', 0, 8, false);
INSERT INTO public.planet VALUES (23, 'Tri‑Beta‑II', 0, 8, false);
INSERT INTO public.planet VALUES (24, 'Tri‑Beta‑III', 0, 8, false);
INSERT INTO public.planet VALUES (25, 'Tri‑Gamma‑I', 0, 9, false);
INSERT INTO public.planet VALUES (26, 'Tri‑Gamma‑II', 1, 9, false);
INSERT INTO public.planet VALUES (27, 'Tri‑Gamma‑III', 0, 9, false);
INSERT INTO public.planet VALUES (28, 'Whirlpool‑Alpha‑I', 0, 10, false);
INSERT INTO public.planet VALUES (29, 'Whirlpool‑Alpha‑II', 0, 10, false);
INSERT INTO public.planet VALUES (30, 'Whirlpool‑Alpha‑III', 1, 10, false);
INSERT INTO public.planet VALUES (31, 'Whirlpool‑Beta‑I', 0, 11, false);
INSERT INTO public.planet VALUES (32, 'Whirlpool‑Beta‑II', 2, 11, false);
INSERT INTO public.planet VALUES (33, 'Whirlpool‑Beta‑III', 0, 11, false);
INSERT INTO public.planet VALUES (34, 'Whirlpool‑Gamma‑I', 1, 12, false);
INSERT INTO public.planet VALUES (35, 'Whirlpool‑Gamma‑II', 0, 12, false);
INSERT INTO public.planet VALUES (36, 'Whirlpool‑Gamma‑III', 0, 12, false);
INSERT INTO public.planet VALUES (37, 'Sombrero‑Alpha‑I', 0, 13, false);
INSERT INTO public.planet VALUES (38, 'Sombrero‑Alpha‑II', 1, 13, false);
INSERT INTO public.planet VALUES (39, 'Sombrero‑Alpha‑III', 0, 13, false);
INSERT INTO public.planet VALUES (40, 'Sombrero‑Beta‑I', 0, 14, false);
INSERT INTO public.planet VALUES (41, 'Sombrero‑Beta‑II', 0, 14, false);
INSERT INTO public.planet VALUES (42, 'Sombrero‑Beta‑III', 2, 14, false);
INSERT INTO public.planet VALUES (43, 'Sombrero‑Gamma‑I', 1, 15, false);
INSERT INTO public.planet VALUES (44, 'Sombrero‑Gamma‑II', 0, 15, false);
INSERT INTO public.planet VALUES (45, 'Sombrero‑Gamma‑III', 0, 15, false);
INSERT INTO public.planet VALUES (46, 'LMC‑Alpha‑I', 0, 16, false);
INSERT INTO public.planet VALUES (47, 'LMC‑Alpha‑II', 0, 16, false);
INSERT INTO public.planet VALUES (48, 'LMC‑Alpha‑III', 1, 16, false);
INSERT INTO public.planet VALUES (49, 'LMC‑Beta‑I', 0, 17, false);
INSERT INTO public.planet VALUES (50, 'LMC‑Beta‑II', 0, 17, false);
INSERT INTO public.planet VALUES (51, 'LMC‑Beta‑III', 0, 17, false);
INSERT INTO public.planet VALUES (52, 'LMC‑Gamma‑I', 2, 18, false);
INSERT INTO public.planet VALUES (53, 'LMC‑Gamma‑II', 0, 18, false);
INSERT INTO public.planet VALUES (54, 'LMC‑Gamma‑III', 0, 18, false);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 8, true, 1);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 2, true, 1);
INSERT INTO public.star VALUES (3, 'Sirius', 0, true, 1);
INSERT INTO public.star VALUES (4, 'Alpheratz (Alpha Andromedae)', 0, true, 2);
INSERT INTO public.star VALUES (5, 'Mirach (Beta Andromedae)', 0, true, 2);
INSERT INTO public.star VALUES (6, 'Upsilon Andromedae A', 4, true, 2);
INSERT INTO public.star VALUES (7, 'B324', 0, true, 3);
INSERT INTO public.star VALUES (8, 'M33-013406.63', 0, true, 3);
INSERT INTO public.star VALUES (9, 'Var 83', 0, true, 3);
INSERT INTO public.star VALUES (10, 'Whirlpool‑Alpha', 0, true, 4);
INSERT INTO public.star VALUES (11, 'Whirlpool‑Beta', 0, true, 4);
INSERT INTO public.star VALUES (12, 'Whirlpool‑Gamma', 0, true, 4);
INSERT INTO public.star VALUES (13, 'Sombrero‑Alpha', 0, true, 5);
INSERT INTO public.star VALUES (14, 'Sombrero‑Beta', 0, true, 5);
INSERT INTO public.star VALUES (15, 'Sombrero‑Gamma', 0, true, 5);
INSERT INTO public.star VALUES (16, 'LMC‑Alpha', 0, true, 6);
INSERT INTO public.star VALUES (17, 'LMC‑Beta', 0, true, 6);
INSERT INTO public.star VALUES (18, 'LMC‑Gamma', 0, true, 6);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 24, true);


--
-- Name: orbit_orbit_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.orbit_orbit_id_seq', 7, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 54, true);


--
-- Name: star_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_galaxy_id_seq', 1, false);


--
-- Name: star_start_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_start_id_seq', 18, true);


--
-- Name: galaxy galaxy_galaxy_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_galaxy_id_key UNIQUE (galaxy_id);


--
-- Name: galaxy galaxy_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.galaxy
    ADD CONSTRAINT galaxy_pkey PRIMARY KEY (galaxy_id);


--
-- Name: moon moon_moon_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_moon_id_key UNIQUE (moon_id);


--
-- Name: moon moon_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_pkey PRIMARY KEY (moon_id);


--
-- Name: orbit orbit_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.orbit
    ADD CONSTRAINT orbit_name_key UNIQUE (name);


--
-- Name: orbit orbit_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.orbit
    ADD CONSTRAINT orbit_pkey PRIMARY KEY (orbit_id);


--
-- Name: planet planet_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_pkey PRIMARY KEY (planet_id);


--
-- Name: planet planet_planet_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_planet_id_key UNIQUE (planet_id);


--
-- Name: star star_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_pkey PRIMARY KEY (star_id);


--
-- Name: star star_star_id_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_star_id_key UNIQUE (star_id);


--
-- Name: moon moon_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


--
-- Name: orbit orbit_planet_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.orbit
    ADD CONSTRAINT orbit_planet_id_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id) ON DELETE CASCADE;


--
-- Name: planet planet_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.planet
    ADD CONSTRAINT planet_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

