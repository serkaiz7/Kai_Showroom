# Kaiser Vibe's — 3D AI Video Showroom (GitHub Pages)

Ready-to-deploy 3D interactive portfolio landing page for Prince Kaiser (`@mixedit_official`).

## Deploy to GitHub Pages in 3 Steps
1. Create a new public GitHub repository (for example `ai-video-showroom`).
2. Upload `index.html`, `.nojekyll`, and `previews/` to the root of the `main` branch.
3. Go to **Settings → Pages → Build and deployment → Source: Deploy from a branch**, select `main` / `/ (root)`, and click **Save**. Your site will be live at `https://<your-username>.github.io/<repo-name>/` within 1–2 minutes.

## Customizing Titles & Upgrading to Live 3D MP4 Previews
- Open `index.html` and edit the `SHOWROOM_VIDEOS` array near the top of the `<script>` tag to update titles, categories, or Drive IDs.
- To play real muted MP4 loops directly on the 3D screens (`THREE.VideoTexture`), place your top 12 MP4s in a local `raw_videos/` folder, run `./make_previews.sh`, upload the generated `previews/*.mp4` files, and set `previewUrl: './previews/your-clip.mp4'` on each item.
- For full-resolution audio playback without Google Drive's iframe wrapper, upload the 12 full MP4s to a free Cloudflare R2 bucket and set `fullVideoUrl` to each R2 URL.
