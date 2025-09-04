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
    name character varying(100) NOT NULL,
    galaxy_type text NOT NULL,
    description text,
    distance_from_earth integer,
    age_in_millions_of_years numeric NOT NULL,
    has_black_hole boolean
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
    name character varying(100) NOT NULL,
    description text,
    is_spherical boolean,
    distance_from_earth integer NOT NULL,
    mass integer NOT NULL,
    planet_id integer NOT NULL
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
    name character varying(100) NOT NULL,
    planet_type text NOT NULL,
    description text,
    mass integer NOT NULL,
    age_in_millions_of_years numeric NOT NULL,
    has_life boolean,
    is_spherical boolean,
    star_id integer NOT NULL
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
-- Name: satellite; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.satellite (
    satellite_id integer NOT NULL,
    name character varying(100) NOT NULL,
    description text,
    launch_year integer NOT NULL,
    is_operational boolean NOT NULL,
    mission_duration numeric NOT NULL
);


ALTER TABLE public.satellite OWNER TO freecodecamp;

--
-- Name: satellite_satellite_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.satellite_satellite_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.satellite_satellite_id_seq OWNER TO freecodecamp;

--
-- Name: satellite_satellite_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.satellite_satellite_id_seq OWNED BY public.satellite.satellite_id;


--
-- Name: star; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star (
    star_id integer NOT NULL,
    name character varying(100) NOT NULL,
    star_type text NOT NULL,
    description text,
    mass integer NOT NULL,
    distance_from_earth integer,
    age_in_millions_of_years numeric NOT NULL,
    galaxy_id integer NOT NULL,
    visible_from_earth boolean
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
-- Name: satellite satellite_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.satellite ALTER COLUMN satellite_id SET DEFAULT nextval('public.satellite_satellite_id_seq'::regclass);


--
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.galaxy VALUES (1, 'Milky Way', 'Spiral', 'Our home galaxy', 0, 13600, true);
INSERT INTO public.galaxy VALUES (2, 'Andromeda', 'Spiral', 'Nearest large galaxy', 2500000, 10000, true);
INSERT INTO public.galaxy VALUES (3, 'Triangulum', 'Spiral', 'Small spiral galaxy', 3000000, 12000, false);
INSERT INTO public.galaxy VALUES (4, 'Whirlpool', 'Spiral', 'Well-known spiral galaxy', 23000000, 8000, true);
INSERT INTO public.galaxy VALUES (5, 'Sombrero', 'Elliptical', 'Galaxy with a bright nucleus', 29000000, 9000, false);
INSERT INTO public.galaxy VALUES (6, 'Messier 87', 'Elliptical', 'Supergiant elliptical galaxy', 53000000, 13000, true);


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.moon VALUES (1, 'Wolf Moon', 'January full moon', true, 384400, 0, 1);
INSERT INTO public.moon VALUES (2, 'Snow Moon', 'February full moon', true, 384400, 0, 1);
INSERT INTO public.moon VALUES (3, 'Worm Moon', 'March full moon', true, 384400, 0, 1);
INSERT INTO public.moon VALUES (4, 'Pink Moon', 'April full moon', true, 384400, 0, 1);
INSERT INTO public.moon VALUES (5, 'Flower Moon', 'May full moon', true, 384400, 0, 1);
INSERT INTO public.moon VALUES (6, 'Strawberry Moon', 'June full moon', true, 384400, 0, 1);
INSERT INTO public.moon VALUES (7, 'Buck Moon', 'July full moon', true, 384400, 0, 1);
INSERT INTO public.moon VALUES (8, 'Sturgeon Moon', 'August full moon', true, 384400, 0, 1);
INSERT INTO public.moon VALUES (9, 'Harvest Moon', 'September full moon', true, 384400, 0, 1);
INSERT INTO public.moon VALUES (10, 'Hunter''s Moon', 'October full moon', true, 384400, 0, 1);
INSERT INTO public.moon VALUES (11, 'Beaver Moon', 'November full moon', true, 384400, 0, 1);
INSERT INTO public.moon VALUES (12, 'Cold Moon', 'December full moon', true, 384400, 0, 1);
INSERT INTO public.moon VALUES (13, 'Ganymede', 'Largest moon in the Solar System', true, 628730000, 0, 3);
INSERT INTO public.moon VALUES (14, 'Callisto', 'Second-largest moon of Jupiter', true, 628730000, 0, 3);
INSERT INTO public.moon VALUES (15, 'Io', 'Volcanically active moon', true, 628730000, 0, 3);
INSERT INTO public.moon VALUES (16, 'Europa', 'Icy moon with possible subsurface ocean', true, 628730000, 0, 3);
INSERT INTO public.moon VALUES (17, 'Amalthea', 'Small red-tinted inner moon', false, 628730000, 0, 3);
INSERT INTO public.moon VALUES (18, 'Himalia', 'Irregular outer moon', false, 628730000, 0, 3);
INSERT INTO public.moon VALUES (19, 'Thebe', 'Small inner moon of Jupiter', false, 628730000, 0, 3);
INSERT INTO public.moon VALUES (20, 'Elara', 'Retrograde outer moon', false, 628730000, 0, 3);


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.planet VALUES (1, 'Earth', 'Terrestrial', 'Our home planet', 1, 4500, true, true, 1);
INSERT INTO public.planet VALUES (2, 'Mars', 'Terrestrial', 'Red planet', 0, 4500, false, true, 1);
INSERT INTO public.planet VALUES (3, 'Jupiter', 'Gas Giant', 'Largest planet', 318, 4500, false, true, 1);
INSERT INTO public.planet VALUES (4, 'Mercury', 'Terrestrial', 'Closest to the Sun', 0, 4500, false, true, 1);
INSERT INTO public.planet VALUES (5, 'Venus', 'Terrestrial', '
Hottest planet', 1, 4500, false, true, 1);
INSERT INTO public.planet VALUES (6, 'Saturn', 'Gas Giant', 'Known for its rings
', 95, 4500, false, true, 1);
INSERT INTO public.planet VALUES (7, 'Uranus', 'Ice Giant', 'Rotates on its side', 15, 4500, false, true, 1);
INSERT INTO public.planet VALUES (8, 'Neptune', 'Ice Giant', 'Farthest known planet', 17, 4500, false, true, 1);
INSERT INTO public.planet VALUES (9, 'Kepler-22b', 'Super-Earth', 'Possibly habitable', 10, 6000, true, true, 3);
INSERT INTO public.planet VALUES (10, 'Kepler-442b', 'Super-Earth', 'Likely habitable', 5, 7000, true, true, 3);
INSERT INTO public.planet VALUES (11, 'HD 209458 b', 'Gas Giant', 'Hot Jupiter', 200, 4000, false, true, 5);
INSERT INTO public.planet VALUES (12, 'TRAPPIST-1e', 'Terrestrial', 'Habitable zone planet', 1, 700, true, true, 2);


--
-- Data for Name: satellite; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.satellite VALUES (4, 'Landsat 1', 'First US Earth-observing satellite in the Landsat series', 1972, false, 6.5);
INSERT INTO public.satellite VALUES (5, 'Hubble Space Telescope', 'Famous space telescope observing the cosmos since 1990', 1990, true, 35);
INSERT INTO public.satellite VALUES (6, 'Vanguard 2', 'First weather satellite measuring cloud cover (launched 1959)', 1959, false, 10);


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

INSERT INTO public.star VALUES (1, 'Sun', 'G-type Main Sequence', 'Star of the solar system', 1, 0, 4600, 1, true);
INSERT INTO public.star VALUES (2, 'Proxima Centauri', 'Red Dwarf', 'Closest star to the Sun', 0, 4, 4500, 1, true);
INSERT INTO public.star VALUES (3, 'Sirius', 'A-type Main Sequence', 'Brightest star in the night sky', 2, 8, 250, 1, true);
INSERT INTO public.star VALUES (4, 'Betelgeuse', 'Red Supergiant', 'Bright red star in Orion', 20, 640, 10000, 4, true);
INSERT INTO public.star VALUES (5, 'Rigel', 'Blue Supergiant', 'Bright star in Orion', 21, 860, 9000, 4, true);
INSERT INTO public.star VALUES (6, 'Alpha Centauri A', 'G-type', 'Part of the Alpha Centauri system', 1, 4, 5000, 2, true);


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 1, false);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 20, true);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 1, false);


--
-- Name: satellite_satellite_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.satellite_satellite_id_seq', 6, true);


--
-- Name: star_star_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_star_id_seq', 1, false);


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
-- Name: satellite satellite_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.satellite
    ADD CONSTRAINT satellite_name_key UNIQUE (name);


--
-- Name: satellite satellite_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.satellite
    ADD CONSTRAINT satellite_pkey PRIMARY KEY (satellite_id);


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
-- Name: star star_galaxy_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star
    ADD CONSTRAINT star_galaxy_id_fkey FOREIGN KEY (galaxy_id) REFERENCES public.galaxy(galaxy_id);


--
-- PostgreSQL database dump complete
--

