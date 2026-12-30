<h1 align="center">ModernZ-KDE · V1.3</h1>
<p align="center"><strong>A compact on-screen controller for mpv on KDE Plasma</strong></p>
<p align="center">
  <a href="#installation">Installation</a> ·
  <a href="#controls">Controls</a> ·
  <a href="#settings">Settings</a> ·
  <a href="#restore">Restore</a> ·
  <a href="#credits">Credits</a>
</p>

<p align="center">
  <img width="937" alt="ModernZ-KDE player preview" src="https://github.com/user-attachments/assets/cf026f11-15e0-44b5-a454-886f27b55f1b" />
</p>

<p>Move the pointer toward the bottom of a video to reveal a dark gradient, a Plasma cyan timeline and white playback controls. The bottom bar adapts to the width of the window. Move the pointer away and the controls fade after 1.5 seconds, leaving a thin progress line in windowed mode.</p>

<h2>What’s included</h2>
<ul>
  <li><strong>Classic bottom bar.</strong> The controls sit along the bottom edge. In smaller windows the timer moves up to keep the playback buttons clear.</li>
  <li><strong>Dolphin-style window buttons.</strong> Minimize, maximize and close stay the same size in windowed and fullscreen playback.</li>
  <li><strong>Readable titles.</strong> The display hides common release tags and file extensions without renaming your videos. Small badges show the active audio language and resolution when space and track information allow.</li>
  <li><strong>Timeline previews.</strong> Hover over the seekbar to see a frame from a local video. The controller uses <a href="https://github.com/po5/thumbfast">Thumbfast</a> when available and otherwise uses FFmpeg.</li>
  <li><strong>Mini player.</strong> Press <kbd>Ctrl</kbd> + <kbd>P</kbd> to shrink the current window and keep it above other windows. Press the same shortcut to return.</li>
</ul>

<h2 id="installation">Installation</h2>
<p>Use a recent Linux build of <a href="https://mpv.io/">mpv</a> with Lua support. Install Noto Sans for text and FFmpeg for built-in previews. The ModernZ icon font is included.</p>

<h3>Full KDE preset</h3>
<p><strong>Before installing</strong> — The installer backs up and replaces six files, including your entire <a href="mpv.conf">mpv.conf</a>. The preset uses Vulkan for video and ALSA for audio. If you prefer to keep your playback settings, use the controller-only instructions below.</p>
<p>Close mpv. Run the following commands as your desktop user.</p>
<pre><code>git clone https://github.com/pawanyadav/ModernZ-KDE.git
cd ModernZ-KDE
bash setup.sh</code></pre>
<p>If you downloaded the ZIP, extract it and run <code>bash setup.sh</code> inside the folder containing the installer. Open a video to check the controls.</p>

<h3>Controller only</h3>
<p>Back up any existing files first. Copy these files into your mpv configuration folder, normally <code>~/.config/mpv/</code>.</p>
<table>
  <thead><tr><th>File</th><th>Destination</th></tr></thead>
  <tbody>
    <tr><td><a href="modernz.lua">modernz.lua</a></td><td><code>scripts/modernz.lua</code></td></tr>
    <tr><td><a href="modernz.conf">modernz.conf</a></td><td><code>script-opts/modernz.conf</code></td></tr>
    <tr><td><a href="modernz-icons.ttf">modernz-icons.ttf</a></td><td><code>fonts/modernz-icons.ttf</code></td></tr>
  </tbody>
</table>
<p>Set <code>osc=no</code> in your own <code>mpv.conf</code> to disable the stock controller. For custom window buttons in windowed mode, also set <code>border=no</code>. Restart mpv. The standalone controller leaves the full preset’s playback helpers out.</p>

<h2 id="controls">Controls</h2>
<table>
  <thead><tr><th>Action</th><th>Result</th></tr></thead>
  <tbody>
    <tr><td>Click the time display</td><td>Switch between elapsed and remaining time</td></tr>
    <tr><td>Right-click the time display</td><td>Toggle milliseconds</td></tr>
    <tr><td>Scroll over the timeline</td><td>Seek forward or back 10 seconds</td></tr>
    <tr><td>Scroll over the volume icon</td><td>Adjust volume in steps of 5</td></tr>
    <tr><td>Right-click the audio or subtitle icon</td><td>Cycle through available tracks</td></tr>
  </tbody>
</table>

