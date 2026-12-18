#!/bin/zsh
# Preview the whole site (portfolio, tower, and blog posts) at http://localhost:4000
# Usage:  ./preview.sh          (add --drafts to also show posts in _drafts/)
# First time only: brew install ruby@3.4 && bundle install   (see WRITING.md)
cd "$(dirname "$0")"
export PATH="/opt/homebrew/opt/ruby@3.4/bin:$PATH"
export LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8
echo "Open http://localhost:4000/tower.html  (Ctrl+C to stop)"
exec bundle exec jekyll serve --livereload "$@"
