# SecretHub (fork)

Three game scripts sharing one UI core, all pulled live from your own git.

## Layout

```
secrethub-fork/
├── loader.lua            one link for users; routes by PlaceId
├── manifest.json         version numbers per module
├── core/
│   ├── library.lua       the UI library (rethemed)   [placeholder]
│   ├── engine.lua        the engine                  [placeholder]
│   └── theme.lua         ONE shared theme table      [ready]
└── games/
    ├── steal-an-egg.lua  game logic (your saeout)     [placeholder]
    ├── game-two.lua       [placeholder]
    └── game-three.lua     [placeholder]
```

## How it loads

```
user runs loader  →  loader reads PlaceId  →  games/<that game>.lua
                                                   │
                                                   ▼
                                           core/library.lua  →  core/engine.lua
                                                   │
                                                   ▼
                                           core/theme.lua (colors/fonts)
```

A theme change in `core/theme.lua` restyles all three games at once.

## Making it call YOUR repo instead of the original author's

Right now the real scripts still point at `tienkhanh1`'s GitHub. There are
**three** author URLs to repoint (everything else is Roblox's own API and is fine):

| # | File (original line) | Change to |
|---|----------------------|-----------|
| 1 | `games/steal-an-egg.lua` (~L32) | `<RAW_BASE>/core/library.lua` |
| 2 | `core/library.lua` (~L12421, `U0`) | `<RAW_BASE>/core/engine.lua` |
| 3 | `games/steal-an-egg.lua` (~L24788, inside the queueonteleport string) | your loader URL, or delete the auto-load feature |

Set `RAW_BASE` once in `loader.lua`.

Cosmetic author references (optional): the `discord.gg/...` invite and the
`media.discordapp.net` logo image.

## The handshake (don't break it)

`library → engine` is gated by fixed magic numbers and a 45-char key:
`0x43534833` out, `0x51C71AA` back; key hash `n=4128922676, n2=842727784`.
Keep `library.lua`, `engine.lua` and the key in the game script consistent, or
the `assert()` checks fail. Verified working with the current `develop/` copies.

## Where the look lives (for retheming)

Colors are hardcoded in the library; `core/theme.lua` collects the starting
values. Key spots to repoint at `Theme.*`:

- `ACCENT_GRADIENT` (lib ~L2756), `CHEVRON_COLOR` (~L2778) — the greens
- `addRedGradient` / `createRebirthStyleButton` (~L2605) — the reds
- `normalTextFont` / `italicTextFont` (~L2487) — the font
- engine search bar (`secret-engine.lua` ~L292) — clear-button red + black/white

## Private repo?

A distributed loader can't safely read a private repo. `game:HttpGet` can't send
auth headers; an executor's `request` can, but that means shipping a GitHub token
inside a script users can dump — they'd get your token and repo. Don't.

If you need the code private, keep a small **public** loader and put a **backend**
in front of the real payload: the loader sends a user key to your server, the
server (holding the token / the code) checks the key and returns the script. The
secret never reaches the client. A private repo alone protects nothing once a
token is in a client script.

## Caching

`raw.githubusercontent.com` is CDN-cached ~5 min. `loader.lua` adds `?v=<time>`
to force-fetch the newest push. For cleaner control, switch `RAW_BASE` to
jsDelivr (`cdn.jsdelivr.net/gh/<user>/<repo>@latest`) and drop the `?v=`.

## Known gaps

The `develop/` engine stubs out `Notify`, `Finalize`,
`SetNotificationsEnabled`, `AreNotificationsEnabled`. Until you implement them,
notifications, saved configs, the Quick Bar and keybinds won't work.
Tabs, toggles, sliders, dropdowns and search do work.
