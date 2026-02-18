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

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: galaxy; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.galaxy (
    galaxy_id integer NOT NULL,
    name character varying(100) NOT NULL,
    shape character varying(50) NOT NULL,
    size_in_light_years integer NOT NULL,
    distance_from_earth_ly integer NOT NULL,
    isolated boolean NOT NULL,
    visible_from_earth boolean NOT NULL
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
    planet_id integer NOT NULL,
    radius_in_km integer NOT NULL,
    tidally_locked boolean NOT NULL,
    has_atmosphere boolean NOT NULL,
    description text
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
    star_id integer NOT NULL,
    planet_type character varying(50) NOT NULL,
    radius_in_km integer NOT NULL,
    has_moons boolean NOT NULL,
    habitable boolean NOT NULL,
    description text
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
    name character varying(100) NOT NULL,
    galaxy_id integer NOT NULL,
    age_in_millions integer NOT NULL,
    supergiant boolean NOT NULL,
    visible_from_earth boolean NOT NULL
);


ALTER TABLE public.star OWNER TO freecodecamp;

--
-- Name: star_region; Type: TABLE; Schema: public; Owner: freecodecamp
--

CREATE TABLE public.star_region (
    star_region_id integer NOT NULL,
    name character varying(100) NOT NULL,
    star_id integer NOT NULL,
    average_star_mass numeric NOT NULL,
    dense boolean NOT NULL,
    visible_from_earth boolean NOT NULL
);


ALTER TABLE public.star_region OWNER TO freecodecamp;

--
-- Name: star_region_region_id_seq; Type: SEQUENCE; Schema: public; Owner: freecodecamp
--

CREATE SEQUENCE public.star_region_region_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.star_region_region_id_seq OWNER TO freecodecamp;

--
-- Name: star_region_region_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: freecodecamp
--

ALTER SEQUENCE public.star_region_region_id_seq OWNED BY public.star_region.star_region_id;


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
-- Name: star star_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star ALTER COLUMN star_id SET DEFAULT nextval('public.star_star_id_seq'::regclass);


--
-- Name: star_region star_region_id; Type: DEFAULT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_region ALTER COLUMN star_region_id SET DEFAULT nextval('public.star_region_region_id_seq'::regclass);


--
-- Data for Name: galaxy; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.galaxy (galaxy_id, name, shape, size_in_light_years, distance_from_earth_ly, isolated, visible_from_earth) FROM stdin;
1	Milky Way	Spiral	105700	0	f	t
2	Andromeda	Spiral	220000	2537000	f	t
3	Triangulum	Spiral	60000	3000000	f	t
4	Messier 81	Spiral	90000	12000000	t	t
5	Sombrero	Spiral	49000	31000000	t	t
6	Whirlpool	Spiral	60000	23000000	f	t
\.


--
-- Data for Name: moon; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.moon (moon_id, name, planet_id, radius_in_km, tidally_locked, has_atmosphere, description) FROM stdin;
1	Moon	3	1737	t	f	Earth's only natural satellite
2	Phobos	4	11	t	f	Mars inner moon
3	Deimos	4	6	t	f	Mars outer moon
4	Io	5	1821	t	f	Volcanically active moon of Jupiter
5	Europa	5	1561	t	f	Icy moon, potential subsurface ocean
6	Ganymede	5	2634	t	f	Largest moon in solar system
7	Callisto	5	2410	t	f	Heavily cratered, outermost Galilean moon
8	Titan	6	2575	t	t	Largest moon of Saturn, thick atmosphere
9	Rhea	6	764	t	f	Second largest moon of Saturn
10	Iapetus	6	734	t	f	Unique ridge along equator
11	Dione	6	561	t	f	Icy moon with bright and dark regions
12	Miranda	7	236	t	f	Smallest of Uranus' major moons
13	Ariel	7	578	t	f	Icy surface with canyons
14	Umbriel	7	584	t	f	Dark, heavily cratered
15	Titania	7	788	t	f	Largest moon of Uranus
16	Oberon	7	761	t	f	4th largest moon of Uranus
17	Triton	8	1353	t	f	Largest moon of Neptune, retrograde orbit
18	Nereid	8	170	f	f	Highly eccentric orbit
19	Andromeda I-a	9	1500	t	f	Representative moon for Andromeda I
20	Andromeda II-a	10	1200	t	f	Representative moon for Andromeda II
21	Triangulum I-a	11	1300	t	f	Representative moon for Triangulum I
22	Messier 81 I-a	12	1600	t	f	Representative moon for Messier 81
\.


