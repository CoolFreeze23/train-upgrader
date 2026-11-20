# Train Upgrader

Easily automate the replacement of large numbers of active locomotives and wagons in your rail system. Useful in combination with mods that add multiple tiers of locomotives or wagons (Bob's, Krastorio 2, Space Exploration trains, Electric Trains, etc.).

This repository contains a **Factorio 2.1 / Space Age** port of the original [Train Upgrader](https://mods.factorio.com/mod/train-upgrader) mod by **Anachrony**, which targeted Factorio 1.1.

## How it works

Set up a dedicated train stop anywhere on your rail network and place a **Train Upgrader supplier** chest and a **Train Upgrader receiver** chest next to it (within 2 tiles). Put the new locomotive/wagon types (and optionally a new fuel) in the supplier chest. The station gradually summons your automatic trains a few at a time, swaps their old rolling stock for the new type while they're stopped, and sends them back on their way.

Preserved across the swap:

- Train **schedule**, **interrupts**, and **train-group** membership
- Cargo, fluid, and ammo (filtered slots are rescaled proportionally to the new inventory size)
- Fuel and burnt-result contents (optionally replaced if a new fuel is supplied)
- Equipment grids and their contents
- Item **quality** (cargo, fuel, equipment, and the swapped-in rolling stock)

> Tip: give the upgrader stop a **unique name** that isn't shared with your operational stations.

## Installation

1. Download `train-upgrader_x.y.z.zip` from the [Releases](../../releases) page.
2. Drop it into your Factorio `mods` folder:
   - Windows: `%APPDATA%\Factorio\mods`
   - Linux: `~/.factorio/mods`
   - macOS: `~/Library/Application Support/factorio/mods`
3. Enable **Train Upgrader** in the in-game mod list and restart.

## Compatibility

- Requires Factorio `>= 2.1`.
- Works with train-manager mods such as **LTN** — use a plain train stop for the upgrader station.
- Optional integration with **nullius**, **LogisticTrainNetwork**, and **PickerDollies**.
- Rolling stock must be size-compatible to be swapped (same carriage type and matching collision/selection box).

## Why not the vanilla upgrade planner?

The Factorio engine does not support upgrading rolling stock via the upgrade planner or construction robots (`next_upgrade` is forbidden on rolling stock and the engine will crash if it tries). This mod is the workaround: it routes trains to a station and swaps the stock by script while preserving everything.

## Development

The mod source lives in [`train-upgrader/`](train-upgrader/). Lint with [luacheck](https://github.com/mpeterv/luacheck) using the included `.luacheckrc`:

```sh
luacheck train-upgrader/scripts train-upgrader/prototypes train-upgrader/*.lua
```

## License

[MIT No Attribution (MIT-0)](train-upgrader/license_MIT0.txt), matching the original mod.

## Credits

- Original mod and design: **Anachrony**
- Factorio 2.0 / 2.1 / Space Age port: this repository
