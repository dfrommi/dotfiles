# Application configuration

This is the `~/.config` folder containing application customixzation files, tracked in Git.

Below a non-exhaustve list of tools and configs.

## Fish

The preferred shell with config at `./fish`

Uses a custom package mannager to split bigger config blocks into self-contained packaget.
Located at `./fish/krill/`

## Neovim

Editor of choice. See `./nvim/` for config.
Read `./nvim/AGENTS.md` before config modifications.

## Rex Terminal multiplexer

Use the `rex` skill for  configuration and opertation of the Rex terminal multiplexer.
See `./rex/` for config.

## Hammerspoon

Tool for powerful automation of macOS in Lua.
Use the `hc.ipc` module to communicate with the running application, for verification, exploration, and reload.

Directories:

- Config: `./hammerspoon/`
- Core LUA Lib: `./hammerspoon/Spoons/EmmyLua.spoon/`
