--
-- PostgreSQL database dump
--

-- Dumped from database version 17.4
-- Dumped by pg_dump version 17.4

-- Started on 2025-06-12 07:12:37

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
-- TOC entry 217 (class 1259 OID 16534)
-- Name: customer; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.customer (
    cus_id integer NOT NULL,
    cus_name character varying(255) NOT NULL,
    contact_no character varying(15) NOT NULL,
    email character varying(255),
    preferred_delivery_time time without time zone
);


ALTER TABLE public.customer OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 16578)
-- Name: delivery; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.delivery (
    delivery_id integer NOT NULL,
    package_id integer,
    staff_id integer,
    delivery_date date NOT NULL,
    delivery_status character varying(50) NOT NULL
);


ALTER TABLE public.delivery OWNER TO postgres;

--
-- TOC entry 219 (class 1259 OID 16548)
-- Name: delivery_staff; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.delivery_staff (
    staff_id integer NOT NULL,
    staff_name character varying(255) NOT NULL,
    contact_no character varying(15) NOT NULL
);


ALTER TABLE public.delivery_staff OWNER TO postgres;

--
-- TOC entry 223 (class 1259 OID 16593)
-- Name: notification; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.notification (
    notification_id integer NOT NULL,
    package_id integer,
    message text NOT NULL,
    notification_date date NOT NULL
);


ALTER TABLE public.notification OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16558)
-- Name: package; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.package (
    package_id integer NOT NULL,
    cus_id integer,
    post_office_id integer,
    weight numeric(10,2) NOT NULL,
    package_type character varying(50) NOT NULL,
    delivery_status character varying(50) NOT NULL,
    payment_id integer
);


ALTER TABLE public.package OWNER TO postgres;

--
-- TOC entry 220 (class 1259 OID 16553)
-- Name: payment; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.payment (
    payment_id integer NOT NULL,
    payment_amount numeric(10,2) NOT NULL,
    payment_method character varying(50) NOT NULL,
    payment_date date NOT NULL
);


ALTER TABLE public.payment OWNER TO postgres;

--
-- TOC entry 218 (class 1259 OID 16541)
-- Name: post_office; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.post_office (
    post_office_id integer NOT NULL,
    post_office_name character varying(255) NOT NULL,
    location character varying(255) NOT NULL,
    contact_no character varying(15) NOT NULL,
    postal_code character varying(10) NOT NULL
);


ALTER TABLE public.post_office OWNER TO postgres;

--
-- TOC entry 4930 (class 0 OID 16534)
-- Dependencies: 217
-- Data for Name: customer; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.customer (cus_id, cus_name, contact_no, email, preferred_delivery_time) FROM stdin;
1	Abebe Teshome	0912345678	abebe@mail.com	10:00:00
2	Mulu Tesfaye	0918765432	mulu@mail.com	14:00:00
3	Kebede Woldemariam	0923456789	kebede@mail.com	09:30:00
4	Selamawit Ayele	0934567890	selamawit@mail.com	12:30:00
5	Tewodros Birhanu	0945678901	tewodros@mail.com	15:00:00
6	Hirut Abate	0956789012	hirut@mail.com	08:00:00
7	Abebech Temesgen	0912343478	abebech@mail.com	10:15:00
8	Nahom Tesfaye	0987655432	nahom@mail.com	19:00:00
9	Yonas Terefe	0923457635	yonas@mail.com	09:45:00
10	Mekdelawit Ayele	0934587990	mekdelawit@mail.com	11:30:00
11	Temesgen Bamlak	094567401	temesgen@mail.com	15:30:00
12	Hermela Ayele	0978919012	hermela@mail.com	10:00:00
\.


--
-- TOC entry 4935 (class 0 OID 16578)
-- Dependencies: 222
-- Data for Name: delivery; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.delivery (delivery_id, package_id, staff_id, delivery_date, delivery_status) FROM stdin;
1	1	11	2025-01-16	In Progress
2	2	2	2025-01-17	Completed
3	3	13	2025-01-18	In Progress
4	4	4	2025-01-19	Scheduled
5	5	12	2025-01-20	Completed
6	6	9	2025-01-21	Scheduled
7	12	4	2025-01-22	Scheduled
8	13	8	2025-01-23	Completed
9	10	7	2025-01-21	Scheduled
10	9	3	2025-01-14	Scheduled
11	7	9	2025-01-25	Completed
12	8	10	2025-01-27	Scheduled
\.


