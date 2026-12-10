# anthonybruno.dev
Personal website hosted at anthonybruno.dev. Uses
[Jekyll](https://jekyllrb.com).

## Running locally

### Pre-reqs
- Docker
- Go (1.13+)

### Commands

## Build and serve site
`make serve`

Or with [hyde](https://github.com/AussieGuy0/hyde), which CI uses (needs a
`hyde` binary: `zig build -Doptimize=ReleaseSafe` in a hyde checkout, then
put `zig-out/bin/hyde` on the PATH or pass `HYDE=path/to/hyde`):
`make serve_hyde`, or `make build_hyde` to only build into `_site/`.

## Pull read books from Goodreads
`make fetch_goodreads`

## Run everything
`make all`

