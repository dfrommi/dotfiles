# Application configuration

This is the `~/.config` folder containing application customixzation files, tracked in Git.

Below a non-exhaustve list of tools and configs.

## Fish

The preferred shell with config at `./fish`

Uses a custom package mannager to split bigger config blocks into self-contained packaget.
Located at `./fish/krill/`

## Neovim

Editor of choice. See `./nvim/` for config.

## Herdr GUI

Herdr is the terminal multiplexer of choice, highly customizable.

Split in two applications:

- GUI: `./headr-app/`
- Core: `./herdr-core/`

Read `./headr-app/AGENTS.md` before working on it.

## Hammerspoon

Tool for powerful automation of macOS.
At its core, Hammerspoon is just a bridge between the operating system and a Lua scripting engine.
What gives Hammerspoon its power is a set of extensions that expose specific pieces of system functionality, to the user.

Directories:

- Config: `./hammerspoon/`
- Core LUA Lib: `./hammerspoon/Spoons/EmmyLua.spoon/`
