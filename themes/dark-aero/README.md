# LainOS Dark Aero

A dark, glossy Vista-inspired theme for YASB 2.x and Rainmeter 4.5. The original main branch is unchanged.

## Components
- YASB CSS overlay (keep existing widgets and shortcuts).
- Wallpaper-derived accent colors via a local PowerShell script, no polling service.
- Two original procedural wallpapers (Midnight and DeepSea), generated locally at display resolution, minimum 1920x1080.
- Rainmeter System gadget: clock, date, CPU and RAM. No third-party plugins.
- Gaming mode script unloads only the LainOS gadget, not other Rainmeter skins.

## Manual setup
1. Back up the existing YASB styles.css and config.yaml, wallpaper path, and Windows transparency setting.
2. Copy the scripts into `%USERPROFILE%\Projects\LainOS-DarkAero` (create the folder first).
3. Run New-DarkAeroWallpaper.ps1 once. It generates two PNGs in Pictures\Wallpapers and applies Midnight. It saves the previous wallpaper path. Do not rerun it before preserving that file.
4. Run Sync-WallpaperAccent.ps1; it writes dark-aero-colors.css in the existing YASB config folder.
5. Add `@import "dark-aero-colors.css";` near the top of styles.css, then append dark-aero.css at the end. Remove older Dark Aero overlays before reapplying.
6. Add the following under the existing wallpaper widget options (preserve other options):
   ```yaml
   run_after:
     - 'powershell.exe -NoProfile -WindowStyle Hidden -File "C:\Users\YOURNAME\Projects\LainOS-DarkAero\Sync-WallpaperAccent.ps1"'
   ```
   Replace YOURNAME with your actual profile folder. Do not change execution policy.
7. Reload YASB with yasbc reload. The accent hook is designed for wallpaper changes made through YASB, not arbitrary Windows settings changes.
8. Install Rainmeter from the official publisher, optionally via `winget install --id Rainmeter.Rainmeter -e`. Copy the provided Rainmeter LainOS folder to your Rainmeter Skins folder. Refresh Rainmeter, load LainOS\DarkAero\System.ini and position it as desired.
9. Use Gaming-Mode.ps1 -Mode On to unload the gadget, and -Mode Off to load it again.

## Rollback
Restore your original YASB styles/config files, previous wallpaper and transparency setting, deactivate the LainOS Rainmeter skin, and reload YASB. Do not remove other personal skins or wallpapers.

## Sources
- Design inspiration: https://cari.institute/aesthetics/frutiger-aero
- YASB: https://docs.yasb.dev/latest/widgets/wallpapers
- Rainmeter: https://www.rainmeter.net/
- Rainmeter skin documentation: https://docs.rainmeter.net/manual/
- Wallpaper graphics and skin code are original to this theme. No third-party images are bundled.
- DWMBlurGlass and Windhawk are not included or enabled.

## Verification
Initial smoke test performed on Windows 11 build 22621, YASB 2.0.9, Rainmeter 4.5.28. The original YASB functionality is preserved. Visual layout, wallpaper-gallery hook end-to-end, and in-game performance still require verification.
