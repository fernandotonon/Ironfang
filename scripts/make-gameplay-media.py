#!/usr/bin/env python3
"""Encode actual --steam-capture frames for the store page (requires FFmpeg).

Raw frames belong outside the repository. No generated/interpolated gameplay is added.
Example: python3 scripts/make-gameplay-media.py /tmp/ironfang-steam-frames --ffmpeg /path/to/ffmpeg
"""
import argparse
from pathlib import Path
import shutil
import statistics
import tempfile
import subprocess


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('frames', type=Path)
    parser.add_argument('--ffmpeg', default=shutil.which('ffmpeg'))
    parser.add_argument('--out', type=Path, default=Path('marketing/steam'))
    parser.add_argument('--segments', default='', help='Optional start:end seconds, comma separated')
    args = parser.parse_args()
    if not args.ffmpeg:
        parser.error('Pass --ffmpeg or install FFmpeg on PATH')
    frames = sorted(args.frames.glob('steam-frame-*.jpg'))
    if not frames:
        parser.error('No steam-frame-*.jpg input frames')
    if any(p.name != f'steam-frame-{i:05d}.jpg' for i, p in enumerate(frames)):
        parser.error('Frame sequence has a gap')
    args.out.mkdir(parents=True, exist_ok=True)
    def run(*options):
        subprocess.run([args.ffmpeg, '-hide_banner', '-loglevel', 'warning', '-y', *map(str, options)], check=True)
    master = args.out / 'ironfang-gameplay-master.mp4'
    # Preserve capture timing rather than speeding gameplay up when readback is slower.
    # File mtimes are sampled immediately after Qt writes each real rendered frame.
    stamps = [p.stat().st_mtime for p in frames]
    durations = [max(0.001, b-a) for a,b in zip(stamps, stamps[1:])]
    durations.append(statistics.median(durations) if durations else 1/15)
    with tempfile.TemporaryDirectory(prefix='ironfang-media-') as stage:
        sequence = Path(stage) / 'capture.ffconcat'
        def escaped(path):
            return str(path.resolve()).replace("'", "'\\''")
        sequence.write_text('ffconcat version 1.0\n' + ''.join(
            f"file '{escaped(path)}'\nduration {duration:.6f}\n" for path,duration in zip(frames,durations))
            + f"file '{escaped(frames[-1])}'\n")
        run('-safe', '0', '-f', 'concat', '-i', sequence, '-an', '-vf', 'fps=15', '-c:v', 'libx264',
            '-preset', 'slow', '-crf', '18', '-pix_fmt', 'yuv420p', '-movflags', '+faststart', master)
    edited = args.out / 'ironfang-gameplay.mp4'
    if args.segments:
        ranges = [tuple(map(float, part.split(':'))) for part in args.segments.split(',')]
        graph = ';'.join(f'[0:v]trim=start={a}:end={b},setpts=PTS-STARTPTS[v{i}]' for i,(a,b) in enumerate(ranges))
        graph += ';' + ''.join(f'[v{i}]' for i in range(len(ranges))) + f'concat=n={len(ranges)}:v=1:a=0[out]'
        run('-i', master, '-filter_complex', graph, '-map', '[out]', '-an', '-c:v', 'libx264',
            '-preset', 'slow', '-crf', '18', '-pix_fmt', 'yuv420p', '-movflags', '+faststart', edited)
    else:
        shutil.copy2(master, edited)
    for name,width,fps in [('ironfang-gameplay.gif',960,12),('ironfang-gameplay-compact.gif',640,10)]:
        graph = f'fps={fps},scale={width}:-2:flags=lanczos,split[s0][s1];[s0]palettegen=stats_mode=diff[p];[s1][p]paletteuse=dither=bayer:bayer_scale=3'
        run('-i', edited, '-filter_complex', graph, '-loop', '0', args.out / name)
    run('-ss', '1', '-i', edited, '-frames:v', '1', '-update', '1', args.out / 'ironfang-gameplay-poster.jpg')
    for file in sorted(args.out.iterdir()):
        if file.is_file():
            print(f'{file}: {file.stat().st_size / 1024 / 1024:.2f} MiB')


if __name__ == '__main__':
    main()
