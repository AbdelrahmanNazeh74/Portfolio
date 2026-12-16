# Abdelrahman Nazeh — Portfolio (Flutter Web)

A one-page portfolio built with Flutter Web and deployed to GitHub Pages.

## Edit the content
All text is in `lib/content.dart`:
- your profile, headline and links;
- the numbers in the stats row;
- the featured project (We-Co Collab) and its screenshots;
- the store apps, other projects, jobs and skills.

Screenshots live in `assets/screens/`. Names, emails and test titles are blurred, and the status bar is cropped.

To make the **Download CV** button work, put your CV in `web/cv.pdf`. The site links to it as `cv.pdf`.

## Run locally
```
flutter pub get
flutter run -d chrome
```

## Deploy to GitHub Pages
1. Create a repo on your GitHub account.
   - If you name it `<your-username>.github.io`, the site is at `https://<your-username>.github.io/`.
   - Any other name, e.g. `portfolio`, puts it at `https://<your-username>.github.io/portfolio/`.
2. Push this folder to the repo's `main` branch:
   ```
   git init
   git add .
   git commit -m "Portfolio"
   git branch -M main
   git remote add origin https://github.com/<your-username>/<repo>.git
   git push -u origin main
   ```
3. On GitHub, open **Settings › Pages** and set **Source** to **GitHub Actions**.
4. The workflow in `.github/workflows/deploy.yml` builds and publishes the site on every push to `main`. It sets the right `--base-href` for you.
