<img width="937" height="545" alt="mpv" src="https://github.com/user-attachments/assets/cf026f11-15e0-44b5-a454-886f27b55f1b" />

ModernZ-KDE · v2.2
A floating controller for mpv on Linux, designed for KDE Plasma.

Move your pointer toward the bottom of the video to bring up the controls. The panel shows the title, active audio language and resolution above the playback buttons. An orange timeline sits between the elapsed and total time. Move away and the panel fades after 1.5 seconds, leaving a thin progress line.
<p align="center">
  <img width="937" alt="ModernZ-KDE player preview" src="https://github.com/user-attachments/assets/cf026f11-15e0-44b5-a454-886f27b55f1b" />
</p>
Install · Controls · Customize · Restore · Credits
What changes in v2.3
- Floating controls. The translucent panel sits 20 pixels above the bottom edge and stays centered in fullscreen. Smaller windows hide secondary buttons first.
- Readable titles. The controller removes common release tags and file extensions from the display. Your files keep their original names.
- Window controls. Dolphin-style minimize, maximize and close icons stay the same size as you resize the player.
- Seek previews. Hover over the timeline to preview a local video with FFmpeg. If Thumbfast is running, it takes priority.
Install
Choose the controller alone to keep your playback settings, or install the full KDE preset for window sizing, smart track selection and keyboard shortcuts.
Controller only
Close mpv and back up any files you plan to replace. Copy these three files into your mpv configuration folder, usually ~/.config/mpv/.
Repository file	Destination inside the configuration folder
[modernz.lua](modernz.lua)	scripts/modernz.lua
[modernz.conf](modernz.conf)	script-opts/modernz.conf
[modernz-icons.ttf](modernz-icons.ttf)	fonts/modernz-icons.ttf
Set osc=no in your existing mpv.conf to disable the stock controller. Set border=no if you want the custom window buttons in windowed mode. Restart mpv.
Full KDE preset
Use a recent mpv build with Lua support, Bash and Noto Sans. Install FFmpeg for built-in previews. The icon font is included.
Before installing: The installer backs up and replaces six files, including your entire [mpv.conf](mpv.conf). The preset selects Vulkan video output and ALSA audio. If your system uses different backends, use the controller-only setup or adjust gpu-api and ao before installing.

Close mpv and run these commands as your regular desktop user.
git clone https://github.com/pawanyadav/ModernZ-KDE.git
cd ModernZ-KDE
bash setup.sh
If you downloaded the ZIP, extract it and run bash setup.sh in the folder containing the installer. Restart mpv and open a video.
Playback defaults
Feature	Full preset behavior
Window size	Requests 550 × 320 for landscape and 320 × 558 for portrait. The picture keeps its aspect ratio.
Audio and subtitles	Prefers Hindi, English, then Japanese. Hindi starts with subtitles off. English and Japanese use English subtitles when available.
Folder playback	Opening a single local video queues up to 150 later videos from the same folder in natural filename order. Playback stops at the end.
Minimize	Pauses a playing video. Restoring the window leaves a manually paused video paused.
Watch history	Starts from the beginning and disables automatic position saving and watch history. Existing history files remain on disk.
On Wayland, KWin controls placement. Centering, always-on-top behavior and minimize detection can vary with your desktop settings.
Controls
Action	Result
Click either timestamp	Switch between elapsed and remaining time
Right-click either timestamp	Toggle milliseconds
Right-click the audio or subtitle icon	Cycle through tracks
Scroll over the volume icon	Adjust volume
Scroll over the timeline	Seek in 10-second steps
The following shortcuts require [kdeplayer.lua](kdeplayer.lua), included in the full preset.
Shortcut	Action
Ctrl+P	Toggle the always-on-top mini player
Ctrl+R	Restart the current video
Ctrl+E	Show the estimated finish time at the current playback speed
Ctrl+G	Toggle folder queuing for this session. Existing entries stay in the playlist.
Customize
Edit the installed script-opts/modernz.conf and restart mpv. Panel dimensions use mpv display pixels. Opacity is a percentage.
layout=floating
floating_gap=20
floating_max_width=840
floating_radius=11
floating_opacity=75
seekbarfg_color=#FF8232
Set layout=default to bring back the previous bottom bar. Other layouts include compact, mini and seekbar. To hide the progress line when the controls fade, set persistent_progress=no.

For folders containing unrelated videos, set folder_queue=no in script-opts/kdeplayer.conf. Use the same setting if another script already manages your playlist. Set smart_tracks=no to disable the helper’s track selection and adjust alang and slang in mpv.conf to change language preferences.
Restore
Close mpv and run this once from the project folder to undo the latest full installation.
bash setup.sh restore
The installer prints the backup path. By default, backups are under ~/.local/state/modernz-kde/. Restore also saves the current files, so running it twice switches back. For a manual installation, use your own backup.
Credits
ModernZ-KDE is a community customization of Samillion/ModernZ v0.3.3 for mpv. The code is distributed under the GNU LGPL v2.1.
History
- Samillion/ModernZ
  - forked from dexeonify/ModernX
    - forked from cyl0/ModernX
      - forked from maoiscat/mpv-osc-modern
Icons and contributors
- Material Symbols by Google — Apache 2.0
- Fluent System Icons by Microsoft — MIT (some icons modified or created to suit the OSC's needs)
- mpv and their osc.lua, as ModernZ osc was re-based on the stock osc standards and applies updates from it
- All modern osc origin and their forks as mentioned in history
- All contributors, testers and users that helped directly or indirectly with ModernZ osc ❤️
