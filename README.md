# Zenthra UI

Standalone, modular Luau UI library for Roblox built with `--!strict` typing, `snake_case` internals, zero-overhead service caching (`cloneref`), dual `snake_case` + PascalCase public API compatibility, persistent JSON configs, Lucide icon sprites, floating keybind list, customizable themes, and static/GIF/video sprite-sheet background media.

## Quick Load

```lua
local zenthra = loadstring(game:HttpGet("https://raw.githubusercontent.com/eltxqqs/zenthra-lib/main/dist/zenthra.luau"))()
```

## Quickstart

### Modern `snake_case` API

```lua
local zenthra = loadstring(game:HttpGet("https://raw.githubusercontent.com/eltxqqs/zenthra-lib/main/dist/zenthra.luau"))()

local win = zenthra.window({
	title = "My Hub",
	subtitle = "v1.0",
	toggle_key = Enum.KeyCode.RightShift,
	config_folder = "MyHub",
	config_name = "default",
	cleanup_key = "__MyHubCleanup",
	on_destroy = function()
	end,
})

local combat = win:tab({ title = "Combat", icon = "crosshair" })

local aimbot = combat:module({
	title = "Aimbot",
	description = "Target assistance",
	side = "left",
	flag = "aimbot_enabled",
	default = false,
	keybind = true,
	notify = true,
	callback = function(enabled)
	end,
})

aimbot:slider({
	title = "Field of view",
	flag = "aimbot_fov",
	min = 30,
	max = 400,
	default = 120,
	decimals = 0,
	suffix = "px",
	callback = function(value) end,
})

aimbot:dropdown({
	title = "Hitbox",
	flag = "aimbot_part",
	options = { "Head", "HumanoidRootPart", "UpperTorso" },
	default = "Head",
	callback = function(part) end,
})

aimbot:colorpicker({
	title = "FOV Color",
	flag = "aimbot_fov_color",
	default = Color3.fromRGB(246, 246, 249),
	callback = function(color) end,
})

zenthra.notify({
	title = "My Hub",
	text = "Loaded successfully.",
	type = "success",
	duration = 3,
})
```

### Backwards-Compatible `PascalCase` API

```lua
local Zenthra = loadstring(game:HttpGet("https://raw.githubusercontent.com/eltxqqs/zenthra-lib/main/dist/zenthra.luau"))()

local Window = Zenthra:CreateWindow({
	Title = "My Hub",
	Subtitle = "v1.0",
	ToggleKey = Enum.KeyCode.RightShift,
	ConfigFolder = "MyHub",
	ConfigName = "config",
	CleanupKey = "__MyHubCleanup",
	OnDestroy = function()
	end,
})

local MainTab = Window:Tab({ Name = "Main", Icon = "sparkles" })
local Card = MainTab:CreateModule({
	Name = "Utilities",
	Description = "General helpers",
	Side = "Left",
	Toggleable = false,
})

Card:Toggle({ Name = "Auto Sprint", Flag = "auto_sprint", Default = false, Callback = function(v) end })
Card:Keybind({ Name = "Quick Action", Flag = "quick_action", Default = Enum.KeyCode.F, Callback = function() end })
Card:Input({ Name = "Webhook", Flag = "webhook_url", Placeholder = "https://..." })
Card:Divider()
Card:Paragraph({ Title = "Status", Text = "Ready." })
Card:Button({ Name = "Save Config", Callback = function() Zenthra:SaveConfig() end })
```

## Project Structure

