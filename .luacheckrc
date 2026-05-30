-- Luacheck config for the Train Upgrader Factorio mod.
std = "lua53"
max_line_length = false
-- The mod defines global functions/tables (init_tu, scan_stop, carriage_inventories,
-- etc.) and uses them across files, so treat top-level definitions as known globals.
allow_defined = true

-- Engine globals the mod is expected to mutate (data stage table + mod state tables).
globals = { "data", "storage", "global" }

-- Factorio runtime / data-stage globals provided by the engine (read-only references).
read_globals = {
  "defines", "script", "game", "prototypes",
  "remote", "mods", "settings", "rendering", "commands", "rcon",
  "util", "table_size", "log", "serpent", "localised_print",
}

-- Quiet down stylistic-only diagnostics that are not real bugs:
--   212/213 unused argument/loop var, 542 empty if branch,
--   611/612/614 whitespace, 631 line length.
ignore = { "212", "213", "542", "611", "612", "614", "631" }
