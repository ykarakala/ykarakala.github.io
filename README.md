# Yugandhar Reddy — Portfolio Website

Personal portfolio website for Yugandhar Reddy, Head of Engineering at AWS Aurora MySQL.

## Live Site

Open `index.html` with a browser or use Live Server in VS Code.

## Files

- `index.html` — Main portfolio page (About, Experience, Launches, Skills, Contact)
- `styles.css` — Design system (light/dark theme support)
- `ykreddy.jpg` — Profile photo
- `banner.png` — Link-preview image (Open Graph / Twitter card)
- `resume.html` — Resume, viewable in a browser. Source of truth for `YUGANDHAR REDDYW.pdf`
- `profile.html` — Career timeline, viewable in a browser. Source of truth for `KYR_timeline_profile.pdf`
- `YUGANDHAR REDDYW.pdf`, `KYR_timeline_profile.pdf` — Downloadable PDFs generated from the HTML files. Don't edit them directly
- `build-pdfs.sh` — Regenerates both PDFs from the HTML files
- `profile-icons.png` — Icon row used by `profile.html`
- `fonts/` — Carlito (OFL license), used by `profile.html` in browsers without Calibri

## Updating the resume or profile

1. Edit `resume.html` or `profile.html`. Never edit the PDFs.
2. Run `./build-pdfs.sh`. It needs Google Chrome and Microsoft Word, whose bundled Century Gothic and Calibri fonts it uses.
3. The script fails if the resume runs past 2 pages or the profile past 1 page. If it does, shorten the text and rerun.
4. Commit the HTML and the regenerated PDF together.

## Features

- Light/dark mode toggle in the nav bar
- Aurora-themed color palette
- Responsive design
- Embedded YouTube videos for featured launches
- Resume and profile as web pages and downloadable PDFs

## Deployment

Static site — deploy to GitHub Pages, S3, or any static hosting.
