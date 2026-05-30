----------------------------- USERS --------------------------------------
-- Users Table
create table users(
  id UUID DEFAULT gen_random_uuid(),

  name text,
  phoneNumber text UNIQUE,
  country text,
  currentRole text,
  yearsOfExperience integer,
  availableFrom date,
  portfolioUrl text,
  workPreference text,
  introduction text,

  emailAddress TEXT UNIQUE NOT NULL,
  passwordHash TEXT NOT NULL,

  isVerified BOOLEAN DEFAULT FALSE,
  isActive BOOLEAN DEFAULT TRUE,

  createdAt TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updatedAt TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);


-- Skills Table
create table skills(
  id uuid default gen_random_uuid(),
  name text NOT NULL
);


-- User-Skill Mapping
create table UserSkillMapping(
  userId uuid not null,
  skillId uuid not null
)

----------------------------- JOBS --------------------------------------
-- Jobs Table
CREATE TABLE jobs (
  id UUID DEFAULT gen_random_uuid(),
  headline TEXT,
  subheadline TEXT,
  organization TEXT,
  location TEXT,
  experience INT,
  salary INT,
  intro TEXT
);

CREATE TABLE job_highlights (
  id UUID DEFAULT gen_random_uuid(),
  job_id UUID,
  highlight TEXT
);

CREATE TABLE job_tags (
  id UUID DEFAULT gen_random_uuid(),
  job_id UUID,
  tag TEXT
);

CREATE TABLE job_sections (
  id UUID DEFAULT gen_random_uuid(),
  job_id UUID,
  title TEXT
);

CREATE TABLE job_section_items (
  id UUID DEFAULT gen_random_uuid(),
  section_id UUID,
  item TEXT
);


CREATE TABLE user_job_actions (
  id UUID DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL,
  job_id UUID NOT NULL,
  action TEXT ,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE users ADD PRIMARY KEY (id);
ALTER TABLE jobs ADD PRIMARY KEY (id);
ALTER TABLE skills ADD PRIMARY KEY (id);
ALTER TABLE job_highlights ADD PRIMARY KEY (id);
ALTER TABLE job_tags ADD PRIMARY KEY (id);
ALTER TABLE job_sections ADD PRIMARY KEY (id);
ALTER TABLE job_section_items ADD PRIMARY KEY (id);
ALTER TABLE user_job_actions ADD PRIMARY KEY (id);
ALTER TABLE jobs ADD COLUMN IF NOT EXISTS company_id UUID;

ALTER TABLE job_highlights
ADD CONSTRAINT job_highlights_job_id_fkey
FOREIGN KEY (job_id)
REFERENCES jobs(id)
ON DELETE CASCADE;

ALTER TABLE job_tags
ADD CONSTRAINT job_tags_job_id_fkey
FOREIGN KEY (job_id)
REFERENCES jobs(id)
ON DELETE CASCADE;

ALTER TABLE job_sections
ADD CONSTRAINT job_sections_job_id_fkey
FOREIGN KEY (job_id)
REFERENCES jobs(id)
ON DELETE CASCADE;

ALTER TABLE job_section_items
ADD CONSTRAINT job_section_items_section_id_fkey
FOREIGN KEY (section_id)
REFERENCES job_sections(id)
ON DELETE CASCADE;

----------------------------- PEOPLE --------------------------------------

CREATE TABLE people (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY, -- e.g. 'person-aanya'
  kind TEXT DEFAULT 'people',
  headline TEXT,
  subheadline TEXT,
  organization TEXT,
  location TEXT,
  experience INT,
  salary INT,
  intro TEXT,
);

CREATE TABLE people_highlights (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  person_id UUID,
  highlight TEXT,
  CONSTRAINT people_highlights_person_id_fkey
    FOREIGN KEY (person_id)
    REFERENCES people(id)
    ON DELETE CASCADE
);

CREATE TABLE people_tags (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  person_id UUID,
  tag TEXT,
  CONSTRAINT people_tags_person_id_fkey
    FOREIGN KEY (person_id)
    REFERENCES people(id)
    ON DELETE CASCADE
);

CREATE TABLE people_sections (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  person_id UUID,
  title TEXT,
  CONSTRAINT people_sections_person_id_fkey
    FOREIGN KEY (person_id)
    REFERENCES people(id)
    ON DELETE CASCADE
);

CREATE TABLE people_section_items (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  section_id UUID,
  item TEXT,
  CONSTRAINT people_section_items_section_id_fkey
    FOREIGN KEY (section_id)
    REFERENCES people_sections(id)
    ON DELETE CASCADE
);


ALTER TABLE ONLY people
  ADD COLUMN IF NOT EXISTS emailaddress TEXT UNIQUE;

ALTER TABLE ONLY people
  ADD COLUMN IF NOT EXISTS passwordhash TEXT;

ALTER TABLE ONLY people
  ADD COLUMN IF NOT EXISTS phonenumber TEXT;

ALTER TABLE ONLY people
  ADD COLUMN IF NOT EXISTS availablefrom DATE;

ALTER TABLE ONLY people
  ADD COLUMN IF NOT EXISTS portfoliourl TEXT;

ALTER TABLE ONLY people
  ADD COLUMN IF NOT EXISTS workpreference TEXT;

ALTER TABLE people ADD COLUMN IF NOT EXISTS photo TEXT;  

ALTER TABLE people ADD COLUMN IF NOT EXISTS companyId UUID;  



CREATE TABLE people_work_experience (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  person_id UUID NOT NULL REFERENCES people(id) ON DELETE CASCADE,
  company TEXT,
  role TEXT,
  duration TEXT,
  description TEXT
);

CREATE TABLE people_projects (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  person_id UUID NOT NULL REFERENCES people(id) ON DELETE CASCADE,
  name TEXT,
  url TEXT,
  description TEXT
);


CREATE TABLE user_people_actions (
  id UUID DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL,
  people_id UUID NOT NULL,
  action TEXT ,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);


----------------------------- MESSAGING --------------------------------------
CREATE TABLE conversations (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE conversation_participants (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  conversation_id UUID NOT NULL REFERENCES conversations(id) ON DELETE CASCADE,
  user_id UUID NOT NULL REFERENCES people(id) ON DELETE CASCADE,
  joined_at TIMESTAMPTZ DEFAULT NOW(),
  last_read_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(conversation_id, user_id)
);

CREATE TABLE messages (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  conversation_id UUID NOT NULL REFERENCES conversations(id) ON DELETE CASCADE,
  sender_id UUID NOT NULL REFERENCES people(id) ON DELETE CASCADE,
  content TEXT NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX idx_conversation_participants_user_id ON conversation_participants(user_id);
CREATE INDEX idx_conversation_participants_conversation_id ON conversation_participants(conversation_id);
CREATE INDEX idx_messages_conversation_id ON messages(conversation_id);
CREATE INDEX idx_messages_created_at ON messages(created_at);

alter publication supabase_realtime add table messages;
-- TRUNCATE TABLE messages, conversation_participants, conversations CASCADE;


----------------------------- COMPANY DETAILS --------------------------------------
CREATE TABLE companies (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT,
  photo TEXT,
  website TEXT,
  size TEXT,
  address TEXT,
  description TEXT,
  phone TEXT,
  year_founded TEXT,
  tags JSONB DEFAULT '[]'::jsonb,
  commitments TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);
