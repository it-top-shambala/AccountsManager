CREATE TABLE table_accounts(
    id SERIAL PRIMARY KEY,
    login TEXT NOT NULL UNIQUE CHECK (login <> ''),
    password TEXT NOT NULL CHECK (password <> ''),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_deleted BOOLEAN DEFAULT FALSE
);

CREATE TABLE table_users(
    id SERIAL PRIMARY KEY,
    last_name TEXT NOT NULL CHECK (last_name <> ''),
    first_name TEXT NOT NULL CHECK (first_name <> ''),
    FOREIGN KEY (id) REFERENCES table_accounts(id) 
        ON DELETE NO ACTION
        ON UPDATE NO ACTION
);

CREATE TABLE table_games(
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL CHECK (title <> '')
);

CREATE TABLE table_games_users(
    id SERIAL PRIMARY KEY,
    id_user INT NOT NULL,
    id_game INT NOT NULL,
    FOREIGN KEY (id_user) REFERENCES table_users(id) 
        ON DELETE NO ACTION
        ON UPDATE NO ACTION,
    FOREIGN KEY (id_game) REFERENCES table_games(id)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION
);