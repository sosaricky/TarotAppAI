# TarotAppAI

A Rails 8.1 application that generates tarot readings.

## Requirements

- Ruby 3.4.3 (see `.ruby-version`)
- SQLite 3

## Local development

```bash
bundle install
bin/rails db:prepare
bin/dev
```

The development database is `storage/development.sqlite3`.

## Tests and lint

```bash
bundle exec rspec
bundle exec rubocop
```

## Docker

The app runs as a production image with SQLite on a named volume.

```bash
cp .env.docker.example .env.docker
```

Edit `.env.docker` and set `RAILS_MASTER_KEY` to the contents of
`config/master.key`. Then:

```bash
docker compose up -d --build
```

Open <http://localhost:3100>. The health check lives at `/up`.

Useful commands:

```bash
docker compose logs -f
docker compose exec web ./bin/rails console
docker compose down
```

`docker compose down` keeps the database. Use `docker compose down -v` only
when you deliberately want to delete it.

The `sqlite_data` volume stores `production.sqlite3`. The container runs
`db:prepare` and `db:seed` on boot, so the schema and the 22 major arcana cards
are created automatically on a fresh volume.