<h3>Full preset shortcuts</h3>
<p>These shortcuts come from <a href="kdeplayer.lua">kdeplayer.lua</a>.</p>
<table>
  <thead><tr><th>Shortcut</th><th>Action</th></tr></thead>
  <tbody>
    <tr><td><kbd>Ctrl</kbd> + <kbd>P</kbd></td><td>Toggle mini player</td></tr>
    <tr><td><kbd>Ctrl</kbd> + <kbd>R</kbd></td><td>Restart the current video</td></tr>
    <tr><td><kbd>Ctrl</kbd> + <kbd>E</kbd></td><td>Show the estimated finish time at the current speed</td></tr>
    <tr><td><kbd>Ctrl</kbd> + <kbd>G</kbd></td><td>Toggle folder queuing for this session. Existing entries stay in the playlist.</td></tr>
  </tbody>
</table>

<h2>Plasma controls</h2>
<p>Move the pointer near the bottom to expand the 1 px line to 3 px. Pause to brighten it. In fullscreen the line fades after 1.5 seconds of inactivity during playback. Set <code>cinema_mode=no</code> to keep it visible, or <code>smart_line=no</code> to use the classic line. The translucent gradient uses soft edges without blurring video frames.</p>
<p>With the full preset, press <kbd>Ctrl+i</kbd> or click the info button to toggle media details. Press <kbd>i</kbd> for mpv statistics. Volume, brightness and speed changes show a compact notification. Playback always starts from the beginning.</p>
## What's new in V1.3

- Moved volume, speed and brightness notifications to the upper-left corner.
- Replaced the large centre overlay with a compact dark panel and a thin cyan meter.
- Silenced mpv's duplicate notifications for standard volume, speed and brightness shortcuts.
- Repeated adjustments update one panel in place. It fades out after you stop.
- Kept other mpv messages and playback settings unchanged. Resume stays off.

The notification appears 12 logical pixels from the top and left edges. If you use a custom multi-command shortcut or an external controller, use the <code>no-osd</code> prefix for volume, brightness and speed commands.

<h2 id="settings">Settings</h2>
<p>Edit the installed <code>script-opts/modernz.conf</code> and restart mpv. The default look uses Fluent icons, Noto Sans and a cyan seekbar.</p>
<pre><code>layout=default
icon_theme=fluent
icon_style=mixed
font=Noto Sans
seekbarfg_color=#4697A5
hidetimeout=1500
persistent_progress=yes
persistent_progress_height=1
persistent_progress_color=#397D89
smart_line=yes
cinema_mode=yes</code></pre>
<p>Other layouts include <code>compact</code>, <code>mini</code> and <code>seekbar</code>. Set <code>persistent_progress=no</code> to hide the thin cyan line. See <a href="modernz.conf">modernz.conf</a> for all controller options.</p>

<h3>Full preset playback defaults</h3>
<ul>
  <li><strong>Window size.</strong> Landscape videos open at a requested 550 × 320 and portrait videos at 320 × 558. The picture keeps its original proportions. On Wayland, KWin controls placement and may limit centering or always-on-top behavior.</li>
  <li><strong>Audio and subtitles.</strong> The preset prefers Hindi, then English, then Japanese. Hindi starts with subtitles off. English and Japanese use English subtitles when available.</li>
  <li><strong>Folder queue.</strong> Opening one local video queues up to 150 later videos in natural filename order. Set <code>folder_queue=no</code> in <code>script-opts/kdeplayer.conf</code> for mixed folders or if another script already manages your playlist.</li>
  <li><strong>Pause on minimize.</strong> Restoring the window resumes playback only if the helper paused it. This requires mpv to report the minimized state.</li>
  <li><strong>Start from the beginning.</strong> Automatic position saving, playback resume and watch history are off. Existing history files stay on disk.</li>
</ul>

<h2 id="restore">Restore</h2>
<p>To undo the last full installation, close mpv and run this once from the same project folder.</p>
<pre><code>bash setup.sh restore</code></pre>
<p>The installer prints the backup directory, normally under <code>~/.local/state/modernz-kde/</code>. Restoring also backs up the current files, so running the command twice switches back. For a manual installation, restore your own backup.</p>

<h2 id="credits">Credits</h2>
<p>ModernZ-KDE is a community customization of <a href="https://github.com/Samillion/ModernZ">Samillion/ModernZ</a> v0.3.3, built on the work of <a href="https://github.com/dexeonify/mpv-config">dexeonify</a>, <a href="https://github.com/cyl0/ModernX">cyl0</a>, <a href="https://github.com/maoiscat/mpv-osc-modern">maoiscat</a> and the <a href="https://github.com/mpv-player/mpv">mpv contributors</a>.</p>
<p>Icons include <a href="https://github.com/microsoft/fluentui-system-icons">Microsoft Fluent System Icons</a> (MIT) and <a href="https://github.com/google/material-design-icons">Google Material Symbols</a> (Apache 2.0). Some icons have been adapted for the controller.</p>
<p>Code license · <a href="LICENSE">GNU Lesser General Public License v2.1</a></p>
