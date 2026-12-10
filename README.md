# anthonybruno.dev
Personal website hosted at anthonybruno.dev. Built with
[hyde](https://github.com/AussieGuy0/hyde), a Jekyll-compatible site generator.

## Running locally

### Pre-reqs
- [Zig](https://ziglang.org/download/) 0.17.1 (hyde itself is pinned in
  `build.zig.zon` and built automatically)
- Go (1.13+)

### Commands

## Build and serve site
`make serve` (http://localhost:4000, reloads pages on changes), or
`make build` to only build into `_site/`.

To update hyde: `zig fetch --save git+https://github.com/AussieGuy0/hyde`

## Pull read books from Goodreads
`make fetch_goodreads`

## Run everything
`make all`

