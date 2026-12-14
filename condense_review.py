from pathlib import Path
from PIL import Image,ImageDraw,ImageFont
import json
base=Path(__file__).parent/'reference_analysis'/'complete'/'v4'
font=ImageFont.truetype('C:/Windows/Fonts/arial.ttf',15)
files=sorted(base.glob('**/f*.jpg'))
for start in range(0,len(files),48):
    out=Image.new('RGB',(1920,1584),'#0d131e'); draw=ImageDraw.Draw(out)
    batch=files[start:start+48]
    for j,path in enumerate(batch):
        frame=int(path.stem[1:]); sec=frame/60
        x=j%6*320;y=j//6*198
        draw.text((x+3,y+1),f'V4 {int(sec)//60:02}:{sec%60:05.2f} | f{frame}',font=font,fill='white')
        out.paste(Image.open(path).resize((320,180)),(x,y+18))
    out.save(base/f'review48_{start//48+1:03}.jpg',quality=89)
print(json.dumps({'images':len(files),'sheets':(len(files)+47)//48}))
