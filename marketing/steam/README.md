# Ironfang store-page gameplay media

Captured from the running desktop game on 2026-12-01 with the brighter environment lighting.
The 28.9-second edit shows Grizzle's comic introduction, the warden fight, Brakka's rescue
line, Varkul's response, and the gate assault. The camera stays within
the game's normal zoom limits. These are actual rendered gameplay frames; no AI-generated
battle footage, forced kills, changed combat stats or fabricated victory is used.

| File | Format | Size | Use |
|---|---|---|---|
| [ironfang-gameplay.gif](ironfang-gameplay.gif) | 960×540, 12 fps, looping | 7.02 MiB | Main GIF; clearest dialogue of the GIF versions |
| [ironfang-gameplay-compact.gif](ironfang-gameplay-compact.gif) | 640×360, 10 fps, looping | 2.78 MiB | Smaller transfer; text is smaller |
| [ironfang-gameplay.mp4](ironfang-gameplay.mp4) | 1280×720, H.264, 15 fps | 1.71 MiB | Edited video counterpart |
| [ironfang-gameplay-master.mp4](ironfang-gameplay-master.mp4) | 1280×720, H.264, 15 fps | 2.53 MiB | Complete, approximately 56-second take for further editing |
| [ironfang-gameplay-poster.jpg](ironfang-gameplay-poster.jpg) | 1280×720 | 0.07 MiB | Still preview |

The files are ready for review/upload; nothing has been uploaded to Steam. They contain
no audio. The frame rate reflects the captured footage; encoding repeats frames where
necessary rather than inventing motion. Cuts remove idle time without changing gameplay
speed. GIF durations differ by a few hundredths of a second because of GIF time quantization.

## Updated asset capture

[Capture manifest](capture-manifest.json) records the terrain sources, runtime unit and icon
hashes, media checksums, frame counts and cut points for this take.

## Reproduce

Build the desktop target first. Run the capture from an empty directory outside the source
tree (it writes 600 sequential JPEG frames). The capture flag uses transient saves and
ordinary player orders in Mission 5. It quits automatically after the take.

```sh
mkdir -p /tmp/ironfang-store-capture
cd /tmp/ironfang-store-capture
QT_SCALE_FACTOR=0.5 /Users/fernandotonon/Ironfang/build-desktop/bin/ironfang.app/Contents/MacOS/ironfang --steam-capture --lang=en --mute
```

`QT_SCALE_FACTOR=0.5` compensates for the development Mac's 2× display density; omit it on a
1× display. Encode the original frame directory before copying frames, or preserve their
modification times: the encoder uses those timestamps to retain capture timing.

```sh
cd /Users/fernandotonon/Ironfang
python3 scripts/make-gameplay-media.py /tmp/ironfang-store-capture --ffmpeg /path/to/ffmpeg --segments '0:4.2,5.8:11.5,34.1:43.5,46.6:56.2'
```

The encoder needs FFmpeg with H.264 support. Segments are seconds into the complete take;
review fresh captures before reusing the cut points, since combat timing can vary. Override
`--out` to preserve an existing media set during experiments. Raw review frames are not
committed. Original project-bound generated illustration sources and prompts are documented
in [art direction](../../docs/portrait-art-direction.md); the new skirmish illustration is
separate from this gameplay recording.
