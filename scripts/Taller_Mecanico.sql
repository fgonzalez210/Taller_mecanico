--
-- PostgreSQL database dump
--

-- Dumped from database version 15.13
-- Dumped by pg_dump version 15.13

-- Started on 2025-08-13 04:22:23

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
-- TOC entry 217 (class 1259 OID 16435)
-- Name: clientes; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.clientes (
    id integer NOT NULL,
    nombre character varying(50) NOT NULL,
    telefono character varying(11),
    ciudad character varying(11)
);


ALTER TABLE public.clientes OWNER TO postgres;

--
-- TOC entry 216 (class 1259 OID 16434)
-- Name: clientes_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.clientes_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.clientes_id_seq OWNER TO postgres;

--
-- TOC entry 3352 (class 0 OID 0)
-- Dependencies: 216
-- Name: clientes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.clientes_id_seq OWNED BY public.clientes.id;


--
-- TOC entry 215 (class 1259 OID 16427)
-- Name: empleados; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.empleados (
    id integer NOT NULL,
    nombre character varying(50) NOT NULL,
    cargo character varying(50) NOT NULL,
    fecha_ingreso date,
    salario numeric(10,2)
);


ALTER TABLE public.empleados OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16458)
-- Name: empleados_altos_view; Type: VIEW; Schema: public; Owner: postgres
--

CREATE VIEW public.empleados_altos_view AS
 SELECT empleados.id,
    empleados.nombre,
    empleados.salario
   FROM public.empleados
  WHERE (empleados.salario > ( SELECT avg(empleados_1.salario) AS avg
           FROM public.empleados empleados_1));


ALTER TABLE public.empleados_altos_view OWNER TO postgres;

--
-- TOC entry 214 (class 1259 OID 16426)
-- Name: empleados_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.empleados_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.empleados_id_seq OWNER TO postgres;

--
-- TOC entry 3353 (class 0 OID 0)
-- Dependencies: 214
-- Name: empleados_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.empleados_id_seq OWNED BY public.empleados.id;


--
-- TOC entry 219 (class 1259 OID 16442)
-- Name: ordenes_trabajo; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.ordenes_trabajo (
    id integer NOT NULL,
    id_empleado integer,
    id_cliente integer,
    fecha_inicio date NOT NULL,
    fecha_fin date,
    estado character varying(20),
    costo numeric(8,2)
);


ALTER TABLE public.ordenes_trabajo OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 16441)
-- Name: ordenes_trabajo_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.ordenes_trabajo_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER TABLE public.ordenes_trabajo_id_seq OWNER TO postgres;

--
-- TOC entry 3354 (class 0 OID 0)
-- Dependencies: 218
-- Name: ordenes_trabajo_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.ordenes_trabajo_id_seq OWNED BY public.ordenes_trabajo.id;


--
-- TOC entry 3188 (class 2604 OID 16438)
-- Name: clientes id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes ALTER COLUMN id SET DEFAULT nextval('public.clientes_id_seq'::regclass);


--
-- TOC entry 3187 (class 2604 OID 16430)
-- Name: empleados id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.empleados ALTER COLUMN id SET DEFAULT nextval('public.empleados_id_seq'::regclass);


--
-- TOC entry 3189 (class 2604 OID 16445)
-- Name: ordenes_trabajo id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ordenes_trabajo ALTER COLUMN id SET DEFAULT nextval('public.ordenes_trabajo_id_seq'::regclass);


--
-- TOC entry 3344 (class 0 OID 16435)
-- Dependencies: 217
-- Data for Name: clientes; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.clientes (id, nombre, telefono, ciudad) FROM stdin;
2	Carmen Gutierrez	3202074480	Cali
3	Andres Torres	3118502538	Bogota
4	Manuel Beltran	7909706	Medellin
5	Arnulfo mendez	7851742	Tolima
6	Ximena Lozano	3225698775	Medellin
7	Andrea Betancour	7908977	Bogota
1	Alirio Gomez	3002022202	Bogota
\.


--
-- TOC entry 3342 (class 0 OID 16427)
-- Dependencies: 215
-- Data for Name: empleados; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.empleados (id, nombre, cargo, fecha_ingreso, salario) FROM stdin;
2	Luis Garcia	Electrico	2019-12-15	2000.25
6	Pepe Ramirez	Electrico	2016-12-12	2000.25
1	Mario Mendoza	Mecanico	2020-01-16	1800.20
3	Alfonso Prada	Mecanico	2022-01-02	1800.20
4	Margarita Gomez	Aseadora	2020-03-08	800.65
5	Lucero Perez	Comercial	2020-08-10	2500.02
\.


--
-- TOC entry 3346 (class 0 OID 16442)
-- Dependencies: 219
-- Data for Name: ordenes_trabajo; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.ordenes_trabajo (id, id_empleado, id_cliente, fecha_inicio, fecha_fin, estado, costo) FROM stdin;
1	1	1	2024-10-12	2025-01-02	Terminado	1500.00
2	1	3	2025-09-06	\N	En proceso	5000.25
3	2	5	2020-08-10	2020-09-12	Terminado	2800.10
4	2	4	2025-01-02	\N	Abierta	8000.96
5	3	7	2024-02-03	2025-02-15	Abierta	500.12
6	3	1	2025-02-04	2025-03-06	Terminado	200.20
7	3	2	2024-10-10	2024-10-12	Terminado	8000.90
8	4	4	2025-10-05	2025-10-08	Abierta	200.12
9	2	2	2024-12-02	\N	Abierta	800.50
10	2	1	2023-10-12	2024-12-08	Terminado	5000.87
11	3	1	2025-05-04	\N	Terminado	100.56
\.


--
-- TOC entry 3355 (class 0 OID 0)
-- Dependencies: 216
-- Name: clientes_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.clientes_id_seq', 7, true);


--
-- TOC entry 3356 (class 0 OID 0)
-- Dependencies: 214
-- Name: empleados_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.empleados_id_seq', 6, true);


--
-- TOC entry 3357 (class 0 OID 0)
-- Dependencies: 218
-- Name: ordenes_trabajo_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.ordenes_trabajo_id_seq', 11, true);


--
-- TOC entry 3193 (class 2606 OID 16440)
-- Name: clientes clientes_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.clientes
    ADD CONSTRAINT clientes_pkey PRIMARY KEY (id);


--
-- TOC entry 3191 (class 2606 OID 16432)
-- Name: empleados empleados_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.empleados
    ADD CONSTRAINT empleados_pkey PRIMARY KEY (id);


--
-- TOC entry 3195 (class 2606 OID 16447)
-- Name: ordenes_trabajo ordenes_trabajo_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ordenes_trabajo
    ADD CONSTRAINT ordenes_trabajo_pkey PRIMARY KEY (id);


--
-- TOC entry 3196 (class 2606 OID 16453)
-- Name: ordenes_trabajo ordenes_trabajo_id_cliente_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ordenes_trabajo
    ADD CONSTRAINT ordenes_trabajo_id_cliente_fkey FOREIGN KEY (id_cliente) REFERENCES public.clientes(id);


--
-- TOC entry 3197 (class 2606 OID 16448)
-- Name: ordenes_trabajo ordenes_trabajo_id_empleado_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.ordenes_trabajo
    ADD CONSTRAINT ordenes_trabajo_id_empleado_fkey FOREIGN KEY (id_empleado) REFERENCES public.empleados(id);


-- Completed on 2025-08-13 04:22:23

--
-- PostgreSQL database dump complete
--

