--
-- PostgreSQL database dump
--

\restrict zlzSyvKVm8rw38asVfvuPcBGJoHcjLR8YAJVjeOj5kRIUmrvjFLg6rndDSNrcde

-- Dumped from database version 18.0
-- Dumped by pg_dump version 18.0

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
-- Name: bookings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.bookings (
    id integer NOT NULL,
    user_id integer,
    booking_time timestamp without time zone NOT NULL,
    name character varying(100),
    email character varying(100),
    guests integer,
    phone character varying(20)
);


ALTER TABLE public.bookings OWNER TO postgres;

--
-- Name: bookings_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.bookings_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.bookings_id_seq OWNER TO postgres;

--
-- Name: bookings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.bookings_id_seq OWNED BY public.bookings.id;


--
-- Name: menu; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.menu (
    id integer NOT NULL,
    title character varying(100) NOT NULL,
    price numeric(10,2) NOT NULL,
    description text,
    category character varying(100) DEFAULT 'Гарячі страви'::character varying NOT NULL,
    image_path character varying(200),
    weight character varying(50),
    subcategory character varying(50),
    subsubcategory character varying(50)
);


ALTER TABLE public.menu OWNER TO postgres;

--
-- Name: menu_id_seq; Type: SEQUENCE; Schema: public; Owner: postgres
--

CREATE SEQUENCE public.menu_id_seq
    AS integer
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.menu_id_seq OWNER TO postgres;

--
-- Name: menu_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.menu_id_seq OWNED BY public.menu.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.users (
    id integer NOT NULL,
    name character varying(100) NOT NULL,
    email character varying(100) NOT NULL,
    login character varying(50) NOT NULL,
    password text NOT NULL,
    role character varying(20) DEFAULT 'user'::character varying NOT NULL
);


ALTER TABLE public.users OWNER TO postgres;

--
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
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: postgres
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: bookings id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bookings ALTER COLUMN id SET DEFAULT nextval('public.bookings_id_seq'::regclass);


