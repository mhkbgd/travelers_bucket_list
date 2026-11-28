# Traveler's Bucket List

A small Vue.js app, made for a *Location-Based Mobile Application Development* course, for
building a travel bucket list on a map. It centres the map on where you are, lets you search
for any place with Google Places autocomplete, and drops a marker for each place you add.

## Features

- Map centred on your current location (falls back to Tartu, Estonia, if location is blocked)
- Place search with Google Places autocomplete
- **Add Place** puts a marker on the map and adds the place to a numbered list
- Click a marker to centre the map on it

## Tech stack

- [Vue.js 2](https://v2.vuejs.org/) with [Vue CLI 4](https://cli.vuejs.org/) and [Vue Router](https://v3.router.vuejs.org/)
- [vue2-google-maps](https://github.com/xkjyeah/vue-google-maps) (Maps JavaScript API and Places)
- Browser Geolocation API
- Docker for serving the production build

## Running locally

You need [Node.js](https://nodejs.org/) and a Google Maps API key.

1. **Get a Google Maps API key** in the
   [Google Cloud console](https://console.cloud.google.com/google/maps-apis) with the
   *Maps JavaScript API* and *Places API* turned on.

2. **Install and configure.**

   ```bash
   git clone https://github.com/mhkbgd/travelers_bucket_list.git
   cd travelers_bucket_list
   npm install
   cp .env.example .env.local
   ```

   Put your key in `.env.local`:

   ```
   VUE_APP_GOOGLE_MAPS_API_KEY=your_api_key
   ```

3. **Start the dev server.**

   ```bash
   npm run serve
   ```

   Open the address it prints (usually <http://localhost:8080>) and allow location access
   when the browser asks.

### Node version

The project uses Vue CLI 4 (webpack 4), which was made for Node 16 and older. The easiest option
is Node 16 (there is an `.nvmrc`, so `nvm use` picks it up).

On Node 17 or newer, `npm run serve` and `npm run build` fail with
`error:0308010C:digital envelope routines::unsupported`. Allow the older OpenSSL algorithms and
it works:

```bash
# macOS / Linux
NODE_OPTIONS=--openssl-legacy-provider npm run serve

# Windows (PowerShell)
$env:NODE_OPTIONS="--openssl-legacy-provider"; npm run serve
```

## Available scripts

| Command | What it does |
| --- | --- |
| `npm run serve` | Dev server with hot reload |
| `npm run build` | Production build in `dist/` |
| `npm run lint` | Lints and fixes files |

## Docker

```bash
docker build -t travelers-bucket-list --build-arg VUE_APP_GOOGLE_MAPS_API_KEY=your_api_key .
docker run -p 8080:8080 travelers-bucket-list
```

Then open <http://localhost:8080>. The browser only allows location access on `localhost` or
over HTTPS.

## Project structure

```
src/
├── main.js               App setup, Google Maps plugin, routes
├── App.vue               Root component
└── components/
    └── Index.vue         Map, place search, markers and bucket list
```
