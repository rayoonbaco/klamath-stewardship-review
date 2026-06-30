
from PIL import Image, ImageDraw, ImageFont
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]; OUT=ROOT/'social'; OUT.mkdir(exist_ok=True)
W,H=1600,900
BG=(5,14,26); PANEL=(14,28,47); LINE=(40,140,205); CYAN=(67,216,255); TEXT=(242,249,255); MUTED=(178,202,224); GREEN=(84,223,134); YELLOW=(255,212,95); PURPLE=(185,161,255)
fd=Path('/usr/share/fonts/truetype/dejavu'); B=lambda n: ImageFont.truetype(str(fd/'DejaVuSans-Bold.ttf'),n); R=lambda n: ImageFont.truetype(str(fd/'DejaVuSans.ttf'),n)
def rr(d,b,r=18,fill=None,outline=None,width=2): d.rounded_rectangle(b,radius=r,fill=fill,outline=outline,width=width)
def lines(d,text,font,maxw):
    out=[]; cur=''
    for w in text.split():
        t=(cur+' '+w).strip()
        if d.textbbox((0,0),t,font=font)[2]<=maxw: cur=t
        else:
            if cur: out.append(cur)
            cur=w
    if cur: out.append(cur)
    return out
def tw(d,xy,text,font,fill,maxw,lh=None):
    x,y=xy; lh=lh or int(font.size*1.25)
    for line in lines(d,text,font,maxw): d.text((x,y),line,font=font,fill=fill); y+=lh
    return y

def dashboard_image():
    im=Image.new('RGB',(W,H),BG); d=ImageDraw.Draw(im)
    for i in range(H):
        if i%2==0: d.line((0,i,W,i),fill=(5,14+int(i/H*5),26+int(i/H*13)))
    d.text((70,54),'Klamath Restoration Change Review',font=B(52),fill=TEXT)
    d.text((72,126),'Public geospatial evidence -> confidence -> next human action',font=R(26),fill=MUTED)
    hero=Image.open(ROOT/'assets'/'hero_outcome.png').convert('RGB'); hero.thumbnail((930,455),Image.LANCZOS)
    hx,hy=70,205; rr(d,(hx-2,hy-2,hx+hero.width+2,hy+hero.height+2),14,outline=LINE,width=2); im.paste(hero,(hx,hy))
    px,py,pw,ph=1065,205,455,455; rr(d,(px,py,px+pw,py+ph),24,fill=(10,25,43),outline=LINE,width=2)
    d.text((px+32,py+34),'Claim under review',font=B(31),fill=TEXT)
    tw(d,(px+32,py+88),'Does public imagery support visible land/water transition after dam removal?',R(25),TEXT,pw-64,34)
    def verdict(y,color,title,status):
        rr(d,(px+32,y,px+pw-32,y+72),12,fill=(16,34,58),outline=color,width=2)
        d.ellipse((px+54,y+21,px+86,y+53),fill=color)
        d.text((px+106,y+12),title,font=R(21),fill=TEXT)
        d.text((px+106,y+41),status,font=B(20),fill=color)
    verdict(py+215,GREEN,'Footprint transition','Supported')
    verdict(py+305,YELLOW,'Channel review','Partial')
    verdict(py+395,PURPLE,'Vegetation response','Needs evidence')
    cards=[('Orchestration ability','company need -> review workflow'),('Layer discipline','imagery, hydro, terrain, NDVI'),('Evidence confidence','supported / partial / needs evidence'),('Responsible AI','human review; no certainty claimed')]
    x0=70; y0=710; cw=335; ch=118; gap=24
    for i,(t,b) in enumerate(cards):
        x=x0+i*(cw+gap); rr(d,(x,y0,x+cw,y0+ch),16,fill=(10,31,52),outline=LINE,width=2)
        d.text((x+18,y0+18),t,font=B(21),fill=CYAN)
        tw(d,(x+18,y0+52),b,R(18),TEXT,cw-36,25)
    im.save(OUT/'linkedin_dashboard_summary.png')

def process_image():
    im=Image.new('RGB',(W,H),BG); d=ImageDraw.Draw(im)
    d.text((80,64),'One-Evening Proof Process',font=B(54),fill=TEXT)
    d.text((82,138),'Target company research -> public case -> source lanes -> confidence logic -> sendable product',font=R(24),fill=MUTED)
    steps=[('1','Target need','remote monitoring + imagery review'),('2','Public case','Klamath restoration change review'),('3','Source lanes','Landsat, NAIP, 3DEP/LiDAR, NDVI, hydrology'),('4','Confidence gate','supported / partial / needs evidence'),('5','Human action','compare, inspect, verify'),('6','Launch package','dashboard, case study, outreach note')]
    pos=[(115,250),(605,250),(1095,250),(115,470),(605,470),(1095,470)]
    bw,bh=390,145
    for (num,title,body),(x,y) in zip(steps,pos):
        rr(d,(x,y,x+bw,y+bh),18,fill=(13,37,62),outline=LINE,width=2)
        d.ellipse((x+24,y+28,x+74,y+78),fill=(24,142,198)); d.text((x+41,y+37),num,font=R(22),fill=TEXT)
        d.text((x+95,y+27),title,font=B(28),fill=CYAN)
        tw(d,(x+95,y+78),body,R(19),TEXT,bw-116,25)
    rr(d,(115,735,1485,830),16,fill=(9,37,56),outline=CYAN,width=2)
    tw(d,(145,762),'Final proof: company-aligned applied AI can turn messy public geospatial evidence into a bounded, confidence-scored human review product.',R(23),TEXT,1290,30)
    im.save(OUT/'linkedin_process_summary.png')

dashboard_image(); process_image(); print('created')