--
-- Name: menu id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menu ALTER COLUMN id SET DEFAULT nextval('public.menu_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Data for Name: bookings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.bookings (id, user_id, booking_time, name, email, guests, phone) FROM stdin;
31	\N	2026-01-31 16:17:00	Anastasia Ivanova	iv@staysi23.gmail.com	5	0988871257
32	\N	111111-11-11 11:11:00	Anastasia Ivanova	iv@staysi23.gmail.com	3	0988871257
33	\N	2026-11-11 11:11:00	Anastasia Ivanova	iv@staysi23.gmail.com	2	0988871257
34	\N	1111-11-11 07:07:00	Оля	iv@staysi23.gmail.com	900	керкееккр
35	\N	1111-11-11 00:00:00	Anastasia Ivanova	iv@staysi23.gmail.com	90	\N
36	\N	1111-11-11 11:11:00	Anastasia Ivanova	iv@staysi23.gmail.com	8	\N
37	\N	111111-11-11 11:11:00	Anastasia Ivanova	iv@staysi23.gmail.com	7	\N
38	\N	1111-11-11 00:00:00	а	iv@staysi23.gmail.com	90	\N
39	\N	2026-11-11 09:11:00	Anastasia Ivanova	iv@staysi23.gmail.com	3	0988871257
40	\N	2026-11-11 09:11:00	Anastasia Ivanova	iv@staysi23.gmail.com	2	0988871257
41	\N	2026-11-11 09:11:00	Anastasia Ivanova	iv@staysi23.gmail.com	3	0988871257
\.


--
-- Data for Name: menu; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.menu (id, title, price, description, category, image_path, weight, subcategory, subsubcategory) FROM stdin;
224	KLEPKA brewery Milk Stout	90.00		drinks	Images/klepka.webp	300	alcohol	beer
225	KLEPKA brewery IPA	90.00		drinks	Images/IPA.webp	300	alcohol	beer
226	Warsteiner б\\а	145.00		drinks	Images/beer.webp	330	alcohol	beer
227	IMERETTI NEGRONI	290.00	Dry vermouth, thyme infusion, bitter, tarragon syrup	drinks	Images/Imeritti.webp	50	alcohol	cocktails
228	GRANDPA OLD FASHIONED	250.00	Calvados Maitre Pierre, frangelico liqueur, bitter	drinks	Images/GRANDPA.webp	50	alcohol	cocktails
229	CHERRY BOULEVARDIER	290.00	Bulleit Bourbon, cherry liqueur, sweet vermouth, bitter	drinks	Images/CHERRY.webp	50	alcohol	cocktails
230	CURRANT NEGRONI	290.00	Currant gin, sweet vermouth, bitter	drinks	Images/CURRANT.webp	50	alcohol	cocktails
231	NEGRONI	290.00	Gin Tanqueray London Dry, sweet vermouth, bitter	drinks	Images/NEGRONI.webp	50	alcohol	cocktails
232	DRY MARTINI	290.00	Gin Tanqueray London Dry, dry vermouth, bitter	drinks	Images/MARTINI.webp	50	alcohol	cocktails
233	IMERETTI NEGRONI	290.00	Dry vermouth, thyme infusion, bitter, tarragon syrup	drinks	Images/Imeritti.webp	50	alcohol	cocktails
234	GRANDPA OLD FASHIONED	250.00	Calvados Maitre Pierre, frangelico liqueur, bitter	drinks	Images/GRANDPA.webp	50	alcohol	cocktails
235	CHERRY BOULEVARDIER	290.00	Bulleit Bourbon, cherry liqueur, sweet vermouth, bitter	drinks	Images/CHERRY.webp	50	alcohol	cocktails
236	CURRANT NEGRONI	290.00	Currant gin, sweet vermouth, bitter	drinks	Images/CURRANT.webp	50	alcohol	cocktails
237	NEGRONI	290.00	Gin Tanqueray London Dry, sweet vermouth, bitter	drinks	Images/NEGRONI.webp	50	alcohol	cocktails
238	DRY MARTINI	290.00	Gin Tanqueray London Dry, dry vermouth, bitter	drinks	Images/MARTINI.webp	50	alcohol	cocktails
240	SUNNY KAKHETI	290.00	Ron Santiago de Cuba Carta Blanca, mirabelle syrup, peach liqueur, lime juice, foam	drinks	Images/SUNNY.webp	50	alcohol	sour
242	BASIL SMASH	260.00	Gin Tanqueray London Dry, lemon fresh, sugar syrup, basil	drinks	Images/BASILSMASH.webp	50	alcohol	sour
243	CARAMEL BERRY	290.00	Currant gin, cherry liqueur, lemon fresh, salted caramel syrup, foam	drinks	Images/CARAMELBERRY.webp	50	alcohol	sour
244	MARGARITA	300.00	Tequila blanco, cointreau, lime, sugar	drinks	Images/MARGARITA.webp	50	alcohol	sour
245	WILLIAM SOUR	290.00	Gin, pear syrup, dry vermouth, lemon fresh, sygar syrup	drinks	Images/WILLIAMSOUR.webp	50	alcohol	sour
246	DAQUIRI	260.00	Ron Santiago de Cuba Carta Blanca, lime, sugar	drinks	Images/DAQUIRI.webp	50	alcohol	sour
247	PETRUCHIO	260.00	Gin Tanqueray London Dry, aperol, lemon, sugar, foam	drinks	Images/PETRUCHIO.webp	50	alcohol	sour
248	WHISKY SOUR	280.00	Bulleit Bourbon, lemon, sugar, foam	drinks	Images/WHISKYSOUR.webp	50	alcohol	sour
249	CLOVER CLUB	280.00	Gin Tanqueray London Dry, dry vermouth, raspberry, lemon, foam	drinks	Images/CLOVERCLUB.webp	50	alcohol	sour
251	SPRITZ	300.00	Santero spritz, saffron liqueur, sparkling wine, soda water	drinks	Images/SPRITZ.webp	50	alcohol	fizzy
252	GREEN FIZZ	260.00	Quince gin, lemon fresh, estragon syrup, mint, baisil, soda water	drinks	Images/GREENFIZZ.webp	50	alcohol	fizzy
253	GIN&TONIC	290.00	Gin Tanqueray London Dry, tonic, citrus	drinks	Images/GIN&TONIC.webp	50	alcohol	fizzy
254	ESPRESSO MARTINI	250.00	Distil.№9, espresso, coffee liqueur, sugar	drinks	Images/ESPRESSOMARTINI.webp	50	alcohol	descock
255	Глінтвейн	290.00	З цедрою апельсина, корицею, бодяном та духм‘яним перцем	drinks	Images/glintwein.jfif	200	alcohol	mulled
256	Глінтвейн білий	290.00	З цедрою лимона, корицею, бодяном та червоним перцем	drinks	Images/glintweinbilui.jfif	50	alcohol	mulled
49	Кава	55.00	Свіжообсмажена кава (еспресо, американо)	drinks	Images/coffee.jpg	250     	\N	\N
55	Хачапурі по-мегрельськи	345.00	З сиром сулугуні	khachapuri	Images/megrelski.webp	400  	\N	\N
119	Смажені хінкалі з телятиною	285.00		hinkali	Images/smageniZTelyatinyou.webp	250  	\N	\N
13	Чурчхела	70.00	Традиційний грузинський десерт з горіхів і виноградного соку і вишні.	desserts	Images/churchkhela.png	120  	\N	\N
14	Медовик	95.00	Ніжний торт із шарів тіста і медового крему.	desserts	Images/honeycake.jfif	150  	\N	\N
120	Смажені хінкалі з бараниною	285.00		hinkali	Images/smageniZBaraninoyou.webp	250  	\N	\N
250	SAPERAVI SPRITZ	290.00	Red wine, tonic, blackberry liqueur	drinks	Images/SAPERAVISPRITZ.jpg	50	alcohol	fizzy
239	PORNSTAR MARTINI	300.00	Distil.№9 vanilla, passion fruit liqueur and puree, sparkling wine, lemon juice	drinks	Images/PORNSTAR.jpg	50	alcohol	sour
241	FLUFFY GARIBALDI	280.00	Pomegranate juice, bitter, cherry liqueur, sugar syrup, foam	drinks	Images/GARIBALDI.jpg	50	alcohol	sour
15	Горішки	85.00	Печиво з горіховою начинкою.	desserts	Images/walnutcookies.jfif	120  	\N	\N
57	Хачапурі марго	355.00	З сиром сулугуні та соусом сацебелі	khachapuri	Images/margo.webp	400  	\N	\N
54	Хачапурі по-аджарськи	345.00	Той самий човник з тягучим сиром сулугуні, бринзою та перепелиними жовтками	khachapuri	Images/adjarski.webp	340  	\N	\N
121	Смажені хінкалі з мікс	285.00		hinkali	Images/smageniMiks.webp	250  	\N	\N
131	Яблучний Тарт Татен	245.00	З карамеллю та корицею. подаємо з сливовим пюре та пломбіром	desserts	Images/yablTart.webp	180  	\N	\N
132	Наполеон	265.00	Дуже хрусткий, з ніжним заварним кремом	desserts	Images/Napeleon.webp	225  	\N	\N
133	Пломбір	95.00	Зі сливовим пюре та фісташкою	desserts	Images/plombir.webp	70  	\N	\N
134	Морозиво Сапераві	80.00	З додаванням червоного вина та пряних спецій	desserts	Images/morozuvo.webp	50  	\N	\N
16	Шоколадний торт	110.00	Насичений шоколадний десерт для справжніх гурманів.	desserts	Images/chocolate.jfif	160  	\N	\N
19	Тірамісу	130.00	Класичний італійський десерт з маскарпоне.	desserts	Images/tiramisu.jfif	140  	\N	\N
20	Чізкейк	140.00	Ніжний сирний десерт з ягідною ноткою.	desserts	Images/cheesecake.jfif	170  	\N	\N
40	Чахохбілі	165.00	Тушкована курка з томатами і спеціями.	food	Images/chahohbili.png	300  	\N	\N
60	Хачапурі з лісовими грибами	485.00	З сиром сулугуні, гливами та білими грибами у вершковому соусі з додаванням цибулі порей, зелені та трюфельної олії	khachapuri	Images/gribu.webp	530  	\N	\N
71	Міні хінкалі з рікотою та сулугуні	365.00	У вершковому соусі з мацоні та тархуном	hinkali	Images/rikotaSuluguni.webp	200  	\N	\N
72	Міні хінкалі з телятиною Пасанаурі	355.00	В соусі з горгондзоли, пармезану та фреш-перцю	hinkali	Images/pasanauri.webp	150  	\N	\N
74	Хінкалі з вишнею	275.00	З цілими вишнями, подаємо з мацоні та вишневим кюлі	hinkali	Images/vishia.webp	270  	\N	\N
75	Бульйон з міні хінкалі	165.00	Курячий бульйон з міні хінкалі з телятини	ditu	Images/bulion.webp	200  	\N	\N
76	Міні хачапурі по-аджарськи	185.00		ditu	Images/miniAdjarski.webp	140  	\N	\N
77	Міні хачапурі по-мегрельськи	195.00		ditu	Images/miniMegrelski.webp	175  	\N	\N
78	Курячі котлети з картопляним пюре	255.00		ditu	Images/kotletu.webp	250  	\N	\N
79	Шашлик з індички з картопляним пюре	255.00		ditu	Images/sashlik.webp	190  	\N	\N
61	Хачапурі 4 сири	405.00	Дуже багато сулугуні, горгондзоли та бринзи	khachapuri	Images/sir.webp	400  	\N	\N
82	Харчо	305.00	З телячою голяшкою та рисом	food	Images/harcho.webp	350  	pershe	\N
102	Люля-кебаб з телятини	355.00	Подаємо на виноградному листі, з маринованою цибулею та цукіні	food	Images/lulyaKebab.webp	150  	hosper	\N
103	Люля-кебаб з баранини	355.00	Подаємо на виноградному листі, з маринованою цибулею та цукіні	food	Images/lulyaZBaraninu.webp	150  	hosper	\N
104	Люля-кебаб з індички	355.00	Подаємо на виноградному листі, з маринованою цибулею та цукіні	food	Images/lulyaZInduchku.webp	150  	hosper	\N
92	Чашушулі	550.00	Телячі щічки, тушковані з болгарським перцем, аджикою, томатами та червоним вином	food	Images/chashyshyli.webp	400  	druge	\N
94	Філе судака	590.00	З брюсельскою капустою та соусом з цукіні. подаємо з ферментованою черемшею, бейбі шпинатом та крихтою з шоті та грузинських спецій	food	Images/fileSudaka.webp	280  	druge	\N
99	Картопляне пюре з пармезаном	90.00		food	Images/pureZParmezanom.webp	125  	garnir	\N
97	Запечена картопля з салом	205.00		food	Images/kartoplyaZSalom.webp	250  	garnir	\N
105	Шашлик з баранини	385.00	Подаємо на виноградному листі, з маринованою цибулею та цукіні	food	Images/sashlikZBaraninu.jpg	150  	hosper	\N
106	Шашлик з телятини	385.00	Готуємо з телячої полядвиці та баранячим курдюком. подаємо з маринованою цибулею та цукіні	food	Images/sashlikZTelyatinu.webp	150  	hosper	\N
62	Хачапурі з бараниною	445.00	З сиром сулугуні, бараниною, зеленню та грузинськими спеціями	khachapuri	Images/baranina.webp	400  	\N	\N
63	Хачапурі дьявóла	355.00	З сулугуні, бастурмою, томатами, гострим перцем цицак та соусом шрірача	khachapuri	Images/dia.webp	400  	\N	\N
64	Хачапурі по-мегрельськи з трюфельною пастою	445.00	Традиційний аджарський хачапурі з сиром сулугуні, трюфельною олією та пастою	khachapuri	Images/meg.webp	400  	\N	\N
65	Хінкалі з телятиною	64.00		hinkali	Images/teliatina.webp	70  	\N	\N
66	Хінкалі мікс	64.00	З телятиною та свининою	hinkali	Images/miks.webp	70  	\N	\N
67	Хінкалі з бараниною	64.00		hinkali	Images/baraninna.webp	70  	\N	\N
68	Хінкалі міні з грибами	64.00	З лісовими грибами у вершковому соусі з цибулею порей та зеленню	hinkali	Images/miniGribu.webp	50  	\N	\N
69	Хінкалі з сиром	66.00	З сулугуні, рікотою та пармезаном	hinkali	Images/Sirom.webp	80  	\N	\N
58	Хачапурі Аджикіані	375.00	Сир сулугуні, бринза, соус бешамель, куряче стегно з помідорами пелатті та цибулею, часником та зеленню	khachapuri	Images/adjukani.webp	450  	\N	\N
107	Шашлик з індички	385.00	Подаємо на виноградному листі, з маринованою цибулею та цукіні	food	Images/sashlikZInduchku.webp	150  	hosper	\N
108	Шашлик зі свинини	365.00	Подаємо на виноградному листі, з маринованою цибулею та цукіні	food	Images/sashlikZSvininu.webp	150  	hosper	\N
59	Хачапурі зі шпинатом	355.00	З сиром сулугуні, тушкованим шпинатом з цибулею порей та соусом Бешамель	khachapuri	Images/shpinat.webp	300  	\N	\N
109	Каре телятини	340.00	Подаємо на виноградному листі, з маринованою цибулею та цукіні	food	Images/kareZTelyatinu.webp	100  	hosper	\N
110	Каре ягня	340.00	Подаємо на виноградному листі, з маринованою цибулею та цукіні	food	Images/kareYagnya.webp	100  	hosper	\N
111	Ціле курча в аджиці	465.00	Курча, що маринуємо 2 дні та смажимо в хоспері з нашою аджикою. подаємо на виноградному листі	food	Images/kurchya.webp	450  	hosper	\N
117	Наршараб	55.00		food	Images/narsharb.webp	30  	sous	\N
118	Зелена олія	55.00		food	Images/zelenaOliya.webp	50  	sous	\N
95	Ніжка ягня конфі	670.00	З кашою Гомі, соусом деміглас та чімічурі	food	Images/nijkaIagnya.webp	450  	druge	\N
100	Каша Гомі	125.00	Кукурудзяна каша з пармезаном	food	Images/kasha.webp	150  	garnir	\N
101	Оджахурі з грибами	295.00	Картопля, обсмажена на вершковому маслі з білими грибами, гливами та цибулею порей	food	Images/odjahuri.webp	285  	garnir	\N
56	Хачапурі по-аджарськи з бастурмою	405.00	З вершково-сирною начинкою з зеленню, часником та перепелиними жовтками	khachapuri	Images/basturma.webp	350  	\N	\N
70	Хінкалі азійські	66.00	Готуємо з телятиною, імбирем та устричним соусом. подаємо з олією чилі та соусом з лемонграсу	hinkali	Images/azia.webp	70  	\N	\N
81	Грузинський борщ	435.00	Готуємо в хоспері на фруктовому вугіллі. подаємо з каре телятини, ароматною намазкою з сала, нашим соусом мацоні, зеленою цибулею, кінзою та свіжоспеченим шоті	food	Images/borsh.webp	530  	pershe	\N
83	Курячий бульйон з мускатним горіхом та міні хінкалі	315.00		food	Images/bulionZGorihom.webp	400  	pershe	\N
84	Грибна юшка	255.00	З опеньками, маслятами, польськими та білими грибами	food	Images/ushka.webp	400  	pershe	\N
85	Рибна юшка	305.00	З філе судака та лосося	food	Images/rubnaUshka.webp	400  	pershe	\N
86	Міні долма	385.00	З міксом свинини та телятини, подаємо з соусом мацоні	food	Images/miniDolma.webp	250  	druge	\N
87	Язички ягня	550.00	Смажені з овочами. подаємо з картопляним пюре	food	Images/iazuk.webp	255  	druge	\N
88	Грузинський бургер з бараниною	385.00	Готуємо його в шоті, з м'ясом із нашого хоспера, додаємо аджапсандал, аджику, домашній майонез, сулугуні, мариновану цибулю та кінзу	food	Images/burger.webp	400  	druge	\N
123	Раф	135.00		drinks	Images/raf.jfif	180   	hot	coffee
89	Грузинський бургер з телятиною	385.00	Готуємо його в шоті, з м'ясом із нашого хоспера, додаємо аджапсандал, аджику, домашній майонез, сулугуні, мариновану цибулю та кінзу	food	Images/burgerTeliatina.webp	400  	druge	\N
90	Чахохбілі	385.00	Куряче бедро, тушковане з болгарським перцем, томатами, синьою цибулею та спеціями	food	Images/chahohbilii.webp	380  	druge	\N
91	Чкмерулі	395.00	Куряче бедро, тушковане в вершковому соусі з часником та грузинськими спеціями	food	Images/chkmeryli.webp	300  	druge	\N
96	Овочі гриль	285.00		food	Images/ovochiGril.webp	240  	garnir	\N
98	Аджапсандал	345.00	Запечений мікс овочів в томатному соусі	food	Images/adjapsandal.webp	250  	garnir	\N
124	Капуорандж	155.00		drinks	Images/capu.jfif	180   	hot	coffee
129	Еспресо-тонік	140.00		drinks	Images/espresoTonik.webp	200   	hot	coffee
113	Сацебелі	55.00		food	Images/sacebeli.webp	40  	sous	\N
114	Ткемалі	55.00		food	Images/tkemali.webp	30  	sous	\N
115	Мацоні	55.00		food	Images/maconi.webp	50  	sous	\N
116	Чилі олія	55.00		food	Images/chuliOliya.webp	30  	sous	\N
122	Еспресо	75.00		drinks	Images/espresso.jfif	50   	hot	coffee
127	Флет Уайт	115.00	Є на такому молоці: звичайне, безлактозне, рослинне	drinks	Images/flet.jfif	180   	hot	coffee
128	Какао	115.00	Є на такому молоці: звичайне, безлактозне, рослинне	drinks	Images/cacao.jfif	350   	hot	coffee
130	Афогато	110.00		drinks	Images/afogato.webp	150   	hot	coffee
149	Akhmetis Mtsvane; Friends` wine (Georgia; dry)	1185.00	Аромат розкривається відтінками цитрусу, диких квітів та зеленого яблука	drinks	Images/Akhmetis.webp	750 	wine	white
150	Qvevris Rkatsiteli; Friends` wine (Georgia; dry)	1345.00	Вино ферментувалося та витримувалося в квеврі. "Qvevris Tibanuri" - помаранчеве вино. в ароматі безліч стиглих фруктів, курага та абрикос. смак має приємну свіжість і м`які таніни.	drinks	Images/Qvevris.webp	750 	wine	white
168	Chianti Riserva; Bonacchi (Italy, dry)	1095.00	В ароматі відчувається тон червоних фруктів, вишні та фіалки. тонкі, м`які таніни чудово гармонують із легким ванільним відтінком і додають ще більше інтересу	drinks	Images/Chianti.webp	750 	wine	red
169	Riparosso; Illuminati Dino (Italy, dry)	1150.00	Стійкий аромат червоних фруктів, глибокий, повний смак з округлими танінами	drinks	Images/Riparosso.webp	750 	wine	red
170	Primitivо; Cantele (Italy, dry)	1500.00	Рубіново-червоний колір з тонким гранатовим відтінком. в ароматі - композиція з вишні, черешні та сливи, квітів та прянощів.\nтаніни вина не агресивні, смак має хорошу кислотність. енергійне, але елегантне і вишукане вино.	drinks	Images/Primitivо.webp	750 	wine	red
171	Scruffy Shiraz; Nugan Estate (Australia, dry)	1425.00	Глибокий та пряний Шіраз насиченого рубінового кольору. із соковитим фруктовим ароматом темних ягід. \nз яскравим, округлим смаком  чорної смородини та стиглої вишні в обрамленні пряних тонів.	drinks	Images/Scruffy.webp	750 	wine	red
172	Valpolicella Superiore Ripasso Marogne (Italy. dty)	1850.00	З інтенсивним ароматом, у якому переважають відтінки черешні, родзинок та стиглих фруктів. cмак насичений, що розвивається у тривалий соковитий післясмак	drinks	Images/Valpolicella.webp	750 	wine	red
148	Kisi; Ocho (Gegorgia, dry)	1800.00	Виготовлене в квеврі за старовинним грузинським методом. протягом шести місяців витримувалося на шкірці, диких дріжджах, без будь-яких добавок.\nДуже тонкий аромат, з легким відтінком імеретинського шафрану та нотками сушеного яблука	drinks	Images/Kisi.webp	750 	wine	white
125	Лате	125.00	Є на такому молоці: звичайне, безлактозне, рослинне	drinks	Images/late.jfif	350   	hot	coffee
126	Капучино	120.00	Є на такому молоці: звичайне, безлактозне, рослинне	drinks	Images/coffee.jpg	180   	hot	coffee
209	Distil.№9	90.00		stronger	Images/Distil.jfif	50 	vodka	\N
153	Deviant Skin Contact Marlborough Sauvignon Blanc; Saint Clair (New Zealand, dry)	1850.00	Свіже та сильне вино, що показує інтенсивні аромати маракуї та чорної смородини, з основними тонами аґрусу	drinks	Images/Deviant.webp	750 	wine	white
154	K-Naia; Bodegas Naia (Spain, dry)	1260.00	свіжий, трав`янистий аромат з нотками жовтої груші, грейпфрута, ківі та маракуї	drinks	Images/K-Naia.webp	750 	wine	white
155	Pinot Grigio; Valentino Butussi (Italy, dry)	1875.00	Аромат спершу захоплює запахами білої акації, яка перетворюється на елегантні нотки персика, стиглої груші, цитрусових плодів та ананасу. у післясмаку приємна гіркуватість	drinks	Images/PinotGrigio.webp	750 	wine	white
156	Calvarino; Pieropan (Italy, dry)	2350.00	Яскраве вино, яке розкривається відтінками цитрусових фруктів, персика, устриць. відрізняється складністю та глибиною, що ставить його в окрему категорію серед італійських білих вин	drinks	Images/Calvarino.webp	750 	wine	white
157	Torres Natureo Rose; Torres Essential non alcohol (Spain, semi-sweet)	1980.00	Легкий смак, з відтінками червоних і чорних фруктів, з солодкуватим післясмаком та фруктовим ароматом	drinks	Images/Torres.webp	750 	wine	pink
217	Amaro Montenegro	155.00		stronger	Images/Amaro.jfif	50 	liqueur	\N
160	Saperavi; Friends` wine (Georgia, dry)	1185.00	вирізняється чорним кольором стиглої вишні.\nв ароматі - ожина, вишня, сухофрукти, дуб та ваніль. має легкі ванільні тони та тривалі зрілі таніни	drinks	Images/Saperavi; Friends.webp	750 	wine	red
162	Kindzmarauli; Winiveria (Georgia, semi-sweet)	1950.00	Відрізняється солодким фіалковим тоном, ароматом червоної ягоди та гранату. залишає приємний, м`який присмак	drinks	Images/Kindzmarauli.webp	750 	wine	red
163	Saperavi Асе; Stakhovsky Wines (Ukraine, dry)	1470.00	Вино із сорту Сапераві витримане в дубовій бочці протягом 6 місяців і володіє делікатним пряним характером з тонами шоколаду, перцю, червоної ягоди	drinks	Images/SaperaviАсе.webp	750 	wine	red
173	Taylor`s Fine Ruby (Portugal)	1575.00	Яскравий фруктовий аромат наповнений відтінками чорної смородини, вишні та стиглої сливи. смак переповнений фруктовим характером	drinks	Images/Taylors.webp	750 	wine	fixed
174	Pedro Ximenez San Emilio; Emilio Lustau (Spain)	2325.00	П`янкий аромат стиглих фруктів, засушеного інжиру та ноток підсмажених зерен кави.\nСмак хересу сповнений виразних ноток родзинок із чудовою консистенцією рідкого, теплого меду	drinks	Images/Pedro.webp	750 	wine	fixed
175	Sandeman Porto White (Portugal)	1425.00	Має чистий аромат тропічних фруктів з легкими тонами ванілі та свіжих садових фруктів. відрізняється освіжаючим і питким смаком, в якому помітні ніжні відтінки мигдалю, ванілі та дубової стружки	drinks	Images/Sandeman.webp	750 	wine	fixed
177	Чай маракуя-мед	155.00	На основі Ройбушу	drinks	Images/marakya.jfif	400 	hot	tea
178	Чорний/зелений/білий чай	90.00		drinks	Images/tea.jfif	350 	hot	tea
179	Ройбуш	90.00		drinks	Images/roibush.jfif	400 	hot	tea
180	Трав´яний чай	90.00		drinks	Images/travaTea.jfif	350 	hot	tea
181	Ягідний чай	90.00		drinks	Images/yagodi.jfif	350 	hot	tea
182	Айран	425.00	Звичайний та з зеленню і часником	drinks	Images/airan.jfif	1000 	cold	\N
183	Компот	425.00	З смородини, полуниці та вишні	drinks	Images/kompot.jfif	1000 	cold	\N
184	Апельсиновий фреш	180.00		drinks	Images/orange.jfif	300 	cold	\N
185	Лимонад Тархун	375.00		drinks	Images/tarhun.jfif	1000 	cold	\N
186	Лимонад малина та крем-сода	375.00		drinks	Images/limonad.jfif	1000 	cold	\N
187	Лимонад яблуко та крем-сода	375.00		drinks	Images/limonadYablyko.jfif	1000 	cold	\N
188	Лимонад грейпфрут та мед	375.00		drinks	Images/honeyLimonad.jfif	1000 	cold	\N
189	Chateau Mukhrani Chacha	315.00		stronger	Images/chacha.webp	50 	chachae	\N
190	Supreme Chacha traditional	205.00		stronger	Images/chacha.webp	50 	chachae	\N
191	Supreme Chacha honey	205.00		stronger	Images/chacha.webp	50 	chachae	\N
192	Supreme Chacha oak barrel;	205.00		stronger	Images/chacha.webp	50 	chachae	\N
136	BumbleBee Pet Nat; Hummel (Hungary, white dry)	1980.00	Стиглі кісточкові фрукти, мигдаль, кремовий та тонкий післясмак. складне та витончене, з приємним умамі	drinks	Images/BumbleBee.webp	750 	wine	natural
137	Perfect Day; Pittnauer (Austria, white dry)	2325.00	Згідно з авторитетним австрійським журналом «Falstaff», у 2014 році Герхарда Піттнауера було визнано виноробом року. Perfect Day - це по-справжньому унікальне вино, яке може зробити день ідеальним. аромат розкривається відтінками білих квітів та цитрусу. смак має прекрасний баланс, з приємною свіжістю на післясмаку.	drinks	Images/Perfect Day.webp	750 	wine	natural
161	Mukuzani; Friends` wine (Georgia, dry)	1290.00	Аромат розкривається відтінками вишні, чорної смородини, переспілих червоних лісових ягід. пряне, добре збалансоване, округле, з м`якими танінами.	drinks	Images/Mukuzani.webp	750 	wine	red
80	Грузинський лагман	355.00	Насичений бульйон з баранини з грузинськими спеціями, з печеним баклажаном, солодким перцем та цукіні. подаємо з локшиною та зеленню	food	Images/lagman.webp	500  	pershe	\N
93	Грузинський кебаб	365.00	Лаваш, який готуємо на нашому мацоні. всередині - перець цицак, що фарширований сиром шор, телятина, маринована цибуля, зелень, соус мацоні, сацебелі, огірок та помідор. подаємо з аджикою та картоплею з салом	food	Images/kebab.webp	465  	druge	\N
193	Tanqueray London Dry Gin	145.00		stronger	Images/LondonDry.jfif	50 	gin	\N
194	Bombay Sapphire London Dry Gin	175.00		stronger	Images/bombay.jfif	50 	gin	\N
195	Whitley Neill Quince	185.00		stronger	Images/Neill.jfif	50 	gin	\N
196	Gin Blackcurrant Spicer	205.00		stronger	Images/spicer.jfif	50 	gin	\N
197	Ron Santiago de Cuba Carta Blanca	140.00		stronger	Images/cartablanka.jfif	50 	rum	\N
198	Ron Santiago de Cuba Anejo 8 YO	195.00		stronger	Images/CubaRum.jfif	50 	rum	\N
199	Cognac Ferrand, Plantation Overproof	160.00		stronger	Images/rum.jfif	50 	rum	\N
200	Johnnie Walker Black label 12 YO	280.00		stronger	Images/whiskey.jfif	50 	whiskey	\N
201	Dewar`s Caribbean Smooth 8YO	165.00		stronger	Images/whiskey.jfif	50 	whiskey	\N
202	Glenmorangie The Original 12 YO	380.00		stronger	Images/whiskey.jfif	50 	whiskey	\N
203	Lagavulin 16 YO	720.00		stronger	Images/whiskey.jfif	50 	whiskey	\N
204	Bulleit Bourbon	185.00		stronger	Images/whiskey.jfif	50 	whiskey	\N
205	Bulleit Rye	255.00		stronger	Images/whiskey.jfif	50 	whiskey	\N
206	Sierra Antiguo Plata	180.00		stronger	Images/tequila.jfif	50 	tequila	\N
207	Sierra Antiguo Anejo	180.00		stronger	Images/tequila.jfif	50 	tequila	\N
208	Patron Silver	320.00		stronger	Images/tekila.jfif	50 	tequila	\N
210	Koskenkorva	100.00		stronger	Images/Koskenkorva.jfif	50 	vodka	\N
211	Grey Goose	175.00		stronger	Images/GreyGoose.jfif	50 	vodka	\N
212	Spicer Apricot Distill	145.00		stronger	Images/Apricot.jfif	50 	vodka	\N
213	Cognac Adjari 5 YO	75.00		stronger	Images/Accueil.jfif	50 	vodka	\N
214	Cognac Adjari 7 YO	95.00		stronger	Images/Cognac.jfif	50 	vodka	\N
215	Fernet branca	165.00		stronger	Images/Fernet.jfif	50 	liqueur	\N
216	Branca menta	165.00		stronger	Images/brancaMenta.jfif	50 	liqueur	\N
138	And the Winner Is; Celler Credo (Spain, white dry)	1200.00	"Celler Credo" - проєкт, створений у Пенедесі для роботи виключно з місцевими сортами. тут дотримуються принципів органіки та біодинаміки, з ферментацією на диких дріжджах. And the Winner Is – легке, свіже вино, виготовлене з 4 локальних сортів винограду. в ароматі відтінки зеленого яблука, цитрусу, мінералів з легкою оксидацією	drinks	Images/AndtheWinnerIs.webp	750 	wine	natural
139	Rose Konig; Pittnauer (Austria, rose dry)	1650.00	Аромат розкривається яскравими відтінками полуниці, вишні та грейпфрута. вино легке, з свіжістю у післясмаку	drinks	Images/RoseKonig.webp	750 	wine	natural
140	Moz; Costadila (Italy, white)	1650.00	В ароматі відтінки стиглих жовтих фруктів та білих квітів. смак м`який, свіжий і хрумкий, з елегантною мінеральністю і приємним гіркуватим післясмаком	drinks	Images/Moz.webp	750 	wine	natural
141	Pitti; Pittnauer (Austria, red dry)	1650.00	Розкривається відтінками лохини, сливи з легким дотиком чорного перцю. смак середньої щільності, з приємною свіжістю у післясмаку	drinks	Images/Pitti.webp	750 	wine	natural
142	Blaufrankisch; Judith Beck (Austria, red dry)	1350.00	Розкривається відтінками червоних фруктів, журавлини, вишні та прянощів. смак має легке тіло і досить високу кислотність. вино витримувалося вісім місяців у дубових бочках.	drinks	Images/Blaufrankisch.webp	750 	wine	natural
164	Colossal Reserva; Casa Santos Lima (Portugal, semi-dry)	1125.00	Насиченого рубінового кольору із чудовою концентрацією аромату, що розкривається тонами червоних стиглих ягід, квіткових тонів та спецій. у смаку відмінний баланс та нюанси слив та ожини	drinks	Images/Colossal.webp	750 	wine	red
165	Cabernet Sauvignon Reserva; Tarapaca (Chile, dry)	1125.00	Чітко окреслені відтінки чорної смородини, ванілі та фіалки. вино середньої насиченості, з соковитими танінами та чудовим фруктовим акцентом на післясмак	drinks	Images/Cabernet.webp	750 	wine	red
166	Cerro Anon Crianza; Bodegas Olarra (Spain, dry)	1230.00	Фруктовий аромат, що переходить у приємну пряність, яку дає витримка у бочці. у смаку вино повнотіле, округле, з тривалим присмаком	drinks	Images/CerroAnon.webp	750 	wine	red
143	Cava Jaume Serra Brut (Spain, brut)	1125.00	Свіжий аромат з відтінками хлібної кірки, випічки, цитрусу та зеленого яблука	drinks	Images/CavaJaume.webp	750 	wine	sparkling
144	Cava Pinot Noir Rose Brut; Jaume Serra (Spain, brut)	1265.00	Свіже та фруктове вино з ароматами малини та полуниці. у смаку повне, живе, з доброю кислотністю з нотками червоних ягід і вишень, з чистим, соковитим смаком.	drinks	Images/CavaPinot.webp	750 	wine	sparkling
112	Аджика	55.00		food	Images/adjuka.webp	35  	sous	\N
145	Pregadeu; Els Vinyerons (Spain, brut)	1555.00	Ігристе вино з ароматом білих фруктів та квітковими тонами. у смаку - свіжість та легкість.  \nпри виробництві використовують виключно ручну працю і дикі дріжджі, витримується на тонкому осаді протягом 18 місяців	drinks	Images/Pregadeu.webp	750 	wine	sparkling
146	Prior Valdobbiadene Prosecco Superiore; Tradizionali (Italy, dry)	1875.00	В ароматі відтінки зеленого яблука та цитрусових фруктів, доповнені свіжими квітковими тонами. фруктовий характер, що розвивається в смаку, відчувається відразу живим і сухим.	drinks	Images/Valdobbiadene.webp	750 	wine	sparkling
147	Prosecco Millesimato Rose; Canti (Italy, dry)	1375.00	Аромат з фруктово-ягідними акцентами та легкими квітковими нюансами	drinks	Images/Prosecco.webp	750 	wine	sparkling
167	Juan Gil Monastrell; Bodegas Juan Gil (Spain, dry)	1175.00	В ароматі - відтінки какао, чорних фруктів, екзотичних спецій та соковитої ожини. у смаку відчувається іспанська вдача і фруктова наполегливість, що межує з гармонійними, сильними танінами	drinks	Images/JuanGil.webp	750 	wine	red
151	Riesling Reserve; Hunawihr (France, dry)	1425.00	Цей Рислінг відрізняється складним і свіжим ароматом груші, вапна і білих квітів, які швидко розкриваються в келиху. смак дуже характерний, відкритий,  в обрамленні цитрусових тонів і свіжим присмаком	drinks	Images/Riesling.webp	750 	wine	white
152	Petit Bourgeois Sauvignon Blanc (France, dry)	1575.00	Має виразний букет цитрусів, яблук, аґрусу з делікатними тонами маракуї та квітів	drinks	Images/Petit.webp	750 	wine	white
158	Pinot Noir Rose; Villa Wolf (Germany, semi-dry)	1185.00	Свіже та легке, в ароматі червоні фрукти та лісові ягоди	drinks	Images/PinotNoir.webp	750 	wine	pink
159	Les Eglantiers Tavel; Brotte (France, dry)	1350.00	Свіжий та фруктовий аромат з нотками суниці.в смаку - вишня, полуниця, ноти персику та нектарину	drinks	Images/LesEglantiers.webp	750 	wine	pink
176	Чай вишня-карамель	155.00	На основі чорного чаю	drinks	Images/vishya.jfif	400 	hot	tea
218	Amaro Nonino Quintessentia	250.00		stronger	Images/AmaroNonino.jfif	50 	liqueur	\N
219	Cointreau	155.00		stronger	Images/Cointreau.jfif	50 	liqueur	\N
220	Santero Spritz	115.00		stronger	Images/Santero.jfif	50 	liqueur	\N
221	Liqueur Cherry Spicer	135.00		stronger	Images/CHERRYHEERING.jfif	50 	liqueur	\N
222	Marie Brizard Coffee	145.00		stronger	Images/marieBrizard.jfif	50 	liqueur	\N
223	De Kuyper Creme De Cacao White	125.00		stronger	Images/CremedeCacao.jfif	50 	liqueur	\N
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.users (id, name, email, login, password, role) FROM stdin;
27	admin	admin@example.com	admin	$2b$10$Z4n6t96eavN4lD/0BZg6CeY7a8U5kAmmPWJ2zJXZ9tQzEu4cy2Iri	admin
28	Клієнт	Клієнт	Клієнт	$2b$10$/vpIIm5vjY5eLLhFFthmhuAgD0mPcWHUJ/p3c8WRgqBn6GBHWrwhW	user
32	Юля	Юля	Юля	$2b$10$Cp3wYEKxGXe.vljlFvuU7ugcDVhcCaACnmIy764OBnezmzFoO6biy	user
33	Оля	Оля	Оля	$2b$10$nlyV6BSS.VN2qiVOfSrSzuBh2j/GhcdqZh/JgRJGEzG3jhUG.ZqsC	user
36	Ollya	olya@123gmail.com	Ollya	$2b$10$tkHYpG1rvuJq45YCd1T72.L344j2cDhfww4E.3fQGaWOpzICnXLAm	user
\.


--
-- Name: bookings_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.bookings_id_seq', 41, true);


--
-- Name: menu_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.menu_id_seq', 256, true);


--
-- Name: users_id_seq; Type: SEQUENCE SET; Schema: public; Owner: postgres
--

SELECT pg_catalog.setval('public.users_id_seq', 36, true);


--
-- Name: bookings bookings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bookings
    ADD CONSTRAINT bookings_pkey PRIMARY KEY (id);


--
-- Name: menu menu_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.menu
    ADD CONSTRAINT menu_pkey PRIMARY KEY (id);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_login_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_login_key UNIQUE (login);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: bookings bookings_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.bookings
    ADD CONSTRAINT bookings_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict zlzSyvKVm8rw38asVfvuPcBGJoHcjLR8YAJVjeOj5kRIUmrvjFLg6rndDSNrcde

