# Final validation — Dark Aero

- Existing Gray7 style, OpenGlass, ExplorerBlurMica, Open-Shell and YASB remained active.
- Six known-folder description icon paths were changed and read back successfully: Desktop, Downloads, Documents, Pictures, Music, Videos. Original values are backed up with a restoration script. Protected CLSID namespace values denied writes and were left untouched; visual refresh of all sidebar icons is not confirmed.
- Idle CPU sample (3 seconds, normalized across logical CPUs): DWM 0.09%, YASB 0.52%, Explorer processes, OpenGlassHost and Open-Shell each rounded to 0%. Working sets: DWM 101.7 MB, YASB 176.3 MB, Explorer 281.8 and 172.5 MB, host 9.8 MB, Open-Shell 14 MB. This is not a game benchmark or a measurement of incremental overhead.
- Remaining limitations: lock-screen API refused customization, WinRE disabled, protected system icons not patched, no LoL FPS test. No permissions changed and no Vanguard or game files modified.
