-- WARNING: This schema is for context only and is not meant to be run.
-- Table order and constraints may not be valid for execution.

CREATE TABLE public.categories (
  category_id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  name text NOT NULL UNIQUE,
  slug text NOT NULL UNIQUE,
  CONSTRAINT categories_pkey PRIMARY KEY (category_id)
);
CREATE TABLE public.venues (
  venue_id uuid NOT NULL DEFAULT gen_random_uuid(),
  name text NOT NULL,
  address text,
  city text,
  latitude numeric,
  longitude numeric,
  indoor_outdoor text CHECK (indoor_outdoor = ANY (ARRAY['indoor'::text, 'outdoor'::text, 'both'::text])),
  accessibility_info text,
  created_at timestamp with time zone NOT NULL DEFAULT now(),
  CONSTRAINT venues_pkey PRIMARY KEY (venue_id)
);
CREATE TABLE public.sources (
  source_id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  name text NOT NULL,
  base_url text,
  type text CHECK (type = ANY (ARRAY['api'::text, 'ical'::text, 'rss'::text, 'scrape'::text, 'manual'::text])),
  is_active boolean NOT NULL DEFAULT true,
  last_scraped_at timestamp with time zone,
  CONSTRAINT sources_pkey PRIMARY KEY (source_id)
);
CREATE TABLE public.events (
  event_id uuid NOT NULL DEFAULT gen_random_uuid(),
  title text NOT NULL,
  short_description text,
  category_id bigint,
  venue_id uuid,
  source_id bigint,
  start_datetime timestamp with time zone NOT NULL,
  end_datetime timestamp with time zone,
  price_min numeric,
  price_max numeric,
  is_free boolean NOT NULL DEFAULT false,
  organiser text,
  source_url text,
  ticket_url text,
  image_url text,
  status text NOT NULL DEFAULT 'scheduled'::text CHECK (status = ANY (ARRAY['scheduled'::text, 'postponed'::text, 'cancelled'::text, 'sold_out'::text])),
  age_restriction text,
  registration_required boolean NOT NULL DEFAULT false,
  featured boolean NOT NULL DEFAULT false,
  verified_source boolean NOT NULL DEFAULT false,
  last_verified_at timestamp with time zone,
  created_at timestamp with time zone NOT NULL DEFAULT now(),
  updated_at timestamp with time zone NOT NULL DEFAULT now(),
  CONSTRAINT events_pkey PRIMARY KEY (event_id),
  CONSTRAINT events_category_id_fkey FOREIGN KEY (category_id) REFERENCES public.categories(category_id),
  CONSTRAINT events_venue_id_fkey FOREIGN KEY (venue_id) REFERENCES public.venues(venue_id),
  CONSTRAINT events_source_id_fkey FOREIGN KEY (source_id) REFERENCES public.sources(source_id)
);
CREATE TABLE public.tags (
  tag_id bigint GENERATED ALWAYS AS IDENTITY NOT NULL,
  name text NOT NULL UNIQUE,
  slug text NOT NULL UNIQUE,
  CONSTRAINT tags_pkey PRIMARY KEY (tag_id)
);
CREATE TABLE public.event_tags (
  event_id uuid NOT NULL,
  tag_id bigint NOT NULL,
  CONSTRAINT event_tags_pkey PRIMARY KEY (event_id, tag_id),
  CONSTRAINT event_tags_event_id_fkey FOREIGN KEY (event_id) REFERENCES public.events(event_id),
  CONSTRAINT event_tags_tag_id_fkey FOREIGN KEY (tag_id) REFERENCES public.tags(tag_id)
);