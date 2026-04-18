--
-- PostgreSQL database dump
--

\restrict d3Li9sx46whrHLyb6oQDHLltRw0JGhUeq8xtxftF6ef7kgn9fKQhXgcI8YiI9Cp

-- Dumped from database version 18.3
-- Dumped by pg_dump version 18.3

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
-- Name: categories; Type: TABLE; Schema: public; Owner: app
--

CREATE TABLE public.categories (
    id integer NOT NULL,
    name text NOT NULL
);


ALTER TABLE public.categories OWNER TO app;

--
-- Name: categories_id_seq; Type: SEQUENCE; Schema: public; Owner: app
--

CREATE SEQUENCE public.categories_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.categories_id_seq OWNER TO app;

--
-- Name: categories_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: app
--

ALTER SEQUENCE public.categories_id_seq OWNED BY public.categories.id;


--
-- Name: manufacturers; Type: TABLE; Schema: public; Owner: app
--

CREATE TABLE public.manufacturers (
    id integer NOT NULL,
    name text NOT NULL
);


ALTER TABLE public.manufacturers OWNER TO app;

--
-- Name: manufacturers_id_seq; Type: SEQUENCE; Schema: public; Owner: app
--

CREATE SEQUENCE public.manufacturers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.manufacturers_id_seq OWNER TO app;

--
-- Name: manufacturers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: app
--

ALTER SEQUENCE public.manufacturers_id_seq OWNED BY public.manufacturers.id;


--
-- Name: order_items; Type: TABLE; Schema: public; Owner: app
--

CREATE TABLE public.order_items (
    order_id integer NOT NULL,
    product_article text NOT NULL,
    quantity integer
);


ALTER TABLE public.order_items OWNER TO app;

--
-- Name: orders; Type: TABLE; Schema: public; Owner: app
--

CREATE TABLE public.orders (
    id integer NOT NULL,
    client_id integer,
    pickup_point_id integer,
    order_date timestamp without time zone,
    delivery_date timestamp without time zone,
    status text,
    pickup_code text
);


ALTER TABLE public.orders OWNER TO app;

--
-- Name: orders_id_seq; Type: SEQUENCE; Schema: public; Owner: app
--

CREATE SEQUENCE public.orders_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.orders_id_seq OWNER TO app;

--
-- Name: orders_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: app
--

ALTER SEQUENCE public.orders_id_seq OWNED BY public.orders.id;


--
-- Name: pickup_points; Type: TABLE; Schema: public; Owner: app
--

CREATE TABLE public.pickup_points (
    id integer NOT NULL,
    address text NOT NULL
);


ALTER TABLE public.pickup_points OWNER TO app;

--
-- Name: pickup_points_id_seq; Type: SEQUENCE; Schema: public; Owner: app
--

CREATE SEQUENCE public.pickup_points_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.pickup_points_id_seq OWNER TO app;

--
-- Name: pickup_points_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: app
--

ALTER SEQUENCE public.pickup_points_id_seq OWNED BY public.pickup_points.id;


--
-- Name: products; Type: TABLE; Schema: public; Owner: app
--

CREATE TABLE public.products (
    article text NOT NULL,
    name text,
    unit text,
    price numeric(10,2),
    category_id integer,
    manufacturer_id integer,
    supplier_id integer,
    discount_percent integer,
    stock_quantity integer,
    description text,
    photo_path text
);


ALTER TABLE public.products OWNER TO app;

--
-- Name: roles; Type: TABLE; Schema: public; Owner: app
--

CREATE TABLE public.roles (
    id integer NOT NULL,
    name text NOT NULL
);


ALTER TABLE public.roles OWNER TO app;

--
-- Name: roles_id_seq; Type: SEQUENCE; Schema: public; Owner: app
--

CREATE SEQUENCE public.roles_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.roles_id_seq OWNER TO app;

--
-- Name: roles_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: app
--

ALTER SEQUENCE public.roles_id_seq OWNED BY public.roles.id;


--
-- Name: suppliers; Type: TABLE; Schema: public; Owner: app
--

CREATE TABLE public.suppliers (
    id integer NOT NULL,
    name text NOT NULL
);


ALTER TABLE public.suppliers OWNER TO app;

--
-- Name: suppliers_id_seq; Type: SEQUENCE; Schema: public; Owner: app
--

CREATE SEQUENCE public.suppliers_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.suppliers_id_seq OWNER TO app;

--
-- Name: suppliers_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: app
--

ALTER SEQUENCE public.suppliers_id_seq OWNED BY public.suppliers.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: app
--

CREATE TABLE public.users (
    id integer NOT NULL,
    login text NOT NULL,
    password_hash text NOT NULL,
    full_name text NOT NULL,
    role_id integer
);


ALTER TABLE public.users OWNER TO app;

--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: app
--

