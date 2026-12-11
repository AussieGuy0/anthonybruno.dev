.PHONY: all fetch_goodreads fetch_strava fetch_til new_post build serve check

all: fetch_til serve

fetch_goodreads:
	- cd _scripts/goodreads && go run ./*.go

fetch_strava:
	- cd _scripts/strava && export $$(cat .env | xargs) && go run main.go strava.go jekyll.go

fetch_til:
	- cp ~/Drive/Notes/knowledge/reference/TIL/* _tils/

new_post:
	- cd _scripts && ./createPost.sh

# Builds and serves the site with hyde, pinned in build.zig.zon (needs Zig).
build:
	zig build

serve:
	zig build serve -- --livereload --config _config.yml,_config_dev.yml

# Fails if any internal link or #anchor is broken.
check:
	zig build check