--
-- TOC entry 4932 (class 0 OID 16548)
-- Dependencies: 219
-- Data for Name: delivery_staff; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.delivery_staff (staff_id, staff_name, contact_no) FROM stdin;
1	Getachew Amanuel	0912233445
2	Tizita Tsegaye	0923344556
3	Fekadu Tesfaye	0934455667
4	Winta Yilma	0945566778
5	Hanna Tesfaye	0956677889
6	Hanan Getachew	0912564445
7	Hana Michael	0923390646
8	Obsa Alemayyew	0934875367
9	Bona Yimer	0945905078
10	Sosina Weyni	0956679023
11	Dawit Rasma	0912233098
12	Zewditu Afesse	0923340943
13	Isa Abel	0934451925
14	Lomi Terefe	0945562894
15	Abebe Mola	0956671927
16	Weynishet Aberra	0967788990
\.


--
-- TOC entry 4936 (class 0 OID 16593)
-- Dependencies: 223
-- Data for Name: notification; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.notification (notification_id, package_id, message, notification_date) FROM stdin;
1	1	Package is out for delivery	2025-01-16
2	2	Package delivered successfully	2025-01-17
3	3	Package is being processed	2025-01-18
4	4	Delivery scheduled for 2025-01-19	2025-01-19
5	5	Package delivered successfully	2025-01-20
6	1	Package is out for delivery	2025-01-16
7	2	Package delivered successfully	2025-01-17
8	3	Package is being processed	2025-01-18
9	4	Delivery scheduled for 2025-01-19	2025-01-19
10	5	Package delivered successfully	2025-01-20
11	1	Package is out for delivery	2025-01-16
12	2	Package delivered successfully	2025-01-17
13	3	Package is being processed	2025-01-18
14	4	Delivery scheduled for 2025-01-19	2025-01-19
15	5	Package delivered successfully	2025-01-20
16	6	Delivery scheduled for 2025-01-21	2025-01-21
\.


--
-- TOC entry 4934 (class 0 OID 16558)
-- Dependencies: 221
-- Data for Name: package; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.package (package_id, cus_id, post_office_id, weight, package_type, delivery_status, payment_id) FROM stdin;
1	1	1	2.50	Parcel	In Transit	1
2	2	2	3.00	Box	Delivered	2
3	3	3	0.50	Envelope	In Transit	3
4	4	4	3.20	Large Parcel	Pending	12
5	5	5	1.00	Parcel	Delivered	7
6	1	1	0.50	Parcel	In Transit	10
7	5	2	3.00	Box	Delivered	6
8	10	3	0.50	Envelope	In Transit	9
9	3	4	4.20	Large Parcel	Pending	10
10	7	5	2.00	Parcel	Delivered	3
11	11	1	2.50	Parcel	In Transit	8
12	9	2	6.00	Box	Delivered	12
13	6	3	1.50	Envelope	In Transit	13
14	10	4	3.20	Large Parcel	Pending	11
15	8	5	2.00	Parcel	Delivered	7
16	2	6	4.50	Box	Pending	6
\.


--
-- TOC entry 4933 (class 0 OID 16553)
-- Dependencies: 220
-- Data for Name: payment; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.payment (payment_id, payment_amount, payment_method, payment_date) FROM stdin;
1	150.00	Cash	2025-01-15
2	200.00	Credit Card	2025-01-16
3	50.00	Debit Card	2025-01-17
4	120.00	Mobile Money	2025-01-18
5	300.00	Cash	2025-01-19
6	150.00	Cash	2025-01-20
7	200.00	Credit Card	2025-01-21
8	50.00	Debit Card	2025-01-22
9	120.00	Mobile Money	2025-01-23
10	300.00	Cash	2025-01-24
11	150.00	Cash	2025-01-25
12	200.00	Credit Card	2025-01-26
13	50.00	Debit Card	2025-01-27
14	120.00	Mobile Money	2025-01-28
15	300.00	Cash	2025-01-29
16	250.00	Credit Card	2025-01-30
\.


