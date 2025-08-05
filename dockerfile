
services:
  docmost:
    image: docmost/docmost:latest
    depends_on:
      - db
      - redis
    environment:
      APP_URL: "http://192.168.20.4:3000"
      APP_SECRET: "b3d5f7a9c2e4b6d8f1e3c5a7d9b1f3e5"
      DATABASE_URL: "postgresql://docmost:STRONG_DB_PASSWORD@db:5432/docmost?schema=public"
      REDIS_URL: "redis://redis:6379"

    ports:
      - "3000:3000"
    restart: always
    volumes:
      - /mnt/HD02/dl/configs/docmost:/app/data/storage

  db:
    image: postgres:16-alpine
    environment:
      POSTGRES_DB: docmost
      POSTGRES_USER: docmost
      POSTGRES_PASSWORD: STRONG_DB_PASSWORD
    restart: always
    volumes:
      - /mnt/HD02/dl/configs/docmost/db:/var/lib/postgresql/data

  redis:
    image: redis:7.2-alpine
    restart: always
    volumes:
      - /mnt/HD02/dl/configs/docmost/redis:/data