```text
zenthra-lib/
|-- dist/
|   \-- zenthra.luau              - Single-file --!strict bundle for loadstring
\-- src/
    |-- init.luau                 - Public entrypoint and dual-case API surface
    |-- types/
    |   \-- zenthra_types.luau    - Shared --!strict Luau type definitions
    |-- assets/
    |   \-- assets.luau           - Built-in Lucide icon IDs, fonts, and UI textures
    |-- core/
    |   |-- runtime.luau          - Single-pass cloneref services, constructors, executor cache
    |   |-- state.luau            - Singleton __core bus and __zenthra state tables
    |   |-- env.luau              - Safe GUI parenting, registry tracking, display order guards
    |   |-- icons.luau            - Lucide spritesheet resolver and alias map
    |   |-- util.luau             - Instance creation, tweens, layout helpers, key formatting
    |   |-- theme.luau            - Live reactive theme bindings and accent derivation
    |   |-- config.luau           - JSON config store, profiles, autoload, Base64 share codes, clipboard
    |   |-- notify.luau           - Stacked corner toast notification system
    |   \-- binds.luau            - Shared keybind registry, inline chips, and notify bells
    |-- components/
    |   |-- option_root.luau      - Standard component row host
    |   |-- toggle.luau           - Animated toggle switch with optional keybind/bell
    |   |-- slider.luau           - Precision drag slider with suffix/decimals
    |   |-- dropdown.luau         - Single and multi-select animated dropdown
    |   |-- keybind.luau          - Standalone keybind row
    |   |-- input.luau            - Single-line text input box
    |   |-- button.luau           - Press-animated action button
    |   |-- colorpicker.luau      - HSV gradient picker with hex/RGB and rainbow mode
    |   \-- display.luau          - Paragraph and Divider display elements
    |-- layout/
    |   |-- module_card.luau      - Collapsible/toggleable module card container
    |   |-- page.luau             - Two-column scrolling page layout
    |   \-- tab.luau              - Animated sidebar tab button and sliding indicator
    |-- media/
    |   \-- media_manager.luau    - Static, GIF, and sprite-sheet background media manager
    \-- window/
        |-- config_tab.luau       - Built-in Configs tab (profiles, autoload, share & clipboard)
        \-- window.luau           - Window chrome, scaling, drag, mouse unlock, keybind HUD, Gui tab
```

## API Summary

Every library, window, tab, module, and component method accepts both `snake_case` and `PascalCase` names as well as `snake_case` and `PascalCase` config keys. Library methods support both dot (`.`) and colon (`:`) invocation.

### Library (`zenthra`)

| Method (`snake_case` / `PascalCase`) | Description |
| --- | --- |
| `window(config)` / `Window(config)` / `create_window(config)` / `CreateWindow(config)` | Opens a new window with built-in `Configs` and `Gui` tabs and returns `window_api`. |
| `notify(options, text?)` / `Notify(options, text?)` | Pushes a corner toast notification. Accepts a table or `(title, text)`. |
| `set_theme(overrides)` / `SetTheme(overrides)` | Applies partial or full `Color3` palette overrides live across all bound elements. |
| `set_accent(color)` / `SetAccent(color)` | Sets the primary accent color and automatically derives `accent_soft`. |
| `reset_theme()` / `ResetTheme()` | Restores the default dark theme palette. |
| `set_notify_position(corner)` / `SetNotifyPosition(corner)` | Moves toast stack to `"Right Bottom"`, `"Right Top"`, `"Left Bottom"`, or `"Left Top"`. |
| `get_notify_position()` / `GetNotifyPosition()` | Returns the active toast corner name. |
| `on_binds_changed(listener)` / `OnBindsChanged(listener)` | Registers a listener invoked whenever keybinds are added, changed, or cleared. |
| `save_config()` / `SaveConfig()` | Immediately flushes `zenthra.flags` to the active config JSON file. |
| `list_configs()` / `ListConfigs()` | Lists saved local config profile names (`{ "None", ... }`) under `<config_folder>/configs`. |
| `save_config_profile(name)` / `SaveConfigProfile(name)` | Saves a snapshot of current flags to `<config_folder>/configs/<name>.json`. |
| `load_config_profile(name)` / `LoadConfigProfile(name)` | Loads a saved profile and applies every flag live to modules, controls, theme, and binds. |
| `delete_config_profile(name)` / `DeleteConfigProfile(name)` | Deletes `<config_folder>/configs/<name>.json` and clears auto-load if it matched. |
| `get_autoload_config()` / `GetAutoloadConfig()` | Returns the active auto-load profile name or `"None"`. |
| `set_autoload_config(name?)` / `SetAutoloadConfig(name?)` | Sets (or clears when `nil`/`"None"`) the auto-load profile stored in `_autoload.txt`. |
| `export_config(format?)` / `ExportConfig(format?)` | Serializes current flags to `"ZENTHRA_CFG:<base64>"` (default) or `"Raw JSON"`. |
| `import_config(code_or_json)` / `ImportConfig(code_or_json)` | Parses a `ZENTHRA_CFG:` share code, raw Base64, or raw JSON string and applies it live. |
| `apply_config(payload, save_after?)` / `ApplyConfig(payload, save_after?)` | Decodes a config table and applies all values live to controls, modules, rainbow states, and keybinds. |
| `get_flag(flag)` / `GetFlag(flag)` | Reads the current value of `flag` from `zenthra.flags`. |
| `init()` / `Init()` | Returns the library handle (compatibility no-op; services are cached on load). |