--
-- TOC entry 4931 (class 0 OID 16541)
-- Dependencies: 218
-- Data for Name: post_office; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.post_office (post_office_id, post_office_name, location, contact_no, postal_code) FROM stdin;
1	Addis Ababa Post Office	Addis Ababa	0111234567	1000
2	Mekelle Post Office	Mekelle	0111234567	2000
3	Dire Dawa Post Office	Dire Dawa	0111234567	3000
4	Hawassa Post Office	Hawassa	0111234567	4000
5	Bahir Dar Post Office	Bahir Dar	0111234567	5000
6	Jimma Post Office	Jimma	0111232347	6000
7	Adama Post Office	Adama	0111234563	7000
8	Harar Post Office	Harar	011154984567	8000
9	Semera Post Office	Semera	0111983420	9000
10	Jigjiga Post Office	Jigjiga	0111201019	1010
11	Gondar Post Office	Gondar	0111654321	1020
\.


--
-- TOC entry 4766 (class 2606 OID 16540)
-- Name: customer customer_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.customer
    ADD CONSTRAINT customer_pkey PRIMARY KEY (cus_id);


--
-- TOC entry 4776 (class 2606 OID 16582)
-- Name: delivery delivery_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.delivery
    ADD CONSTRAINT delivery_pkey PRIMARY KEY (delivery_id);


--
-- TOC entry 4770 (class 2606 OID 16552)
-- Name: delivery_staff delivery_staff_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.delivery_staff
    ADD CONSTRAINT delivery_staff_pkey PRIMARY KEY (staff_id);


--
-- TOC entry 4778 (class 2606 OID 16599)
-- Name: notification notification_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notification
    ADD CONSTRAINT notification_pkey PRIMARY KEY (notification_id);


--
-- TOC entry 4774 (class 2606 OID 16562)
-- Name: package package_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.package
    ADD CONSTRAINT package_pkey PRIMARY KEY (package_id);


--
-- TOC entry 4772 (class 2606 OID 16557)
-- Name: payment payment_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.payment
    ADD CONSTRAINT payment_pkey PRIMARY KEY (payment_id);


--
-- TOC entry 4768 (class 2606 OID 16547)
-- Name: post_office post_office_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.post_office
    ADD CONSTRAINT post_office_pkey PRIMARY KEY (post_office_id);


--
-- TOC entry 4782 (class 2606 OID 16583)
-- Name: delivery delivery_package_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.delivery
    ADD CONSTRAINT delivery_package_id_fkey FOREIGN KEY (package_id) REFERENCES public.package(package_id);


--
-- TOC entry 4783 (class 2606 OID 16588)
-- Name: delivery delivery_staff_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.delivery
    ADD CONSTRAINT delivery_staff_id_fkey FOREIGN KEY (staff_id) REFERENCES public.delivery_staff(staff_id);


--
-- TOC entry 4784 (class 2606 OID 16600)
-- Name: notification notification_package_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.notification
    ADD CONSTRAINT notification_package_id_fkey FOREIGN KEY (package_id) REFERENCES public.package(package_id);


--
-- TOC entry 4779 (class 2606 OID 16563)
-- Name: package package_cus_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.package
    ADD CONSTRAINT package_cus_id_fkey FOREIGN KEY (cus_id) REFERENCES public.customer(cus_id);


--
-- TOC entry 4780 (class 2606 OID 16573)
-- Name: package package_payment_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.package
    ADD CONSTRAINT package_payment_id_fkey FOREIGN KEY (payment_id) REFERENCES public.payment(payment_id);


--
-- TOC entry 4781 (class 2606 OID 16568)
-- Name: package package_post_office_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.package
    ADD CONSTRAINT package_post_office_id_fkey FOREIGN KEY (post_office_id) REFERENCES public.post_office(post_office_id);


-- Completed on 2025-06-12 07:12:37

--
-- PostgreSQL database dump complete
--