CREATE SEQUENCE public.users_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.users_id_seq OWNER TO app;

--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: app
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: categories id; Type: DEFAULT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.categories ALTER COLUMN id SET DEFAULT nextval('public.categories_id_seq'::regclass);


--
-- Name: manufacturers id; Type: DEFAULT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.manufacturers ALTER COLUMN id SET DEFAULT nextval('public.manufacturers_id_seq'::regclass);


--
-- Name: orders id; Type: DEFAULT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.orders ALTER COLUMN id SET DEFAULT nextval('public.orders_id_seq'::regclass);


--
-- Name: pickup_points id; Type: DEFAULT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.pickup_points ALTER COLUMN id SET DEFAULT nextval('public.pickup_points_id_seq'::regclass);


--
-- Name: roles id; Type: DEFAULT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.roles ALTER COLUMN id SET DEFAULT nextval('public.roles_id_seq'::regclass);


--
-- Name: suppliers id; Type: DEFAULT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.suppliers ALTER COLUMN id SET DEFAULT nextval('public.suppliers_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: categories; Type: TABLE DATA; Schema: public; Owner: app
--

COPY public.categories (id, name) FROM stdin;
1	Женская обувь
2	Мужская обувь
\.


--
-- Data for Name: manufacturers; Type: TABLE DATA; Schema: public; Owner: app
--

COPY public.manufacturers (id, name) FROM stdin;
1	Рос
2	Marco Tozzi
3	Rieker
4	CROSBY
5	Alessio Nesca
6	Kari
\.


--
-- Data for Name: order_items; Type: TABLE DATA; Schema: public; Owner: app
--

COPY public.order_items (order_id, product_article, quantity) FROM stdin;
1	D572U8	10
1	J384T6	10
2	G783F5	1
2	H782T5	1
3	F635R4	2
3	А112Т4	2
4	D329H3	4
4	F572H7	5
5	E482R4	5
5	S213E3	5
6	F635R4	2
6	А112Т4	2
7	G783F5	1
7	H782T5	1
8	D572U8	10
8	J384T6	10
9	D329H3	4
9	F572H7	5
10	G432E4	1
10	B320R5	5
\.


--
-- Data for Name: orders; Type: TABLE DATA; Schema: public; Owner: app
--

COPY public.orders (id, client_id, pickup_point_id, order_date, delivery_date, status, pickup_code) FROM stdin;
1	2	3	2025-02-28 00:00:00	2025-04-26 00:00:00	Завершен	907
2	1	11	2022-09-28 00:00:00	2025-04-21 00:00:00	Завершен	902
3	4	2	2025-03-17 00:00:00	2025-04-24 00:00:00	Завершен	905
4	3	19	2025-03-31 00:00:00	2025-04-27 00:00:00	Новый	908
5	4	19	2025-04-03 00:00:00	2025-04-29 00:00:00	Новый	910
6	4	1	2025-02-27 00:00:00	2025-04-20 00:00:00	Завершен	901
7	1	15	2025-03-01 00:00:00	2025-04-25 00:00:00	Завершен	906
8	2	2	2025-03-21 00:00:00	2025-04-22 00:00:00	Завершен	903
9	3	11	2025-02-20 00:00:00	2025-04-23 00:00:00	Завершен	904
10	4	5	2025-04-02 00:00:00	2025-04-28 00:00:00	Новый	909
\.


--
-- Data for Name: pickup_points; Type: TABLE DATA; Schema: public; Owner: app
--

COPY public.pickup_points (id, address) FROM stdin;
1	420151, г. Лесной, ул. Вишневая, 32
2	125061, г. Лесной, ул. Подгорная, 8
3	630370, г. Лесной, ул. Шоссейная, 24
4	400562, г. Лесной, ул. Зеленая, 32
5	614510, г. Лесной, ул. Маяковского, 47
6	410542, г. Лесной, ул. Светлая, 46
7	620839, г. Лесной, ул. Цветочная, 8
8	443890, г. Лесной, ул. Коммунистическая, 1
9	603379, г. Лесной, ул. Спортивная, 46
10	603721, г. Лесной, ул. Гоголя, 41
11	410172, г. Лесной, ул. Северная, 13
12	614611, г. Лесной, ул. Молодежная, 50
13	454311, г.Лесной, ул. Новая, 19
14	660007, г.Лесной, ул. Октябрьская, 19
15	603036, г. Лесной, ул. Садовая, 4
16	394060, г.Лесной, ул. Фрунзе, 43
17	410661, г. Лесной, ул. Школьная, 50
18	625590, г. Лесной, ул. Коммунистическая, 20
19	625683, г. Лесной, ул. 8 Марта
\.


--
-- Data for Name: products; Type: TABLE DATA; Schema: public; Owner: app
--

COPY public.products (article, name, unit, price, category_id, manufacturer_id, supplier_id, discount_percent, stock_quantity, description, photo_path) FROM stdin;
D329H3	Полуботинки	шт.	1890.00	1	5	1	4	4	Полуботинки Alessio Nesca женские 3-30797-47, размер 37, цвет: бордовый	8.jpg
S326R5	Тапочки	шт.	9900.00	2	4	1	17	15	Мужские кожаные тапочки "Профиль С.Дали"	\N
K345R4	Полуботинки	шт.	2100.00	2	4	1	2	3	407700/01-02 Полуботинки мужские CROSBY	\N
S634B5	Кеды	шт.	5500.00	2	4	1	3	0	Кеды Caprice мужские демисезонные, размер 42, цвет черный	\N
S213E3	Полуботинки	шт.	2156.00	2	4	1	3	6	407700/01-01 Полуботинки мужские CROSBY	\N
H535R5	Ботинки	шт.	2300.00	1	3	1	2	7	Женские Ботинки демисезонные	\N
D268G5	Туфли	шт.	4399.00	1	3	1	3	12	Туфли Rieker женские демисезонные, размер 36, цвет коричневый	\N
F427R5	Ботинки	шт.	11800.00	1	3	1	15	11	Ботинки на молнии с декоративной пряжкой FRAU	\N
O754F4	Туфли	шт.	5400.00	1	3	1	4	18	Туфли женские демисезонные Rieker артикул 55073-68/37	\N
M542T5	Кроссовки	шт.	2800.00	2	3	1	18	3	Кроссовки мужские TOFA	\N
B431R5	Ботинки	шт.	2700.00	2	3	1	2	5	Мужские кожаные ботинки/мужские ботинки	\N
J384T6	Ботинки	шт.	3800.00	2	3	1	2	16	B3430/14 Полуботинки мужские Rieker	5.jpg
F635R4	Ботинки	шт.	3244.00	1	2	1	2	13	Ботинки Marco Tozzi женские демисезонные, размер 39, цвет бежевый	2.jpg
D572U8	Кроссовки	шт.	4100.00	2	1	1	3	6	129615-4 Кроссовки мужские	6.jpg
L754R4	Полуботинки	шт.	1700.00	1	6	2	2	7	Полуботинки kari женские WB2020SS-26, размер 38, цвет: черный	\N
D364R4	Туфли	шт.	12400.00	1	6	2	16	5	Туфли Luiza Belly женские Kate-lazo черные из натуральной замши	\N
G531F4	Ботинки	шт.	6600.00	1	6	2	12	9	Ботинки женские зимние ROMER арт. 893167-01 Черный	\N
E482R4	Полуботинки	шт.	1800.00	1	6	2	2	14	Полуботинки kari женские MYZ20S-149, размер 41, цвет: черный	\N
G432E4	Туфли	шт.	2800.00	1	6	2	3	15	Туфли kari женские TR-YR-413017, размер 37, цвет: черный	10.jpg
А112Т4	Ботинки	шт.	4990.00	1	6	2	3	6	Женские Ботинки демисезонные kari	1.jpg
J542F5	Тапочки	шт.	500.00	2	6	2	13	0	Тапочки мужские Арт.70701-55-67син р.41	\N
H782T5	Туфли	шт.	4499.00	2	6	2	4	5	Туфли kari мужские классика MYZ21AW-450A, размер 43, цвет: черный	3.jpg
C436G5	Ботинки	шт.	10200.00	1	5	2	15	9	Ботинки женские, ARGO, размер 40	\N
T324F5	Сапоги	шт.	4699.00	1	4	2	2	5	Сапоги замша Цвет: синий	\N
N457T5	Полуботинки	шт.	4600.00	1	4	2	3	13	Полуботинки Ботинки черные зимние, мех	\N
P764G4	Туфли	шт.	6800.00	1	4	2	15	15	Туфли женские, ARGO, размер 38	\N
B320R5	Туфли	шт.	4300.00	1	3	2	2	6	Туфли Rieker женские демисезонные, размер 41, цвет коричневый	9.jpg
K358H6	Тапочки	шт.	599.00	2	3	2	20	2	Тапочки мужские син р.41	\N
F572H7	Туфли	шт.	2700.00	1	2	2	2	14	Туфли Marco Tozzi женские летние, размер 39, цвет черный	7.jpg
G783F5	Ботинки	шт.	5900.00	2	1	2	2	8	Мужские ботинки Рос-Обувь кожаные с натуральным мехом	4.jpg
\.


--
-- Data for Name: roles; Type: TABLE DATA; Schema: public; Owner: app
--

COPY public.roles (id, name) FROM stdin;
1	Авторизированный клиент
2	Менеджер
3	Администратор
\.


--
-- Data for Name: suppliers; Type: TABLE DATA; Schema: public; Owner: app
--

COPY public.suppliers (id, name) FROM stdin;
1	Обувь для вас
2	Kari
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: app
--

COPY public.users (id, login, password_hash, full_name, role_id) FROM stdin;
1	94d5ous@gmail.com	uzWC67	Никифорова Весения Николаевна	3
2	uth4iz@mail.com	2L6KZG	Сазонов Руслан Германович	3
3	yzls62@outlook.com	JlFRCZ	Одинцов Серафим Артёмович	3
4	1diph5e@tutanota.com	8ntwUp	Степанов Михаил Артёмович	2
5	tjde7c@yahoo.com	YOyhfR	Ворсин Петр Евгеньевич	2
6	wpmrc3do@tutanota.com	RSbvHv	Старикова Елена Павловна	2
7	5d4zbu@tutanota.com	rwVDh9	Михайлюк Анна Вячеславовна	1
8	ptec8ym@yahoo.com	LdNyos	Ситдикова Елена Анатольевна	1
9	1qz4kw@mail.com	gynQMT	Ворсин Петр Евгеньевич	1
10	4np6se@mail.com	AtnDjr	Старикова Елена Павловна	1
\.


--
-- Name: categories_id_seq; Type: SEQUENCE SET; Schema: public; Owner: app
--

SELECT pg_catalog.setval('public.categories_id_seq', 1, false);


--
-- Name: manufacturers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: app
--

SELECT pg_catalog.setval('public.manufacturers_id_seq', 1, false);


--
-- Name: orders_id_seq; Type: SEQUENCE SET; Schema: public; Owner: app
--

SELECT pg_catalog.setval('public.orders_id_seq', 1, false);


--
-- Name: pickup_points_id_seq; Type: SEQUENCE SET; Schema: public; Owner: app
--

SELECT pg_catalog.setval('public.pickup_points_id_seq', 1, false);


--
-- Name: roles_id_seq; Type: SEQUENCE SET; Schema: public; Owner: app
--

SELECT pg_catalog.setval('public.roles_id_seq', 1, false);


--
-- Name: suppliers_id_seq; Type: SEQUENCE SET; Schema: public; Owner: app
--

SELECT pg_catalog.setval('public.suppliers_id_seq', 1, false);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: app
--

SELECT pg_catalog.setval('public.users_id_seq', 1, false);


--
-- Name: categories categories_pkey; Type: CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.categories
    ADD CONSTRAINT categories_pkey PRIMARY KEY (id);


--
-- Name: manufacturers manufacturers_pkey; Type: CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.manufacturers
    ADD CONSTRAINT manufacturers_pkey PRIMARY KEY (id);


--
-- Name: order_items order_items_pkey; Type: CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_pkey PRIMARY KEY (order_id, product_article);


--
-- Name: orders orders_pkey; Type: CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pkey PRIMARY KEY (id);


--
-- Name: pickup_points pickup_points_pkey; Type: CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.pickup_points
    ADD CONSTRAINT pickup_points_pkey PRIMARY KEY (id);


--
-- Name: products products_pkey; Type: CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_pkey PRIMARY KEY (article);


--
-- Name: roles roles_name_key; Type: CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_name_key UNIQUE (name);


--
-- Name: roles roles_pkey; Type: CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.roles
    ADD CONSTRAINT roles_pkey PRIMARY KEY (id);


--
-- Name: suppliers suppliers_pkey; Type: CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.suppliers
    ADD CONSTRAINT suppliers_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: order_items order_items_order_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_order_id_fkey FOREIGN KEY (order_id) REFERENCES public.orders(id);


--
-- Name: order_items order_items_product_article_fkey; Type: FK CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.order_items
    ADD CONSTRAINT order_items_product_article_fkey FOREIGN KEY (product_article) REFERENCES public.products(article);


--
-- Name: orders orders_client_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_client_id_fkey FOREIGN KEY (client_id) REFERENCES public.users(id);


--
-- Name: orders orders_pickup_point_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.orders
    ADD CONSTRAINT orders_pickup_point_id_fkey FOREIGN KEY (pickup_point_id) REFERENCES public.pickup_points(id);


--
-- Name: products products_category_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.categories(id);


--
-- Name: products products_manufacturer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_manufacturer_id_fkey FOREIGN KEY (manufacturer_id) REFERENCES public.manufacturers(id);


--
-- Name: products products_supplier_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.products
    ADD CONSTRAINT products_supplier_id_fkey FOREIGN KEY (supplier_id) REFERENCES public.suppliers(id);


--
-- Name: users users_role_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: app
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_role_id_fkey FOREIGN KEY (role_id) REFERENCES public.roles(id);


--
-- PostgreSQL database dump complete
--

\unrestrict d3Li9sx46whrHLyb6oQDHLltRw0JGhUeq8xtxftF6ef7kgn9fKQhXgcI8YiI9Cp

