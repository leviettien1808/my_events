--
-- PostgreSQL database dump
--

-- Dumped from database version 17.5
-- Dumped by pg_dump version 17.5

-- Started on 2025-08-26 13:06:38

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
-- TOC entry 217 (class 1259 OID 17044)
-- Name: cities; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.cities (
    name character varying(200) NOT NULL
);


ALTER TABLE public.cities OWNER TO postgres;

--
-- TOC entry 225 (class 1259 OID 17088)
-- Name: events; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.events (
    id integer NOT NULL,
    name character varying(300) NOT NULL,
    date_planned timestamp without time zone NOT NULL,
    image character varying(300),
    description text NOT NULL,
    max_participants integer,
    min_age integer,
    location_id integer,
    organizer_id integer,
    CONSTRAINT events_max_participants_check CHECK ((max_participants > 0)),
    CONSTRAINT events_min_age_check CHECK ((min_age > 0)),
    CONSTRAINT events_name_check CHECK ((length((name)::text) > 5))
);


ALTER TABLE public.events OWNER TO postgres;

--
-- TOC entry 224 (class 1259 OID 17087)
-- Name: events_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.events_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.events_id_seq OWNER TO postgres;

--
-- TOC entry 4862 (class 0 OID 0)
-- Dependencies: 224
-- Name: events_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.events_id_seq OWNED BY public.events.id;


--
-- TOC entry 227 (class 1259 OID 17124)
-- Name: events_tags; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.events_tags (
    event_id integer NOT NULL,
    tag_name character varying(100) NOT NULL
);


ALTER TABLE public.events_tags OWNER TO postgres;

--
-- TOC entry 226 (class 1259 OID 17109)
-- Name: events_users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.events_users (
    event_id integer NOT NULL,
    user_id integer NOT NULL
);


ALTER TABLE public.events_users OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 17050)
-- Name: locations; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.locations (
    id integer NOT NULL,
    title character varying(300),
    street character varying(300) NOT NULL,
    house_number character varying(10) NOT NULL,
    postal_code character varying(5) NOT NULL,
    city_name character varying(200)
);


ALTER TABLE public.locations OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 17049)
-- Name: locations_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.locations_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.locations_id_seq OWNER TO postgres;

--
-- TOC entry 4863 (class 0 OID 0)
-- Dependencies: 218
-- Name: locations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.locations_id_seq OWNED BY public.locations.id;


--
-- TOC entry 222 (class 1259 OID 17072)
-- Name: organizers; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.organizers (
    password character varying(500) NOT NULL,
    user_id integer NOT NULL
);


ALTER TABLE public.organizers OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 17082)
-- Name: tags; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.tags (
    name character varying(100) NOT NULL
);


ALTER TABLE public.tags OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 17064)
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    first_name character varying(300) NOT NULL,
    last_name character varying(300) NOT NULL,
    birthdate date NOT NULL,
    email character varying(300) NOT NULL
);


ALTER TABLE public.users OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 17063)
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO postgres;

--
-- TOC entry 4864 (class 0 OID 0)
-- Dependencies: 220
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- TOC entry 4673 (class 2604 OID 17091)
-- Name: events id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.events ALTER COLUMN id SET DEFAULT nextval('public.events_id_seq'::regclass);


--
-- TOC entry 4671 (class 2604 OID 17053)
-- Name: locations id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.locations ALTER COLUMN id SET DEFAULT nextval('public.locations_id_seq'::regclass);


--
-- TOC entry 4672 (class 2604 OID 17067)
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- TOC entry 4846 (class 0 OID 17044)
-- Dependencies: 217
-- Data for Name: cities; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.cities (name) FROM stdin;
New York
Los Angeles
Chicago
Houston
Phoenix
\.


--
-- TOC entry 4854 (class 0 OID 17088)
-- Dependencies: 225
-- Data for Name: events; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.events (id, name, date_planned, image, description, max_participants, min_age, location_id, organizer_id) FROM stdin;
1	Summer Music Festival	2024-06-15 18:00:00	http://example.com/image1.jpg	An exciting outdoor music festival featuring top artists.	500	18	1	1
2	Art Exhibition Opening	2024-07-10 19:00:00	http://example.com/image2.jpg	Join us for the grand opening of a contemporary art exhibition.	200	16	2	2
3	Tech Conference 2024	2024-08-05 09:00:00	http://example.com/image3.jpg	A conference for tech enthusiasts and professionals.	300	21	3	1
4	City Marathon	2024-09-20 07:00:00	http://example.com/image4.jpg	Annual city marathon open to runners of all levels.	1000	16	4	2
5	Food & Wine Tasting	2024-10-12 17:00:00	http://example.com/image5.jpg	An evening of gourmet food and fine wines.	150	21	5	1
\.


--
-- TOC entry 4856 (class 0 OID 17124)
-- Dependencies: 227
-- Data for Name: events_tags; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.events_tags (event_id, tag_name) FROM stdin;
1	Music
1	Food & Drink
2	Art
3	Technology
3	Networking
4	Sports
5	Food & Drink
5	Travel
\.


--
-- TOC entry 4855 (class 0 OID 17109)
-- Dependencies: 226
-- Data for Name: events_users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.events_users (event_id, user_id) FROM stdin;
1	1
1	2
2	3
3	4
4	5
5	1
5	3
\.


