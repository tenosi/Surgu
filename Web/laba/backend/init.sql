-- Active: 1790276235061@@127.0.0.1@5432@notes

CREATE DATABASE notes;

CREATE TABLE notes(
    id SERIAL PRIMARY KEY,
    title VARCHAR(50) NOT NULL,
    description JSONB,
    date DATE NOT NULL,
    creation_date DATE DEFAULT now()
)

INSERT INTO notes (id, title, description, date) VALUES (DEFAULT, 'test1', '{
    "type": "doc",
    "content": [
        {
            "type": "paragraph",
            "content": [
                {
                    "type": "text",
                    "text": "info"
                },
                {
                    "type": "text",
                    "marks": [
                        {
                            "type": "bold"
                        }
                    ],
                    "text": "info"
                }
            ]
        }
    ]
}', '2026-11-11') 