Shared tables exposed in both cases: `flags`/`Flags`, `options`/`Options`, `windows`/`Windows`, `theme`/`Theme`, `binds`/`Binds`, `assets`/`Assets`, `icons`/`Icons`, `media`/`Media`, `notify_positions`/`NotifyPositions`, `media_folder`/`MediaFolder`, `sheet_api_url`/`SheetApiUrl`, `is_mobile`/`IsMobile`, `version`/`Version`.

### Window

**Config options:** `title`/`Title`/`name`/`Name`, `subtitle`/`Subtitle`/`SubTitle`, `toggle_key`/`ToggleKey`, `accent`/`Accent`, `theme`/`Theme`, `icon`/`Icon`, `config_folder`/`ConfigFolder` (pass `false` to disable saving), `config_name`/`ConfigName`, `config_tab`/`ConfigTab` (pass `false` to hide the built-in `Configs` tab), `media_folder`/`MediaFolder`, `sheet_api_url`/`SheetApiUrl`, `cleanup_key`/`CleanupKey`, `on_destroy`/`OnDestroy`.

**Methods:**
- `tab(config)` / `Tab(config)` - Creates a sidebar tab and two-column page.
- `notify(options, text?)` / `Notify(options, text?)` - Forwards to `zenthra.notify`.
- `toggle()` / `Toggle()` - Toggles minimized state or hides the window when `zenthra_hide_minimized` is enabled.
- `set_visible(state)` / `SetVisible(state)` - Shows or hides the window with scale and fade animation.
- `destroy()` / `Destroy()` - Unbinds input/mouse hooks, runs `on_destroy` and `cleanup_key`, stops media, saves config, and destroys all GUIs.
- `load()` / `Load()` / `load_config()` / `LoadConfig()` - Replays saved flags onto mounted controls and modules, then invokes `on_config_loaded`.
- `refresh_configs(select_name?)` / `RefreshConfigs(select_name?)` - Refreshes the built-in `Configs` tab profile dropdown and auto-load label.
- `compact_pill_active()` / `CompactPillActive()` - Returns whether the window is minimized in compact pill mode.
- `refresh_minimized()` / `RefreshMinimized()` - Recomputes minimized width/chrome after toggling compact mode.

### Standalone Lifecycle (`CleanupKey` & `OnDestroy`)

Zenthra UI contains no game-specific globals. Consumer scripts integrate custom teardown cleanly in two ways:

1. **`on_destroy` / `OnDestroy` callback:** Pass in window config or assign after creation (`win.on_destroy = cleanup_fn` or `win.OnDestroy = cleanup_fn`). Invoked safely via `pcall` on `win:destroy()` or re-execution teardown.
2. **`cleanup_key` / `CleanupKey` string:** Pass an optional global key name (e.g., `"__MyHubCleanup"`). On `win:destroy()`, Zenthra looks up that key in `getgenv()` and `_G`, clears it first to prevent re-entrancy, and invokes it safely via `pcall`.

### Tab & Module

- **Tab:** `select(instant?)` / `Select`, `sync_indicator(animate?)` / `SyncIndicator`, `module(config)` / `Module` / `create_module(config)` / `CreateModule`.
- **Module:** `toggle` / `Toggle`, `slider` / `Slider`, `dropdown` / `Dropdown`, `keybind` / `Keybind`, `input` / `Input`, `button` / `Button`, `colorpicker` / `Colorpicker`, `paragraph` / `Paragraph`, `divider` / `Divider`, `label` / `Label`, `set_enabled` / `SetEnabled`, `set_expanded` / `SetExpanded`, `resize` / `Resize`, `get` / `Get`.

### Components & Controllers

All interactive components return a controller supporting `get()` / `Get()`, `set(value, skip_callback?, instant?)` / `Set(...)`, and synced `value` / `Value` fields:
- **Toggle:** boolean state, optional inline `keybind` and `notify` bell.
- **Slider:** numeric range (`min`, `max`, `decimals`, `suffix`), drag-safe against window movement.
- **Dropdown:** single or `multi` selection, `max_visible`, dynamic `set_options(list)` / `SetOptions(list)`.
- **Keybind:** keyboard/mouse binding with live listening and `changed` callback.
- **Input:** text field with `placeholder` and optional `clear_on_enter`.
- **Button:** clickable row with press animation and `callback`.
- **Colorpicker:** HSV square + hue slider + hex/RGB inputs + `set_rainbow(state)` / `SetRainbow(state)`.
- **Paragraph & Divider:** rich-text info blocks and horizontal separators.

