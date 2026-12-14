from pathlib import Path
from concurrent.futures import ThreadPoolExecutor
from PIL import Image,ImageDraw,ImageFont
import cv2,numpy as np,csv,json,time

ROOT=Path(__file__).parent
OUT=ROOT/'reference_analysis'/'complete'
OUT.mkdir(exist_ok=True)
FONT=ImageFont.truetype('C:/Windows/Fonts/arial.ttf',17)

def analyze(item):
    vi,src=item
    folder=OUT/f'v{vi}';folder.mkdir(exist_ok=True)
    cap=cv2.VideoCapture(str(src),cv2.CAP_FFMPEG,[cv2.CAP_PROP_N_THREADS,3])
    fps=cap.get(cv2.CAP_PROP_FPS);expected=int(cap.get(cv2.CAP_PROP_FRAME_COUNT))
    last=None;index=0;next_second=0;last_event=-10;entries=[];events=[];sheetframes=[];page=0;started=time.time()
    def save_sheet():
        nonlocal page,sheetframes
        if not sheetframes:return
        page+=1
        sheet=Image.new('RGB',(1920,4*294),'#0b1420');d=ImageDraw.Draw(sheet)
        for j,(at,im,reason,fi) in enumerate(sheetframes):
            x=(j%4)*480;y=(j//4)*294
            sheet.paste(im,(x,y+24));d.text((x+4,y+3),f'V{vi} {int(at)//60:02}:{at%60:05.2f} | frame {fi} | {reason}',font=FONT,fill='white')
        name=f'page_{page:03}.jpg';sheet.save(folder/name,quality=89)
        entries.append({'page':name,'start':sheetframes[0][0],'end':sheetframes[-1][0],'count':len(sheetframes)})
        sheetframes=[]
    with (folder/'every_frame.csv').open('w',newline='') as f:
        writer=csv.writer(f);writer.writerow(['frame','seconds','whole_change','center_change','captured'])
        while True:
            ok,frame=cap.read()
            if not ok:break
            at=index/fps
            small=cv2.resize(frame,(192,108),interpolation=cv2.INTER_AREA)
            gray=cv2.cvtColor(small,cv2.COLOR_BGR2GRAY)
            change=center=0.
            if last is not None:
                diff=cv2.absdiff(last,gray)
                change=float(diff.mean());center=float(diff[25:87,50:144].mean())
            interval=at>=next_second
            event=(last is not None and at-last_event>.4 and ((center>16 and center>change*1.7) or change>42))
            capture=interval or event
            writer.writerow([index,round(at,5),round(change,3),round(center,3),int(capture)])
            if capture:
                reason='1s' if interval else 'change'
                im=Image.fromarray(cv2.cvtColor(frame,cv2.COLOR_BGR2RGB))
                im.resize((960,540)).save(folder/f'f{index:07}.jpg',quality=88)
                sheetframes.append((at,im.resize((480,270)),reason,index))
                if len(sheetframes)==16:save_sheet()
                if event:events.append({'frame':index,'seconds':at,'change':change,'center':center});last_event=at
                if interval:next_second=int(at)+1
            last=gray;index+=1
            if index%3600==0:
                (folder/'progress.json').write_text(json.dumps({'decoded':index,'expected':expected,'seconds':round(at),'speed_fps':round(index/(time.time()-started))}))
                print(f'Video {vi}: {index}/{expected} frames ({index/expected:.0%})',flush=True)
    save_sheet();cap.release()
    result={'video':vi,'file':src.name,'fps':fps,'expected_frames':expected,'decoded_frames':index,'duration':index/fps,'pages':entries,'events':events,'wall_seconds':time.time()-started,'complete':index==expected}
    (folder/'manifest.json').write_text(json.dumps(result,indent=2))
    print(f'Video {vi} FINISHED: {index} native frames, {page} review pages',flush=True)
    return result

if __name__=='__main__':
    with ThreadPoolExecutor(max_workers=2) as pool:
        results=list(pool.map(analyze,enumerate(sorted(ROOT.glob('*.mp4')),1)))
    (OUT/'manifest.json').write_text(json.dumps(results,indent=2))
    print('ALL FOUR VIDEOS DECODED TO THEIR END',flush=True)
