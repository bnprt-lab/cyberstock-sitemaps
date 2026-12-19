#!/bin/zsh
# Refresh the mirror from cyberstock.lol and push (run after each production deploy).
cd "$(dirname "$0")"
for f in sitemap.xml sitemap-pages.xml sitemap-blog.xml; do
  curl -fsS "https://cyberstock.lol/$f" -o "$f.new" && grep -q "<urlset" "$f.new" && mv "$f.new" "$f"
done
git add sitemap*.xml
git diff --cached --quiet && { echo "no change"; exit 0; }
git -c user.name="cyberstock-bot" -c user.email="support@cyberstock.lol" commit -q -m "sync sitemaps $(date -u +%F)" && git push -q origin main && echo pushed
