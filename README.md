# Laravel + MySQL

[![Deploy to Plexivo](https://www.plexivo.io/deploy-button.svg)](https://cloud.plexivo.io/new?stack=laravel-mysql&utm_source=github&utm_medium=readme&utm_campaign=stacks&utm_content=stack-laravel-mysql)

A small task list that saves its data from the first minute. On [Plexivo](https://www.plexivo.io) one approval creates the app and its MySQL database, connects them over TLS and gives it an HTTPS address. 14-day free trial, no credit card.

## Make it yours

Edit `routes/web.php`, push to your own repository, and choose it as the app's source in the Plexivo console.

## What it reads

Plexivo sets `MYSQL_URL` and `MYSQL_CA_CERT` when the app is connected. The app listens on port 8080 (or `$PORT`) and answers `/healthz` for health checks.

## Run it on your computer

```bash
docker build -t my-app .
docker run --rm -p 8080:8080 -e MYSQL_URL=mysql://user:password@host:3306/app my-app
```
