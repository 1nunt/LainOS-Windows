# LainOS — Dark Aero / Obsidian Glass

## Tested base
Windows X-Lite Optimum 11, x64, Windows 11 Pro 22H2, build 22621.4317. UxTheme and DWM components are 22621.1; Explorer is 22621.3235. Exact X-Lite revision not independently confirmed.

## Applied configuration
- Gray7 2.0.2 (vaporvance/aero10) as the visual-style base, with a local theme preserving wallpaper and cursor choices. Gray7 is licensed CC BY-NC-SA 4.0.
- SecureUxTheme 4.0.0; loaded after restart.
- OpenGlass 3.1.0.4276; black glass profile, 76 opacity, reflection intensity 38, Windows 7 caption buttons; DWMBlurGlass not activated.
- ExplorerBlurMica 2.1.0, dark Acrylic, with Explorer native tabs.
- Open-Shell 4.4.198, classic two-column layout; local LainOS Obsidian derivative of built-in Smoked Glass, recoloring nine bitmap resources without changing alpha or layout. Original skin preserved.
- Nilesoft Shell 1.9.18, graphite Acrylic context menu; original config backed up.
- Dark Crystal cursor scheme, six original notification sounds, eighteen custom ICO files, and reversible user-level icon overrides.
- Classic console: Consolas, black background, subdued 16-color palette.
- YASB: piano-black glass gradients, app titles disabled, wallpaper gallery Ctrl+Alt+W retained. Vivaldi: existing Obsidian CSS overlay. Rainmeter removed; Windhawk not installed.

## Verification and limitations
The active style and loaded DWM/Explorer extensions were verified; a local window capture confirms dark glass reflections and classic caption buttons. The capture also shows residual modern and yellow navigation icons: full icon coverage is not achieved. Open-Shell custom skin selection was verified via exported XML, not visual capture. Lock-screen personalization API returned false; previous image backed up and lock-screen asset prepared. No LoL benchmark performed; Vanguard and game files not modified. Windows RE disabled; full 7TSP system DLL patch, shell replacement, and login-screen resource modification deferred. No claims of zero performance impact.

## Local rollback
Original settings, skin source, icon metadata, sound associations, console palette and glass/context configurations are backed up in the local project directory. Use supported Open-Shell XML import, OpenGlass uninstaller, ExplorerBlurMica uninstaller, and original theme to reverse components separately. Do not restore all settings blindly or patch OS DLLs without verified recovery media. Personal screenshots, wallpaper, and machine-specific registry backups are not committed here.
