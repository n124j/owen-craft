FROM node:20-alpine

WORKDIR /app

# Copy the whole folder (.dockerignore leaves out .git, .env, dist and docs),
# so new files that build.js reads, like terms.html, come along automatically.
COPY . ./

EXPOSE 8000

# build.js reads FIREBASE_* from the environment (passed in via
# docker-compose) and writes dist/index.html; server.js then serves dist/.
CMD ["sh", "-c", "node build.js && node server.js"]
