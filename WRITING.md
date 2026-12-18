# Publishing a weekly post

Each post is one Markdown file in `_posts/`. When you push it, GitHub Pages turns it into a page at
`yanakim.com/log/<name>/` and the matching tower floor lights up and links to it automatically.

## Each week

1. **Draft in Google Docs** as usual.
2. **Get Markdown out of the Doc**, either way works:
   - *File → Download → Markdown (.md)*, or
   - *Tools → Preferences → turn on "Enable Markdown"*, then select all and *Edit → Copy as Markdown*.
3. **Create the post file** in `_posts/`, named `YYYY-MM-DD-short-name.md`, e.g.
   `_posts/2026-12-20-why-im-learning-to-code.md`. The date is the publish date; the short name
   becomes the URL (`yanakim.com/log/why-im-learning-to-code/`).
   Start from `_templates/week-template.md` — copy it, then paste your Markdown under the header.
4. **Fill in the header** at the top of the file:
   ```yaml
   ---
   layout: post
   title: "Why I'm learning to code"
   week: 1          # 1–22: which tower floor this post belongs to
   # status: light  # optional: a lighter week draws a thinner floor
   ---
   ```
5. **Images:** put them in `assets/log/week-01/` (etc.) and reference them as
   `![what the image shows](/assets/log/week-01/name.png)`.
   Google Docs' Markdown download packs images into the file as huge blocks of text — delete those
   and use image files instead.
6. **Commit and push.** The post is live in about a minute.

## Drafts

Files in `_drafts/` are never published. Keep work-in-progress there (no date in the name needed),
and move it into `_posts/` with a dated name when it's ready.

## Previewing locally

From the repo folder in Terminal:

```bash
./preview.sh            # or: ./preview.sh --drafts   to also show posts in _drafts/
```

then open http://localhost:4000/tower.html. The page reloads itself when you save a file.
Ctrl+C stops it. (`python3 -m http.server` still works for the portfolio and tower, but can't show posts.)

One-time setup on a new computer. GitHub Pages' Jekyll needs Ruby 3.x (not the Mac's built-in 2.6,
and not Ruby 4 yet):

```bash
brew install ruby@3.4
export PATH="/opt/homebrew/opt/ruby@3.4/bin:$PATH"
# if a gem fails with "'iostream' file not found", run this first, then retry:
#   export SDKROOT=$(xcrun --show-sdk-path) CPLUS_INCLUDE_PATH=$(xcrun --show-sdk-path)/usr/include/c++/v1
bundle config set --local path vendor/bundle
bundle install
```

## Linking a post hosted somewhere else

Add it by hand in the `#state` block in `tower.html` (instructions are in the comment above it).
Hand-written entries take priority over posts for the same week.
