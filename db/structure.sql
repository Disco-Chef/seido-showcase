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

--
-- Name: pg_trgm; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pg_trgm WITH SCHEMA public;


--
-- Name: EXTENSION pg_trgm; Type: COMMENT; Schema: -; Owner: -
--

COMMENT ON EXTENSION pg_trgm IS 'text similarity measurement and index searching based on trigrams';


SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: active_storage_attachments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.active_storage_attachments (
    id bigint NOT NULL,
    name character varying NOT NULL,
    record_type character varying NOT NULL,
    record_id bigint NOT NULL,
    blob_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL
);


--
-- Name: active_storage_attachments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.active_storage_attachments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: active_storage_attachments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.active_storage_attachments_id_seq OWNED BY public.active_storage_attachments.id;


--
-- Name: active_storage_blobs; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.active_storage_blobs (
    id bigint NOT NULL,
    key character varying NOT NULL,
    filename character varying NOT NULL,
    content_type character varying,
    metadata text,
    service_name character varying NOT NULL,
    byte_size bigint NOT NULL,
    checksum character varying,
    created_at timestamp(6) without time zone NOT NULL
);


--
-- Name: active_storage_blobs_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.active_storage_blobs_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: active_storage_blobs_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.active_storage_blobs_id_seq OWNED BY public.active_storage_blobs.id;


--
-- Name: active_storage_variant_records; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.active_storage_variant_records (
    id bigint NOT NULL,
    blob_id bigint NOT NULL,
    variation_digest character varying NOT NULL
);


--
-- Name: active_storage_variant_records_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.active_storage_variant_records_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: active_storage_variant_records_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.active_storage_variant_records_id_seq OWNED BY public.active_storage_variant_records.id;