--
-- TOC entry 4848 (class 0 OID 17050)
-- Dependencies: 219
-- Data for Name: locations; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.locations (id, title, street, house_number, postal_code, city_name) FROM stdin;
1	Central Park	5th Ave	59	10022	New York
2	Griffith Observatory	2800 E Observatory Rd		90027	Los Angeles
3	Millennium Park	201 E Randolph St		60601	Chicago
4	Space Center Houston	1601 E NASA Pkwy		77058	Houston
5	Desert Botanical Garden	1201 N Galvin Pkwy		85008	Phoenix
6	\N	334 Furman St		11201	New York
\.


--
-- TOC entry 4851 (class 0 OID 17072)
-- Dependencies: 222
-- Data for Name: organizers; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.organizers (password, user_id) FROM stdin;
hashed_password_1	1
hashed_password_2	2
\.


--
-- TOC entry 4852 (class 0 OID 17082)
-- Dependencies: 223
-- Data for Name: tags; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.tags (name) FROM stdin;
Music
Art
Technology
Sports
Education
Health
Business
Food & Drink
Travel
Networking
\.


--
-- TOC entry 4850 (class 0 OID 17064)
-- Dependencies: 221
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, first_name, last_name, birthdate, email) FROM stdin;
1	John	Doe	1990-01-15	john@test.com
2	Jane	Smith	1985-05-20	jane@test.com
3	Alice	Johnson	1992-07-30	alice@test.com
4	Bob	Brown	1988-11-12	bob@test.com
5	Charlie	Davis	1995-03-25	charlie@test.com
\.


--
-- TOC entry 4865 (class 0 OID 0)
-- Dependencies: 224
-- Name: events_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.events_id_seq', 5, true);


--
-- TOC entry 4866 (class 0 OID 0)
-- Dependencies: 218
-- Name: locations_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.locations_id_seq', 6, true);


--
-- TOC entry 4867 (class 0 OID 0)
-- Dependencies: 220
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 5, true);


--
-- TOC entry 4678 (class 2606 OID 17048)
-- Name: cities cities_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.cities
    ADD CONSTRAINT cities_pkey PRIMARY KEY (name);


--
-- TOC entry 4688 (class 2606 OID 17098)
-- Name: events events_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.events
    ADD CONSTRAINT events_pkey PRIMARY KEY (id);


--
-- TOC entry 4692 (class 2606 OID 17128)
-- Name: events_tags events_tags_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.events_tags
    ADD CONSTRAINT events_tags_pkey PRIMARY KEY (event_id, tag_name);


--
-- TOC entry 4690 (class 2606 OID 17113)
-- Name: events_users events_users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.events_users
    ADD CONSTRAINT events_users_pkey PRIMARY KEY (event_id, user_id);


--
-- TOC entry 4680 (class 2606 OID 17057)
-- Name: locations locations_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.locations
    ADD CONSTRAINT locations_pkey PRIMARY KEY (id);


--
-- TOC entry 4684 (class 2606 OID 17076)
-- Name: organizers organizers_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.organizers
    ADD CONSTRAINT organizers_pkey PRIMARY KEY (user_id);


--
-- TOC entry 4686 (class 2606 OID 17086)
-- Name: tags tags_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.tags
    ADD CONSTRAINT tags_pkey PRIMARY KEY (name);


--
-- TOC entry 4682 (class 2606 OID 17071)
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- TOC entry 4695 (class 2606 OID 17099)
-- Name: events events_location_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.events
    ADD CONSTRAINT events_location_id_fkey FOREIGN KEY (location_id) REFERENCES public.locations(id) ON DELETE CASCADE;


--
-- TOC entry 4696 (class 2606 OID 17104)
-- Name: events events_organizer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.events
    ADD CONSTRAINT events_organizer_id_fkey FOREIGN KEY (organizer_id) REFERENCES public.organizers(user_id) ON DELETE CASCADE;


--
-- TOC entry 4699 (class 2606 OID 17129)
-- Name: events_tags events_tags_event_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.events_tags
    ADD CONSTRAINT events_tags_event_id_fkey FOREIGN KEY (event_id) REFERENCES public.events(id) ON DELETE CASCADE;


--
-- TOC entry 4700 (class 2606 OID 17134)
-- Name: events_tags events_tags_tag_name_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.events_tags
    ADD CONSTRAINT events_tags_tag_name_fkey FOREIGN KEY (tag_name) REFERENCES public.tags(name) ON DELETE CASCADE;


--
-- TOC entry 4697 (class 2606 OID 17114)
-- Name: events_users events_users_event_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.events_users
    ADD CONSTRAINT events_users_event_id_fkey FOREIGN KEY (event_id) REFERENCES public.events(id) ON DELETE CASCADE;


--
-- TOC entry 4698 (class 2606 OID 17119)
-- Name: events_users events_users_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.events_users
    ADD CONSTRAINT events_users_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- TOC entry 4693 (class 2606 OID 17058)
-- Name: locations locations_city_name_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.locations
    ADD CONSTRAINT locations_city_name_fkey FOREIGN KEY (city_name) REFERENCES public.cities(name) ON UPDATE CASCADE ON DELETE RESTRICT;


--
-- TOC entry 4694 (class 2606 OID 17077)
-- Name: organizers organizers_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.organizers
    ADD CONSTRAINT organizers_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


-- Completed on 2025-08-26 13:06:39

--
-- PostgreSQL database dump complete
--

