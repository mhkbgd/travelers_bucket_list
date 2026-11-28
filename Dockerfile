FROM node:22-alpine

# install simple http server for serving static content
RUN npm install -g http-server

# make the 'app' folder the current working directory
WORKDIR /app

# install exactly the dependency versions in package-lock.json
COPY package*.json ./
RUN npm ci

# copy project files and folders to the current working directory (i.e. 'app' folder)
COPY . .

# Google Maps key, baked into the build (docker build --build-arg VUE_APP_GOOGLE_MAPS_API_KEY=... .)
ARG VUE_APP_GOOGLE_MAPS_API_KEY

# build app for production with minification
# (webpack 4 needs the legacy OpenSSL provider on Node 17+)
RUN NODE_OPTIONS=--openssl-legacy-provider npm run build

EXPOSE 8080
CMD [ "http-server", "dist" ]
