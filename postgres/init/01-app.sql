CREATE DATABASE app;
\connect app

CREATE TABLE IF NOT EXISTS eventos (
  id          SERIAL PRIMARY KEY,
  origem      TEXT NOT NULL,
  mensagem    TEXT,
  recebido_em TIMESTAMPTZ NOT NULL DEFAULT now()
);
