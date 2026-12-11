# anthonybruno.dev
Personal website hosted at anthonybruno.dev. Built with
[hyde](https://github.com/AussieGuy0/hyde), a Jekyll-compatible site generator.

## Running locally

### Pre-reqs
`mise install` sets up the versions in `mise.toml` with
[mise](https://mise.jdx.dev). Otherwise:

- [Zig](https://ziglang.org/download/) 0.17.1 (hyde itself is pinned in
  `build.zig.zon` and built automatically)
- Go 1.25, for the Goodreads and Strava scripts

### Commands

## Build and serve site
`mise run serve` (http://localhost:4000, reloads pages on changes), or
`mise run build` to only build into `_site/`. `mise run check` fails if any internal
link is broken (CI runs it too).

To update hyde: `zig fetch --save git+https://github.com/AussieGuy0/hyde`

## Pull read books from Goodreads
`mise run fetch_goodreads`

## Run everything
`mise run all`