--
-- Name: addresses; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.addresses (
    id bigint NOT NULL,
    addressable_id bigint NOT NULL,
    addressable_type character varying NOT NULL,
    box_number character varying,
    city character varying NOT NULL,
    country_code character varying NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    post_code character varying NOT NULL,
    street_name character varying NOT NULL,
    street_number character varying NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: addresses_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.addresses_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: addresses_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.addresses_id_seq OWNED BY public.addresses.id;


--
-- Name: ar_internal_metadata; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.ar_internal_metadata (
    key character varying NOT NULL,
    value character varying,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);


--
-- Name: buildings; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.buildings (
    id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    name character varying NOT NULL,
    team_id bigint NOT NULL,
    units_count integer DEFAULT 0 NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    uuid character varying NOT NULL
);

ALTER TABLE ONLY public.buildings FORCE ROW LEVEL SECURITY;


--
-- Name: buildings_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.buildings_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: buildings_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.buildings_id_seq OWNED BY public.buildings.id;


--
-- Name: contact_assignments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.contact_assignments (
    id bigint NOT NULL,
    assignable_id bigint NOT NULL,
    assignable_type character varying NOT NULL,
    contact_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    uuid character varying NOT NULL
);

ALTER TABLE ONLY public.contact_assignments FORCE ROW LEVEL SECURITY;


--
-- Name: contact_assignments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.contact_assignments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: contact_assignments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.contact_assignments_id_seq OWNED BY public.contact_assignments.id;


--
-- Name: contacts; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.contacts (
    id bigint NOT NULL,
    category integer NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    email character varying,
    first_name character varying NOT NULL,
    last_name character varying NOT NULL,
    notes text,
    phone character varying,
    specialty integer,
    team_id bigint NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    user_id bigint,
    uuid character varying NOT NULL
);

ALTER TABLE ONLY public.contacts FORCE ROW LEVEL SECURITY;


--
-- Name: contacts_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.contacts_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: contacts_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.contacts_id_seq OWNED BY public.contacts.id;


--
-- Name: conversations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.conversations (
    id bigint NOT NULL,
    uuid character varying NOT NULL,
    intervention_id bigint NOT NULL,
    conversation_type integer NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);

ALTER TABLE ONLY public.conversations FORCE ROW LEVEL SECURITY;


--
-- Name: conversations_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.conversations_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: conversations_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.conversations_id_seq OWNED BY public.conversations.id;


--
-- Name: intervention_assignments; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.intervention_assignments (
    id bigint NOT NULL,
    uuid character varying NOT NULL,
    intervention_id bigint NOT NULL,
    contact_id bigint NOT NULL,
    status integer DEFAULT 0 NOT NULL,
    assigned_at timestamp(6) without time zone NOT NULL,
    replaced_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);

ALTER TABLE ONLY public.intervention_assignments FORCE ROW LEVEL SECURITY;


--
-- Name: intervention_assignments_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.intervention_assignments_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: intervention_assignments_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.intervention_assignments_id_seq OWNED BY public.intervention_assignments.id;


--
-- Name: interventions; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.interventions (
    id bigint NOT NULL,
    uuid character varying NOT NULL,
    team_id bigint NOT NULL,
    interventionable_type character varying NOT NULL,
    interventionable_id bigint NOT NULL,
    reported_by_id bigint NOT NULL,
    title character varying NOT NULL,
    description text NOT NULL,
    category integer NOT NULL,
    urgency integer DEFAULT 1 NOT NULL,
    status integer DEFAULT 0 NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);

ALTER TABLE ONLY public.interventions FORCE ROW LEVEL SECURITY;


--
-- Name: interventions_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.interventions_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: interventions_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.interventions_id_seq OWNED BY public.interventions.id;


--
-- Name: memberships; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.memberships (
    id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    role character varying NOT NULL,
    team_id bigint NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    user_id bigint NOT NULL,
    uuid character varying NOT NULL
);

ALTER TABLE ONLY public.memberships FORCE ROW LEVEL SECURITY;


--
-- Name: memberships_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.memberships_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: memberships_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.memberships_id_seq OWNED BY public.memberships.id;


--
-- Name: messages; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.messages (
    id bigint NOT NULL,
    uuid character varying NOT NULL,
    conversation_id bigint NOT NULL,
    author_id bigint NOT NULL,
    body text,
    edited_at timestamp(6) without time zone,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);

ALTER TABLE ONLY public.messages FORCE ROW LEVEL SECURITY;


--
-- Name: messages_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.messages_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: messages_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.messages_id_seq OWNED BY public.messages.id;


--
-- Name: quotes; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.quotes (
    id bigint NOT NULL,
    uuid character varying NOT NULL,
    intervention_id bigint NOT NULL,
    intervention_assignment_id bigint NOT NULL,
    amount_cents integer NOT NULL,
    currency character varying DEFAULT 'EUR'::character varying NOT NULL,
    description text,
    status integer DEFAULT 0 NOT NULL,
    valid_until date,
    rejected_reason text,
    created_at timestamp(6) without time zone NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL
);

ALTER TABLE ONLY public.quotes FORCE ROW LEVEL SECURITY;


--
-- Name: quotes_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.quotes_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: quotes_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.quotes_id_seq OWNED BY public.quotes.id;


--
-- Name: schema_migrations; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.schema_migrations (
    version character varying NOT NULL
);


--
-- Name: teams; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.teams (
    id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    description character varying,
    name character varying NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    uuid character varying NOT NULL
);


--
-- Name: teams_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.teams_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: teams_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.teams_id_seq OWNED BY public.teams.id;


--
-- Name: units; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.units (
    id bigint NOT NULL,
    building_id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    name character varying NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    uuid character varying NOT NULL
);

ALTER TABLE ONLY public.units FORCE ROW LEVEL SECURITY;


--
-- Name: units_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.units_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: units_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.units_id_seq OWNED BY public.units.id;


--
-- Name: users; Type: TABLE; Schema: public; Owner: -
--

CREATE TABLE public.users (
    id bigint NOT NULL,
    created_at timestamp(6) without time zone NOT NULL,
    email character varying DEFAULT ''::character varying NOT NULL,
    encrypted_password character varying DEFAULT ''::character varying NOT NULL,
    first_name character varying NOT NULL,
    last_name character varying NOT NULL,
    remember_created_at timestamp(6) without time zone,
    reset_password_sent_at timestamp(6) without time zone,
    reset_password_token character varying,
    role character varying DEFAULT 'manager'::character varying NOT NULL,
    telephone character varying NOT NULL,
    updated_at timestamp(6) without time zone NOT NULL,
    uuid character varying NOT NULL
);


--
-- Name: users_id_seq; Type: SEQUENCE; Schema: public; Owner: -
--

CREATE SEQUENCE public.users_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


--
-- Name: users_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: -
--

ALTER SEQUENCE public.users_id_seq OWNED BY public.users.id;


--
-- Name: active_storage_attachments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_attachments ALTER COLUMN id SET DEFAULT nextval('public.active_storage_attachments_id_seq'::regclass);


--
-- Name: active_storage_blobs id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_blobs ALTER COLUMN id SET DEFAULT nextval('public.active_storage_blobs_id_seq'::regclass);


--
-- Name: active_storage_variant_records id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_variant_records ALTER COLUMN id SET DEFAULT nextval('public.active_storage_variant_records_id_seq'::regclass);


--
-- Name: addresses id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.addresses ALTER COLUMN id SET DEFAULT nextval('public.addresses_id_seq'::regclass);


--
-- Name: buildings id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.buildings ALTER COLUMN id SET DEFAULT nextval('public.buildings_id_seq'::regclass);


--
-- Name: contact_assignments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contact_assignments ALTER COLUMN id SET DEFAULT nextval('public.contact_assignments_id_seq'::regclass);


--
-- Name: contacts id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contacts ALTER COLUMN id SET DEFAULT nextval('public.contacts_id_seq'::regclass);


--
-- Name: conversations id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.conversations ALTER COLUMN id SET DEFAULT nextval('public.conversations_id_seq'::regclass);


--
-- Name: intervention_assignments id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.intervention_assignments ALTER COLUMN id SET DEFAULT nextval('public.intervention_assignments_id_seq'::regclass);


--
-- Name: interventions id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.interventions ALTER COLUMN id SET DEFAULT nextval('public.interventions_id_seq'::regclass);


--
-- Name: memberships id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.memberships ALTER COLUMN id SET DEFAULT nextval('public.memberships_id_seq'::regclass);


--
-- Name: messages id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.messages ALTER COLUMN id SET DEFAULT nextval('public.messages_id_seq'::regclass);


--
-- Name: quotes id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quotes ALTER COLUMN id SET DEFAULT nextval('public.quotes_id_seq'::regclass);


--
-- Name: teams id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.teams ALTER COLUMN id SET DEFAULT nextval('public.teams_id_seq'::regclass);


--
-- Name: units id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.units ALTER COLUMN id SET DEFAULT nextval('public.units_id_seq'::regclass);


--
-- Name: users id; Type: DEFAULT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users ALTER COLUMN id SET DEFAULT nextval('public.users_id_seq'::regclass);


--
-- Name: active_storage_attachments active_storage_attachments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_attachments
    ADD CONSTRAINT active_storage_attachments_pkey PRIMARY KEY (id);


--
-- Name: active_storage_blobs active_storage_blobs_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_blobs
    ADD CONSTRAINT active_storage_blobs_pkey PRIMARY KEY (id);


--
-- Name: active_storage_variant_records active_storage_variant_records_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_variant_records
    ADD CONSTRAINT active_storage_variant_records_pkey PRIMARY KEY (id);


--
-- Name: addresses addresses_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.addresses
    ADD CONSTRAINT addresses_pkey PRIMARY KEY (id);


--
-- Name: ar_internal_metadata ar_internal_metadata_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.ar_internal_metadata
    ADD CONSTRAINT ar_internal_metadata_pkey PRIMARY KEY (key);


--
-- Name: buildings buildings_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.buildings
    ADD CONSTRAINT buildings_pkey PRIMARY KEY (id);


--
-- Name: contact_assignments contact_assignments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contact_assignments
    ADD CONSTRAINT contact_assignments_pkey PRIMARY KEY (id);


--
-- Name: contacts contacts_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contacts
    ADD CONSTRAINT contacts_pkey PRIMARY KEY (id);


--
-- Name: conversations conversations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.conversations
    ADD CONSTRAINT conversations_pkey PRIMARY KEY (id);


--
-- Name: intervention_assignments intervention_assignments_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.intervention_assignments
    ADD CONSTRAINT intervention_assignments_pkey PRIMARY KEY (id);


--
-- Name: interventions interventions_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.interventions
    ADD CONSTRAINT interventions_pkey PRIMARY KEY (id);


--
-- Name: memberships memberships_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.memberships
    ADD CONSTRAINT memberships_pkey PRIMARY KEY (id);


--
-- Name: messages messages_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT messages_pkey PRIMARY KEY (id);


--
-- Name: quotes quotes_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quotes
    ADD CONSTRAINT quotes_pkey PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: teams teams_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.teams
    ADD CONSTRAINT teams_pkey PRIMARY KEY (id);


--
-- Name: units units_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.units
    ADD CONSTRAINT units_pkey PRIMARY KEY (id);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: idx_on_interventionable_type_interventionable_id_6df7134a60; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX idx_on_interventionable_type_interventionable_id_6df7134a60 ON public.interventions USING btree (interventionable_type, interventionable_id);


--
-- Name: index_active_storage_attachments_on_blob_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_active_storage_attachments_on_blob_id ON public.active_storage_attachments USING btree (blob_id);


--
-- Name: index_active_storage_attachments_uniqueness; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_active_storage_attachments_uniqueness ON public.active_storage_attachments USING btree (record_type, record_id, name, blob_id);


--
-- Name: index_active_storage_blobs_on_key; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_active_storage_blobs_on_key ON public.active_storage_blobs USING btree (key);


--
-- Name: index_active_storage_variant_records_uniqueness; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_active_storage_variant_records_uniqueness ON public.active_storage_variant_records USING btree (blob_id, variation_digest);


--
-- Name: index_addresses_on_addressable; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_addresses_on_addressable ON public.addresses USING btree (addressable_type, addressable_id);


--
-- Name: index_addresses_on_city_trgm; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_addresses_on_city_trgm ON public.addresses USING gin (city public.gin_trgm_ops);


--
-- Name: index_addresses_on_street_name_trgm; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_addresses_on_street_name_trgm ON public.addresses USING gin (street_name public.gin_trgm_ops);


--
-- Name: index_buildings_on_name_trgm; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_buildings_on_name_trgm ON public.buildings USING gin (name public.gin_trgm_ops);


--
-- Name: index_buildings_on_team_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_buildings_on_team_id ON public.buildings USING btree (team_id);


--
-- Name: index_buildings_on_uuid; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_buildings_on_uuid ON public.buildings USING btree (uuid);


--
-- Name: index_contact_assignments_on_assignable; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_contact_assignments_on_assignable ON public.contact_assignments USING btree (assignable_type, assignable_id);


--
-- Name: index_contact_assignments_on_contact_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_contact_assignments_on_contact_id ON public.contact_assignments USING btree (contact_id);


--
-- Name: index_contact_assignments_on_uuid; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_contact_assignments_on_uuid ON public.contact_assignments USING btree (uuid);


--
-- Name: index_contact_assignments_uniqueness; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_contact_assignments_uniqueness ON public.contact_assignments USING btree (contact_id, assignable_type, assignable_id);


--
-- Name: index_contacts_on_category; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_contacts_on_category ON public.contacts USING btree (category);


--
-- Name: index_contacts_on_email_trgm; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_contacts_on_email_trgm ON public.contacts USING gin (email public.gin_trgm_ops);


--
-- Name: index_contacts_on_first_name_trgm; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_contacts_on_first_name_trgm ON public.contacts USING gin (first_name public.gin_trgm_ops);


--
-- Name: index_contacts_on_last_name_trgm; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_contacts_on_last_name_trgm ON public.contacts USING gin (last_name public.gin_trgm_ops);


--
-- Name: index_contacts_on_specialty; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_contacts_on_specialty ON public.contacts USING btree (specialty);


--
-- Name: index_contacts_on_team_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_contacts_on_team_id ON public.contacts USING btree (team_id);


--
-- Name: index_contacts_on_team_id_and_email; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_contacts_on_team_id_and_email ON public.contacts USING btree (team_id, email) WHERE (email IS NOT NULL);


--
-- Name: index_contacts_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_contacts_on_user_id ON public.contacts USING btree (user_id);


--
-- Name: index_contacts_on_uuid; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_contacts_on_uuid ON public.contacts USING btree (uuid);


--
-- Name: index_conversations_on_intervention_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_conversations_on_intervention_id ON public.conversations USING btree (intervention_id);


--
-- Name: index_conversations_on_intervention_id_and_conversation_type; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_conversations_on_intervention_id_and_conversation_type ON public.conversations USING btree (intervention_id, conversation_type);


--
-- Name: index_conversations_on_uuid; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_conversations_on_uuid ON public.conversations USING btree (uuid);


--
-- Name: index_intervention_assignments_on_contact_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_intervention_assignments_on_contact_id ON public.intervention_assignments USING btree (contact_id);


--
-- Name: index_intervention_assignments_on_intervention_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_intervention_assignments_on_intervention_id ON public.intervention_assignments USING btree (intervention_id);


--
-- Name: index_intervention_assignments_on_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_intervention_assignments_on_status ON public.intervention_assignments USING btree (status);


--
-- Name: index_intervention_assignments_on_uuid; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_intervention_assignments_on_uuid ON public.intervention_assignments USING btree (uuid);


--
-- Name: index_interventions_on_category; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_interventions_on_category ON public.interventions USING btree (category);


--
-- Name: index_interventions_on_interventionable; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_interventions_on_interventionable ON public.interventions USING btree (interventionable_type, interventionable_id);


--
-- Name: index_interventions_on_reported_by_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_interventions_on_reported_by_id ON public.interventions USING btree (reported_by_id);


--
-- Name: index_interventions_on_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_interventions_on_status ON public.interventions USING btree (status);


--
-- Name: index_interventions_on_team_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_interventions_on_team_id ON public.interventions USING btree (team_id);


--
-- Name: index_interventions_on_urgency; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_interventions_on_urgency ON public.interventions USING btree (urgency);


--
-- Name: index_interventions_on_uuid; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_interventions_on_uuid ON public.interventions USING btree (uuid);


--
-- Name: index_memberships_on_team_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_memberships_on_team_id ON public.memberships USING btree (team_id);


--
-- Name: index_memberships_on_user_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_memberships_on_user_id ON public.memberships USING btree (user_id);


--
-- Name: index_memberships_on_uuid; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_memberships_on_uuid ON public.memberships USING btree (uuid);


--
-- Name: index_messages_on_author_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_messages_on_author_id ON public.messages USING btree (author_id);


--
-- Name: index_messages_on_conversation_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_messages_on_conversation_id ON public.messages USING btree (conversation_id);


--
-- Name: index_messages_on_uuid; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_messages_on_uuid ON public.messages USING btree (uuid);


--
-- Name: index_quotes_on_intervention_assignment_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_quotes_on_intervention_assignment_id ON public.quotes USING btree (intervention_assignment_id);


--
-- Name: index_quotes_on_intervention_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_quotes_on_intervention_id ON public.quotes USING btree (intervention_id);


--
-- Name: index_quotes_on_status; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_quotes_on_status ON public.quotes USING btree (status);


--
-- Name: index_quotes_on_uuid; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_quotes_on_uuid ON public.quotes USING btree (uuid);


--
-- Name: index_teams_on_uuid; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_teams_on_uuid ON public.teams USING btree (uuid);


--
-- Name: index_units_on_building_id; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_units_on_building_id ON public.units USING btree (building_id);


--
-- Name: index_units_on_name_trgm; Type: INDEX; Schema: public; Owner: -
--

CREATE INDEX index_units_on_name_trgm ON public.units USING gin (name public.gin_trgm_ops);


--
-- Name: index_units_on_uuid; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_units_on_uuid ON public.units USING btree (uuid);


--
-- Name: index_users_on_email; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_users_on_email ON public.users USING btree (email);


--
-- Name: index_users_on_reset_password_token; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_users_on_reset_password_token ON public.users USING btree (reset_password_token);


--
-- Name: index_users_on_uuid; Type: INDEX; Schema: public; Owner: -
--

CREATE UNIQUE INDEX index_users_on_uuid ON public.users USING btree (uuid);


--
-- Name: intervention_assignments fk_rails_0bf27fbe1c; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.intervention_assignments
    ADD CONSTRAINT fk_rails_0bf27fbe1c FOREIGN KEY (contact_id) REFERENCES public.contacts(id);


--
-- Name: interventions fk_rails_1dd99326bb; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.interventions
    ADD CONSTRAINT fk_rails_1dd99326bb FOREIGN KEY (team_id) REFERENCES public.teams(id);


--
-- Name: interventions fk_rails_1f00b480f4; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.interventions
    ADD CONSTRAINT fk_rails_1f00b480f4 FOREIGN KEY (reported_by_id) REFERENCES public.users(id);


--
-- Name: intervention_assignments fk_rails_21a1ce4ff8; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.intervention_assignments
    ADD CONSTRAINT fk_rails_21a1ce4ff8 FOREIGN KEY (intervention_id) REFERENCES public.interventions(id);


--
-- Name: conversations fk_rails_4900d9e3cd; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.conversations
    ADD CONSTRAINT fk_rails_4900d9e3cd FOREIGN KEY (intervention_id) REFERENCES public.interventions(id);


--
-- Name: units fk_rails_5850136a38; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.units
    ADD CONSTRAINT fk_rails_5850136a38 FOREIGN KEY (building_id) REFERENCES public.buildings(id);


--
-- Name: quotes fk_rails_5fa3d5f5a5; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quotes
    ADD CONSTRAINT fk_rails_5fa3d5f5a5 FOREIGN KEY (intervention_assignment_id) REFERENCES public.intervention_assignments(id);


--
-- Name: buildings fk_rails_732e85d886; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.buildings
    ADD CONSTRAINT fk_rails_732e85d886 FOREIGN KEY (team_id) REFERENCES public.teams(id);


--
-- Name: messages fk_rails_7f927086d2; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT fk_rails_7f927086d2 FOREIGN KEY (conversation_id) REFERENCES public.conversations(id);


--
-- Name: contacts fk_rails_8d2134e55e; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contacts
    ADD CONSTRAINT fk_rails_8d2134e55e FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: memberships fk_rails_99326fb65d; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.memberships
    ADD CONSTRAINT fk_rails_99326fb65d FOREIGN KEY (user_id) REFERENCES public.users(id);


--
-- Name: active_storage_variant_records fk_rails_993965df05; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_variant_records
    ADD CONSTRAINT fk_rails_993965df05 FOREIGN KEY (blob_id) REFERENCES public.active_storage_blobs(id);


--
-- Name: messages fk_rails_995937c106; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.messages
    ADD CONSTRAINT fk_rails_995937c106 FOREIGN KEY (author_id) REFERENCES public.users(id);


--
-- Name: memberships fk_rails_ae2aedcfaf; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.memberships
    ADD CONSTRAINT fk_rails_ae2aedcfaf FOREIGN KEY (team_id) REFERENCES public.teams(id);


--
-- Name: contact_assignments fk_rails_b5167ac348; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contact_assignments
    ADD CONSTRAINT fk_rails_b5167ac348 FOREIGN KEY (contact_id) REFERENCES public.contacts(id);


--
-- Name: active_storage_attachments fk_rails_c3b3935057; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.active_storage_attachments
    ADD CONSTRAINT fk_rails_c3b3935057 FOREIGN KEY (blob_id) REFERENCES public.active_storage_blobs(id);


--
-- Name: contacts fk_rails_c3c0f1ba1a; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.contacts
    ADD CONSTRAINT fk_rails_c3c0f1ba1a FOREIGN KEY (team_id) REFERENCES public.teams(id);


--
-- Name: quotes fk_rails_d89efbb31d; Type: FK CONSTRAINT; Schema: public; Owner: -
--

ALTER TABLE ONLY public.quotes
    ADD CONSTRAINT fk_rails_d89efbb31d FOREIGN KEY (intervention_id) REFERENCES public.interventions(id);


--
-- Name: buildings; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.buildings ENABLE ROW LEVEL SECURITY;

--
-- Name: contact_assignments; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.contact_assignments ENABLE ROW LEVEL SECURITY;

--
-- Name: contacts; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.contacts ENABLE ROW LEVEL SECURITY;

--
-- Name: conversations; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.conversations ENABLE ROW LEVEL SECURITY;

--
-- Name: intervention_assignments; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.intervention_assignments ENABLE ROW LEVEL SECURITY;

--
-- Name: interventions; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.interventions ENABLE ROW LEVEL SECURITY;

--
-- Name: memberships; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.memberships ENABLE ROW LEVEL SECURITY;

--
-- Name: messages; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.messages ENABLE ROW LEVEL SECURITY;

--
-- Name: quotes; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.quotes ENABLE ROW LEVEL SECURITY;

--
-- Name: buildings tenant_isolation; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY tenant_isolation ON public.buildings USING (((current_setting('app.current_team_ids'::text, true) = 'bypass'::text) OR (team_id = ANY ((string_to_array(current_setting('app.current_team_ids'::text, true), ','::text))::integer[]))));


--
-- Name: contact_assignments tenant_isolation; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY tenant_isolation ON public.contact_assignments USING (((current_setting('app.current_team_ids'::text, true) = 'bypass'::text) OR (contact_id IN ( SELECT contacts.id
   FROM public.contacts
  WHERE (contacts.team_id = ANY ((string_to_array(current_setting('app.current_team_ids'::text, true), ','::text))::integer[]))))));


--
-- Name: contacts tenant_isolation; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY tenant_isolation ON public.contacts USING (((current_setting('app.current_team_ids'::text, true) = 'bypass'::text) OR (team_id = ANY ((string_to_array(current_setting('app.current_team_ids'::text, true), ','::text))::integer[]))));


--
-- Name: conversations tenant_isolation; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY tenant_isolation ON public.conversations USING (((current_setting('app.current_team_ids'::text, true) = 'bypass'::text) OR (intervention_id IN ( SELECT interventions.id
   FROM public.interventions
  WHERE (interventions.team_id = ANY ((string_to_array(current_setting('app.current_team_ids'::text, true), ','::text))::integer[]))))));


--
-- Name: intervention_assignments tenant_isolation; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY tenant_isolation ON public.intervention_assignments USING (((current_setting('app.current_team_ids'::text, true) = 'bypass'::text) OR (intervention_id IN ( SELECT interventions.id
   FROM public.interventions
  WHERE (interventions.team_id = ANY ((string_to_array(current_setting('app.current_team_ids'::text, true), ','::text))::integer[]))))));


--
-- Name: interventions tenant_isolation; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY tenant_isolation ON public.interventions USING (((current_setting('app.current_team_ids'::text, true) = 'bypass'::text) OR (team_id = ANY ((string_to_array(current_setting('app.current_team_ids'::text, true), ','::text))::integer[]))));


--
-- Name: memberships tenant_isolation; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY tenant_isolation ON public.memberships USING (((current_setting('app.current_team_ids'::text, true) = 'bypass'::text) OR (team_id = ANY ((string_to_array(current_setting('app.current_team_ids'::text, true), ','::text))::integer[]))));


--
-- Name: messages tenant_isolation; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY tenant_isolation ON public.messages USING (((current_setting('app.current_team_ids'::text, true) = 'bypass'::text) OR (conversation_id IN ( SELECT conversations.id
   FROM public.conversations
  WHERE (conversations.intervention_id IN ( SELECT interventions.id
           FROM public.interventions
          WHERE (interventions.team_id = ANY ((string_to_array(current_setting('app.current_team_ids'::text, true), ','::text))::integer[]))))))));


--
-- Name: quotes tenant_isolation; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY tenant_isolation ON public.quotes USING (((current_setting('app.current_team_ids'::text, true) = 'bypass'::text) OR (intervention_id IN ( SELECT interventions.id
   FROM public.interventions
  WHERE (interventions.team_id = ANY ((string_to_array(current_setting('app.current_team_ids'::text, true), ','::text))::integer[]))))));


--
-- Name: units tenant_isolation; Type: POLICY; Schema: public; Owner: -
--

CREATE POLICY tenant_isolation ON public.units USING (((current_setting('app.current_team_ids'::text, true) = 'bypass'::text) OR (building_id IN ( SELECT buildings.id
   FROM public.buildings
  WHERE (buildings.team_id = ANY ((string_to_array(current_setting('app.current_team_ids'::text, true), ','::text))::integer[]))))));


--
-- Name: units; Type: ROW SECURITY; Schema: public; Owner: -
--

ALTER TABLE public.units ENABLE ROW LEVEL SECURITY;

--
-- PostgreSQL database dump complete
--

SET search_path TO "$user", public;

INSERT INTO "schema_migrations" (version) VALUES
('20260309233153'),
('20260309231104'),
('20260309230235'),
('20260309172303'),
('20260309163014'),
('20260215171414'),
('20260215145324'),
('20260215145320'),
('20260215144847'),
('20260215134445'),
('20260201020314'),
('20260201020258'),
('20260116175346'),
('20260103152341'),
('20260103152337'),
('20260103152331'),
('20260103150023'),
('20260103145939'),
('20260103145405'),
('20260103134721');

