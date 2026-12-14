from pathlib import Path
from PIL import Image,ImageDraw
import cv2,json
root=Path(__file__).parent
videos=sorted(root.glob('*.mp4'))
out=root/'reference_analysis'/'details';out.mkdir(exist_ok=True)
targets=[(1,180),(1,267),(1,390),(2,70),(2,109),(2,180),(2,270),(2,359),(3,539),(3,573),(3,600),(4,0),(4,630),(4,666),(4,1787),(4,1800)]
for vi,t in targets:
 cap=cv2.VideoCapture(str(videos[vi-1]));cap.set(cv2.CAP_PROP_POS_MSEC,t*1000);ok,f=cap.read()
 if ok: Image.fromarray(cv2.cvtColor(f,cv2.COLOR_BGR2RGB)).save(out/f'v{vi}_{t:04}.jpg',quality=94)
 cap.release()
# Consecutive native frames for the cleaning gesture, conversion, and finale.
for vi,t in [(2,330),(2,360),(3,574)]:
 cap=cv2.VideoCapture(str(videos[vi-1]));cap.set(cv2.CAP_PROP_POS_MSEC,t*1000)
 sheet=Image.new('RGB',(1920,12*200),'#101724');d=ImageDraw.Draw(sheet)
 for j in range(60):
  ok,f=cap.read()
  if not ok:break
  im=Image.fromarray(cv2.cvtColor(f,cv2.COLOR_BGR2RGB)).resize((384,180))
  x,y=(j%5)*384,(j//5)*200;sheet.paste(im,(x,y+20));d.text((x+4,y+3),f'V{vi} {t}+frame {j:02}/60',fill='white')
 sheet.save(out/f'consecutive_v{vi}_{t}.jpg',quality=90);cap.release()
print('16 detailed stills and 180 consecutive frames extracted')