--
-- Data for Name: planet; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.planet (planet_id, name, star_id, planet_type, radius_in_km, has_moons, habitable, description) FROM stdin;
1	Mercury	1	Terrestrial	2439	f	f	Closest planet to the Sun
2	Venus	1	Terrestrial	6051	f	f	Second planet from the Sun
3	Earth	1	Terrestrial	6371	t	t	Our home planet
4	Mars	1	Terrestrial	3389	t	f	Red planet
5	Jupiter	1	Gas Giant	69911	t	f	Largest planet in our Solar System
6	Saturn	1	Gas Giant	58232	t	f	Famous for its rings
7	Uranus	1	Ice Giant	25362	t	f	Rotates on its side
8	Neptune	1	Ice Giant	24622	t	f	Furhterst known planet from the Sun
9	Andromeda I	2	Gas Giant	70000	t	f	Representative planet in Andreomeda
10	Andromeda II	2	Terrestrial	5000	f	f	representative planet in Andromenda
11	Triangulum I	3	Terrestrial	6000	t	f	Representative planet in Triangulum
12	Messier 81 I	4	Gas Giant	75000	t	f	Representative planet in Messier 81
\.


--
-- Data for Name: star; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.star (star_id, name, galaxy_id, age_in_millions, supergiant, visible_from_earth) FROM stdin;
1	Sol	1	4600	f	t
2	Rigel	2	8000	t	t
3	Triangulum Star	3	6000	f	t
4	Bode Star	4	10000	f	t
5	Sombrero Star	5	9000	t	t
6	Whirlpool Star	6	7000	f	t
\.


--
-- Data for Name: star_region; Type: TABLE DATA; Schema: public; Owner: freecodecamp
--

COPY public.star_region (star_region_id, name, star_id, average_star_mass, dense, visible_from_earth) FROM stdin;
1	Solar Neighborhood	1	1.0	t	t
2	Andromeda Cluster	2	1.2	f	t
3	Triangulum Neighborhood	3	0.9	t	t
\.


--
-- Name: galaxy_galaxy_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.galaxy_galaxy_id_seq', 6, true);


--
-- Name: moon_moon_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.moon_moon_id_seq', 1, false);


--
-- Name: planet_planet_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.planet_planet_id_seq', 12, true);


--
-- Name: star_region_region_id_seq; Type: SEQUENCE SET; Schema: public; Owner: freecodecamp
--

SELECT pg_catalog.setval('public.star_region_region_id_seq', 3, true);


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
-- Name: star_region star_region_name_key; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_region
    ADD CONSTRAINT star_region_name_key UNIQUE (name);


--
-- Name: star_region star_region_pkey; Type: CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_region
    ADD CONSTRAINT star_region_pkey PRIMARY KEY (star_region_id);


--
-- Name: moon moon_planet_i_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.moon
    ADD CONSTRAINT moon_planet_i_fkey FOREIGN KEY (planet_id) REFERENCES public.planet(planet_id);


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
-- Name: star_region star_region_star_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: freecodecamp
--

ALTER TABLE ONLY public.star_region
    ADD CONSTRAINT star_region_star_id_fkey FOREIGN KEY (star_id) REFERENCES public.star(star_id);


--
-- PostgreSQL database dump complete
--

