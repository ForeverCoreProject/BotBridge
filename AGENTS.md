# AGENTS.md — BotBridge

The ForeverBots bot bridge (Python 3, standard library only) as its own repository and image. The cross-tree
agreements in `~/Developer/github.com/blairham/AGENTS.md` apply; this file adds what is specific to this repository.

- **Standard library only.** The image is `python:3.12-slim` with no `pip install`; keep it that way.
- The file protocol with the worldserver (the bridge folder, `Playerbot.Bridge.*`) is defined by ForeverBots'
  `BOT_BRIDGE.md`. A change to the protocol is a change to both repositories.
- `tini` is PID 1 in the image because python as PID 1 ignores SIGTERM; don't drop it.
- CI compiles the scripts, runs `--help`, and builds and starts the image. Push and read CI.

## Release

- **Releasing is release-please's.** Every push to `main` updates one standing pull request, `chore(main): release
  X.Y.Z`, with the bump and the CHANGELOG.md section worked out from the Conventional Commit subjects since the last
  release. **Merging it is the release, and only the maintainer merges it**: release-please tags `vX.Y.Z` and creates
  the GitHub release with those notes, and `image.yml` builds and pushes
  `ghcr.io/forevercoreproject/forever-bot-bridge:vX.Y.Z` (linux/arm64 and linux/amd64, public). **The bridge has its
  own versions**: a site pins `forever-bot-bridge` per realm by this repository's release, apart from the world
  servers' ForeverCore releases. The first release is `v1.0.0` (`release-as`, removed once it is out): the image's
  `v0.1.x` tags are ForeverCore's own releases from when ForeverCore built this image at its pin, and `image.yml`
  refuses any tag below 1.0.0, so they are never overwritten. To build a release's image again, run `image.yml` by
  hand with its tag. The history before release-please was set up (`bootstrap-sha`) is not in any changelog.
- **PR titles are Conventional Commits** (`pr-title.yml` checks them): `feat(scope): …` is a minor bump while below
  1.0, `fix: …` a patch, `feat!: …` breaking; `docs`/`ci`/`build`/`refactor`/`test`/`chore`/`style` are left out of the
  changelog. The squash commit takes the PR title. A commit that reached `main` with another subject can be named for
  release-please by a `BEGIN_COMMIT_OVERRIDE` … `END_COMMIT_OVERRIDE` block in its merged PR's body (messages
  separated by a blank line; never write the opening marker anywhere else in a body).
- Release-please runs as the organization's release GitHub App: `RELEASE_APP_CLIENT_ID` (variable) and
  `RELEASE_APP_PRIVATE_KEY` (secret), both organization-wide, so its pull request triggers the checks.