### Built-in `Configs` Tab & Profile System

Every window automatically includes a pinned `Configs` tab (above `Gui`; disable with `ConfigTab = false`) backed by `<config_folder>/configs/*.json` and `<config_folder>/configs/_autoload.txt`:
- **Config Profiles (Left):** `Config Name` input (`cfg_new_name`), `Saved Configs` dropdown (`cfg_selected_profile`), `Auto-Load Profile` status paragraph, **Create / Save Config**, **Load Selected Config**, **Overwrite Selected Config**, **Delete Selected Config** (two-click 5-second confirmation), **Set Selected as Auto-Load**, and **Refresh Config List**.
- **Share & Clipboard (Right):** `Export Format` dropdown (`cfg_export_format`: `"Share Code (ZENTHRA_CFG)"` or `"Raw JSON"`), **Export Config to Clipboard**, `Config Code / JSON` input (`cfg_import_code`), **Import from Code Box**, and **Import from Clipboard**.
- **Live Apply & Auto-Load:** Loading or importing a config decodes `Color3` and `EnumItem` values, updates live modules, controls, colorpicker rainbow modes, inline keybinds/bells, and theme colors, and persists to the active `<config_folder>/<config_name>.json`. Transient UI flags (`cfg_new_name`, `cfg_selected_profile`, `cfg_import_code`, `cfg_export_format`) are excluded from snapshots and exports. Degrades cleanly with zero errors when `ConfigFolder = false` or executor filesystem/clipboard APIs are unavailable.

### Built-in `Gui` Tab Flags

Every window automatically includes a pinned `Gui` tab exposing 17 persisted flags (stored under `config_folder`):
- Interface: `zenthra_hide_minimized`, `zenthra_start_minimized`, `zenthra_compact_minimized`, `zenthra_keybind_list`, `zenthra_toggle_key` (plus an **Unload UI** button calling `win:destroy()`).
- Notifications: `zenthra_notify_position` (plus preview actions).
- Appearance: `gui_theme_background`, `gui_theme_surface`, `gui_theme_accent`, `gui_theme_border`, `gui_theme_text`, `gui_theme_subtext`, `gui_module_transparency` (plus **Restore default theme**).
- Background Media: `gui_background_image`, `gui_bg_image_opacity`, `gui_bg_url`, `gui_bg_save_name` (plus download, refresh, and two-click delete).

### Background Media (`zenthra.media` / `Zenthra.Media`)

- **Default Sheet API URL:** `http://prem-eu3.bot-hosting.net:20035` (configurable via `sheet_api_url` / `SheetApiUrl`, window config, or `getgenv().ZENTHRA_SHEET_API`).
- **Automatic Endpoint Failover:** `api_base_candidates()` / `ApiBaseCandidates()` resolves a deduplicated priority list (`getgenv().ZENTHRA_SHEET_API`, configured `SheetApiUrl`, `http://prem-eu3.bot-hosting.net:20035`, `http://localhost:20035`, `http://127.0.0.1:20035`, `http://prem-eu3.bot-hosting.net:20448`). When a candidate succeeds in `fetch` / `save`, it is promoted to `SheetApiUrl` / `sheet_api_url` and `getgenv().ZENTHRA_SHEET_API`.
- **Methods (dot or colon, dual-case):** `api_base` / `ApiBase`, `api_base_candidates` / `ApiBaseCandidates`, `fetch` / `Fetch`, `save` / `Save`, `list` / `List`, `delete` / `Delete`, `apply` / `Apply`, `stop` / `Stop`, `set_opacity` / `SetOpacity`, `set_paused` / `SetPaused`, `is_paused` / `IsPaused`, `show_static` / `ShowStatic`, `play_pages` / `PlayPages`.
- **Playback & Caching:** Supports direct native still downloads (`png`/`jpg`/`webp`/`bmp`), API conversion for `avif`/`heic` and multi-page animated GIF/video sprite sheets, `game:HttpGet` GET fallback when executor `request` is unavailable, selective `.cache` busting for newly saved files, session-cached asset handles (`getgenv().__ZenthraMediaApplied`), and automatic pause/resume when the window hides or shows (`Paused` / `paused`).
