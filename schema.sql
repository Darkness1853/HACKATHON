CREATE TABLE events (
    event_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    location VARCHAR(200) NOT NULL,
    max_teams INTEGER NOT NULL CHECK (max_teams > 0),
    status VARCHAR(20) NOT NULL CHECK (status IN ('planned', 'ongoing', 'completed'))
);

CREATE TABLE participants (
    participant_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL UNIQUE,
    registration_date DATE NOT NULL DEFAULT CURRENT_DATE,
    birth_date DATE,
    affiliation VARCHAR(100)
);

CREATE TABLE teams (
    team_id SERIAL PRIMARY KEY,
    team_name VARCHAR(100) NOT NULL UNIQUE,
    event_id INTEGER NOT NULL REFERENCES events(event_id) ON DELETE CASCADE,
    captain_id INTEGER NOT NULL REFERENCES participants(participant_id),
    created_date DATE NOT NULL DEFAULT CURRENT_DATE,
    max_members INTEGER NOT NULL CHECK (max_members BETWEEN 1 AND 5)
);

CREATE TABLE team_members (
    team_id INTEGER NOT NULL REFERENCES teams(team_id) ON DELETE CASCADE,
    participant_id INTEGER NOT NULL REFERENCES participants(participant_id) ON DELETE CASCADE,
    role VARCHAR(20) NOT NULL CHECK (role IN ('captain', 'member')),
    join_date DATE NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (team_id, participant_id)
);

CREATE TABLE judges (
    judge_id SERIAL PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    company VARCHAR(100),
    expertise VARCHAR(200)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    team_id INTEGER NOT NULL UNIQUE REFERENCES teams(team_id) ON DELETE CASCADE,
    event_id INTEGER NOT NULL REFERENCES events(event_id),
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    submission_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    github_link VARCHAR(200) UNIQUE
);

CREATE TABLE scores (
    score_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    judge_id INTEGER NOT NULL REFERENCES judges(judge_id),
    score_value INTEGER NOT NULL CHECK (score_value BETWEEN 0 AND 100),
    feedback_text TEXT,
    scored_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (project_id, judge_id)
);

CREATE INDEX idx_teams_event_id ON teams(event_id);
CREATE INDEX idx_projects_event_id ON projects(event_id);
CREATE INDEX idx_scores_project_id ON scores(project_id);
CREATE INDEX idx_participants_email ON participants(email);