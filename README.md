# Campus Quest 🧭✨

A playful, mobile-friendly NSUK campus exploration website prototype for Nasarawa State University, Keffi.

## Features
- Colourful, game-like responsive interface.
- Campus directory covering seven faculties and key campus landmarks.
- OpenStreetMap-powered map with place search and optional device geolocation.
- Place information cards and local "learned" progress.
- Eight-question quiz with XP points.
- Explorer levels and six unlockable badges.
- Local browser profile and progress storage using localStorage.
- GitHub Pages deployment workflow.

## Run locally
Open `index.html` in a modern browser. An internet connection is needed for Google Fonts, Leaflet, OpenStreetMap tiles and map search.

For best results, serve the folder with a local static web server, then open the displayed address.

## Deploy with GitHub Pages
1. Open the repository's **Settings → Pages**.
2. Under **Build and deployment**, choose **GitHub Actions** as the source.
3. Push to the `main` branch. The workflow in `.github/workflows/pages.yml` publishes the site.
4. The published address will appear in **Settings → Pages** after the workflow succeeds.

## Important data and GPS note
The campus directory is a starter catalogue. Exact faculty/landmark coordinates have **not** been verified on site, and historical descriptions are intentionally conservative. The application does not assign fabricated coordinates to individual campus landmarks or enable turn-by-turn directions to them. Verify coordinates on campus and replace/add history only using reliable university sources before presenting those details as confirmed.

The map search uses OpenStreetMap's public geocoding service. A map pin selected by a user or a device location is not proof of a verified campus landmark coordinate.

## Accounts and privacy
The profile and game progress are stored locally in the current browser/device. This is a prototype sign-in/profile experience, not a secure server-backed authentication system. Clearing browser data or changing devices may remove or make local progress unavailable.

## Technology
- HTML, CSS and JavaScript
- Leaflet and OpenStreetMap
- Browser Geolocation API
- localStorage
- GitHub Pages

## Project status
This is a functional web prototype. ARCore/3D augmented-reality experiences, server-backed accounts, verified campus data, official photographs, and proximity-triggered navigation are not implemented yet.


## Approximate faculty map pins

The map now includes stand-in coordinates for the seven faculty entries so the map can open around the NSUK main campus and demonstrate faculty selection. These points are estimates informed by public campus-map material and public place listings; they are **not surveyed GPS coordinates**. Confirm each point on site before using it for real turn-by-turn directions, attendance/proximity checks, or safety-critical navigation.

To publish with GitHub Pages, first open the repository's Settings → Pages and set Build and deployment → Source to GitHub Actions. Then rerun the Pages workflow from the Actions tab; subsequent pushes to `main` deploy automatically.
