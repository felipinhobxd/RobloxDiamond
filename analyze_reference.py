from pathlib import Path
import cv2
from PIL import Image, ImageDraw
import json

root = Path(__file__).parent
out = root / 'reference_analysis'
out.mkdir(exist_ok=True)
index = []
for vi, src in enumerate(sorted(root.glob('*.mp4')), 1):
    cap = cv2.VideoCapture(str(src))
    fps = cap.get(cv2.CAP_PROP_FPS)
    count = int(cap.get(cv2.CAP_PROP_FRAME_COUNT))
    duration = count / fps
    folder = out / f'video_{vi}'
    folder.mkdir(exist_ok=True)
    samples = []
    for t in range(0, int(duration), 30):
        cap.set(cv2.CAP_PROP_POS_MSEC, t * 1000)
        ok, frame = cap.read()
        if not ok: continue
        im = Image.fromarray(cv2.cvtColor(frame, cv2.COLOR_BGR2RGB))
        path = folder / f'{t:05d}.jpg'
        im.save(path, quality=92)
        samples.append((t, path))
    for page, start in enumerate(range(0, len(samples), 12), 1):
        sheet = Image.new('RGB', (1920, 4 * 300), '#101724')
        draw = ImageDraw.Draw(sheet)
        for j, (t, path) in enumerate(samples[start:start+12]):
            x, y = (j % 3) * 640, (j // 3) * 300
            thumb = Image.open(path).resize((480,270))
            sheet.paste(thumb, (x,y+24))
            draw.text((x+6,y+5), f'VIDEO {vi} | {t//60:02}:{t%60:02} | {src.stem}', fill='white')
        sheet.save(out / f'overview_{vi}_{page}.jpg', quality=90)
    cap.release()
    index.append(dict(video=vi,file=src.name,fps=fps,frames=count,duration=duration,samples=len(samples)))
(out / 'index.json').write_text(json.dumps(index, indent=2), encoding='utf-8')
print(json.dumps(index, indent=2))
