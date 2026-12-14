"""Build the Oficina do Diamante collection in Blender, using studs as authoring units."""
from __future__ import annotations

import json
import math
import random
import re
import sys
from collections import defaultdict
from dataclasses import dataclass, field
from pathlib import Path

import bmesh
import bpy
from mathutils import Euler, Vector


ROOT = Path(__file__).resolve().parent
EXPORT = ROOT / "exports"
PALETTE = {
    "Ink": (32, 41, 52), "Slate": (49, 65, 77), "Steel": (136, 159, 167),
    "Ivory": (230, 228, 208), "Copper": (200, 119, 66), "Petrol": (27, 108, 113),
    "Teal": (79, 162, 150), "Amber": (237, 169, 72), "Brick": (170, 67, 54),
    "Mint": (130, 241, 198), "Cyan": (70, 210, 238), "Violet": (152, 100, 224),
    "Rose": (234, 105, 166), "Indigo": (64, 64, 130), "Screen": (19, 38, 45),
    "Rubber": (29, 32, 35), "Oak": (166, 101, 60), "Walnut": (101, 64, 49),
    "Linen": (222, 213, 178), "Ochre": (176, 119, 58), "Olive": (72, 108, 71),
    "Leaf": (90, 145, 93), "LeafLight": (141, 173, 101), "Glass": (131, 193, 211),
    "Crystal": (108, 213, 244), "CrystalLight": (191, 246, 255), "CrystalDark": (47, 139, 185),
    "Stone": (101, 84, 73), "StoneWarm": (126, 104, 84), "StoneDark": (74, 67, 65),
    "Accent": (53, 156, 143), "LightCyan": (86, 240, 242), "LightViolet": (192, 120, 255),
    "LightAmber": (255, 206, 113), "LightWhite": (243, 247, 233), "Paper": (234, 214, 170),
}
METAL = {"Steel", "Copper", "Amber", "Petrol", "Ink", "Slate", "Indigo", "Ivory"}
AREA_COLORS = ["Petrol", "Amber", "Teal", "Ivory", "Indigo"]
ASSETS = []
MATERIALS = {}


def linear(channel):
    s = channel / 255
    return s / 12.92 if s <= .04045 else ((s + .055) / 1.055) ** 2.4


def material(key):
    if key in MATERIALS:
        return MATERIALS[key]
    mat = bpy.data.materials.new(key)
    mat.use_nodes = True
    color = tuple(map(linear, PALETTE[key])) + (1,)
    mat.diffuse_color = color
    bsdf = mat.node_tree.nodes.get("Principled BSDF")
    bsdf.inputs["Base Color"].default_value = color
    bsdf.inputs["Metallic"].default_value = .32 if key in METAL else .08
    bsdf.inputs["Roughness"].default_value = .31 if key in METAL else .63
    if key.startswith("Crystal"):
        bsdf.inputs["Metallic"].default_value = .26
        bsdf.inputs["Roughness"].default_value = .17
    if key.startswith("Light"):
        bsdf.inputs["Emission Color"].default_value = color
        bsdf.inputs["Emission Strength"].default_value = 1.35
    if key == "Glass":
        bsdf.inputs["Alpha"].default_value = .30
        bsdf.inputs["Roughness"].default_value = .19
    MATERIALS[key] = mat
    return mat


@dataclass
class Geometry:
    points: list = field(default_factory=list)
    faces: list = field(default_factory=list)

    def append(self, points, faces):
        offset = len(self.points)
        self.points.extend(tuple(point) for point in points)
        self.faces.extend(tuple(offset + i for i in face) for face in faces)


@dataclass
class Asset:
    key: str
    title: str
    pack: str
    geo: dict = field(default_factory=lambda: defaultdict(Geometry))
    spin: tuple | None = None

    def mesh(self, color, points, faces, group="Body"):
        self.geo[(group, color)].append(points, faces)

    def box(self, pos, size, color, bevel=.07, rot=None, group="Body"):
        edit = bmesh.new()
        bmesh.ops.create_cube(edit, size=1)
        for vertex in edit.verts:
            for axis in range(3):
                vertex.co[axis] *= size[axis]
        if bevel:
            bmesh.ops.bevel(edit, geom=list(edit.edges), offset=min(bevel, min(size)*.235),
                           segments=2, affect="EDGES")
        bmesh.ops.recalc_face_normals(edit, faces=list(edit.faces))
        edit.verts.index_update()
        rotation = Euler(rot, "XYZ").to_matrix() if rot else None
        center = Vector(pos)
        points = [center + (rotation @ v.co if rotation else v.co) for v in edit.verts]
        self.mesh(color, points, [[v.index for v in face.verts] for face in edit.faces], group)
        edit.free()

    def lathe(self, pos, profile, color, axis=(0, 1, 0), sides=20, group="Body"):
        spin = Vector((0, 0, 1)).rotation_difference(Vector(axis).normalized())
        center = Vector(pos)
        points = [center + spin @ Vector((radius*math.cos(i*math.tau/sides),
                    radius*math.sin(i*math.tau/sides), h))
                  for h, radius in profile for i in range(sides)]
        faces = [tuple(reversed(range(sides)))]
        for j in range(len(profile)-1):
            for i in range(sides):
                a, b = j*sides+i, j*sides+(i+1)%sides
                faces.append((a,b,b+sides,a+sides))
        faces.append(tuple(range(len(points)-sides, len(points))))
        self.mesh(color, points, faces, group)

    def rod(self, start, end, radius, color, sides=16, group="Body"):
        a, b = Vector(start), Vector(end)
        length = (b-a).length
        chamfer = min(length*.20, radius*.23)
        self.lathe((a+b)*.5, [(-length*.5, radius*.80), (-length*.5+chamfer,radius),
                   (length*.5-chamfer,radius),(length*.5,radius*.80)], color,
                   b-a, sides, group)

    def torus(self, pos, radius, wire, color, axis=(0, 0, 1), sides=32, profile=8, group="Body"):
        rotation = Vector((0,0,1)).rotation_difference(Vector(axis).normalized())
        center = Vector(pos)
        points, faces = [], []
        for i in range(sides):
            u = math.tau*i/sides
            for j in range(profile):
                v = math.tau*j/profile
                r = radius+wire*math.cos(v)
                points.append(center+rotation@Vector((r*math.cos(u),r*math.sin(u),wire*math.sin(v))))
                faces.append((i*profile+j, ((i+1)%sides)*profile+j,
                              ((i+1)%sides)*profile+(j+1)%profile, i*profile+(j+1)%profile))
        self.mesh(color, points, faces, group)

    def orb(self, pos, size, color, rings=8, sides=16, group="Body"):
        center = Vector(pos)
        points = [center+Vector((0,-size[1]*.5,0))]
        for j in range(1,rings):
            a = j*math.pi/rings
            for i in range(sides):
                b = i*math.tau/sides
                points.append(center+Vector((size[0]*.5*math.sin(a)*math.cos(b),
                    -size[1]*.5*math.cos(a),size[2]*.5*math.sin(a)*math.sin(b))))
        points.append(center+Vector((0,size[1]*.5,0)))
        faces = []
        for i in range(sides):
            n=(i+1)%sides
            faces.extend([(0,1+i,1+n),(len(points)-1,1+(rings-2)*sides+n,1+(rings-2)*sides+i)])
        for j in range(rings-2):
            for i in range(sides):
                x = j*sides+1
                n=(i+1)%sides
                faces.append((x+n,x+i,x+sides+i,x+sides+n))
        self.mesh(color, points, faces, group)

    def pipe(self, points, radius, color):
        for a,b in zip(points,points[1:]):
            self.rod(a,b,radius,color,12)
        for endpoint in points[1:-1]:
            self.orb(endpoint,(2*radius,)*3,color,6,10)


def create(key, title, pack):
    asset = Asset(key, title, pack)
    ASSETS.append(asset)
    return asset


def bolt(asset, x, y, z, size=.11, axis=(0,0,1), color="Steel"):
    asset.lathe((x,y,z),[(-.045,size),(.045,size)],color,axis,6)


def wheels(asset, x, y, z, radius, width, axis=(1,0,0)):
    profile = [(-width*.5,radius*.82),(-width*.39,radius),
               (width*.39,radius),(width*.5,radius*.82)]
    asset.lathe((x,y,z),profile,"Rubber",axis,24)
    direction = Vector(axis).normalized()
    for side in (-1,1):
        center = Vector((x,y,z))+direction*side*(width*.5+.06)
        asset.lathe(center,[(-.08,radius*.51),(.08,radius*.51)],"Steel",axis,16)
        asset.lathe(center+direction*side*.10,[(-.06,radius*.26),(.06,radius*.26)],"Ink",axis,8)


def base(a, color, w=4.9, d=3.55):
    a.box((0,.23,0),(w,.40,d),"Ink",.13)
    a.box((0,.46,0),(w-.13,.12,d-.10),color,.05)
    for x in (-w*.35,w*.35):
        for z in (-d*.32,d*.32):
            a.box((x,.09,z),(.62,.18,.55),"Rubber",.06)
    for x in (-w*.36,w*.36):
        bolt(a,x,.54,d*.33,axis=(0,1,0))


def panel(a, pos, size, color, led="LightCyan", rows=3):
    x,y,z = pos
    w,h,d = size
    a.box(pos,size,color,.15)
    a.box((x,y,z+d*.51),(w*.82,h*.75,.10),"Screen",.055)
    for i in range(rows):
        a.box((x-w*.22+i*w*.20,y+(i%2)*h*.11,z+d*.57),
              (w*.12,h*.11*(1+i*.4),.05),led,.025)
    for side in (-1,1):
        bolt(a,x+side*w*.41,y-h*.38,z+d*.53,.075)


def vents(a, pos, width, count=5, step=.20):
    x,y,z = pos
    for i in range(count):
        a.box((x,y+i*step,z),(width,.073,.10),"Ink",.024)


def cooling_fan(a, y, z, radius, color):
    a.torus((0,y,z),radius,.22,color)
    a.torus((0,y,z+.14),radius*.91,.07,"Steel")
    for k in range(4):
        ang = math.tau*k/4+math.pi/4
        a.box((math.cos(ang)*radius*.76,y+math.sin(ang)*radius*.76,z-.16),
              (.83,.19,.28),"Ink",.055,(0,0,ang))


def fan_blades(a, y, z, radius, frame):
    for i in range(8):
        ang=i*math.tau/8
        x=math.cos(ang)*radius*.59
        h=y+math.sin(ang)*radius*.59
        a.box((x,h,z),(radius*.67,radius*.18,.115),"Ivory",.048,(0,0,ang+.31),"Fan")
    a.lathe((0,y,z+.10),[(-.12,radius*.25),(.11,radius*.26),(.19,radius*.16)],frame,(0,0,1),16)


def build_machine(i, title, style, area):
    a = create(f"M{i:02}", title, "machines")
    paint = AREA_COLORS[area-1]
    glow = "LightCyan" if area<5 else "LightViolet"
    base(a,paint)

    if style in {"rotator","buffer"}:
        side = -1 if style == "buffer" else 1
        a.box((0,2.15,0),(2.64,3.35,2.64),paint,.26)
        panel(a,(0,2.25,1.34),(2.12,1.25,.24),"Copper",rows=3)
        a.rod((0,3.1,0),(0,8.3,0),.42,"Steel")
        a.rod((0,5,0),(0,7.1,0),.64,paint)
        for y in (4.05,7.9):
            a.lathe((0,y,0),[(-.15,.68),(.15,.68)],"Copper")
        a.rod((0,8.3,0),(side*10.24,8.3,0),.32,"Copper")
        for x in (2.3,5.5,8.5):
            a.rod((side*(x-.14),8.3,0),(side*(x+.14),8.3,0),.45,"Ink")
        a.rod((0,7.7,0),(side*3.2,8.3,0),.14,"Steel")
    elif style=="rail":
        for x in (-2,2):
            a.box((x,6.75,0),(.58,12.8,.63),"Slate",.11)
            a.box((x,6.75,.32),(.13,11.4,.07),paint,.03)
            a.box((x,1.7,0),(.82,2.0,.85),"Copper",.11)
        for x in (-2.58,2.58):
            a.box((x,13,5),(.35,.72,14.3),paint,.085)
            a.box((x,13.0,5.1),(.08,.12,13.4),glow,.025)
        a.box((0,13.22,5),(5.02,.31,14),"Ink",.08)
        for z in (0,4,8,11.5):
            a.box((0,13.57,z),(5.68,.31,.49),"Copper",.08)
        panel(a,(-1.15,1.9,1.02),(1.22,.80,.18),paint)
    elif style=="fan":
        a.box((0,2.42,0),(1.38,4.07,1.54),"Slate",.18)
        panel(a,(0,1.41,.91),(1.30,.57,.14),paint,rows=2)
        a.rod((0,5,-.65),(0,5,.02),1.87,"Ink",28)
        cooling_fan(a,5,.29,1.92,"Copper")
        fan_blades(a,5,.32,1.78,"Copper")
        for x in (-.49,.49):
            a.rod((x,.47,0),(x*2.05,3.70,-.24),.15,paint)
    elif style in {"pump","cyclone"}:
        radius = .98 if style=="pump" else 1.43
        height = 4.15 if style=="pump" else 7.35
        profile=[(-height*.5,radius*.32),(-height*.31,radius*.71),
                 (-height*.13,radius),(height*.40,radius),(height*.5,radius*.76)]
        a.lathe((-.64,height*.5+.67,0),profile,paint)
        for y in (height*.40+.67,height*.84+.67):
            a.torus((-.64,y,0),radius,.10,"Copper",axis=(0,1,0))
        a.pipe([(-.64,height+.67,0),(-.64,height+1.28,0),(1.43,height+1.28,0),
                (1.43,1.4,0)],.19,"Copper")
        a.box((1.18,1.04,.35),(1.55,.90,1.63),"Slate",.14)
        panel(a,(1.19,1.23,1.20),(1.20,.71,.16),"Ink",rows=2)
        a.rod((-.64,height*.68,.55),(-.64,height*.68,radius+.09),.27,"Steel")
    elif style in {"ac","filter","panel","pegboard"}:
        height = 4.95
        a.box((0,height,0),(6.0,3.39,1.08),paint,.23)
        a.box((0,height,.59),(5.46,2.85,.16),"Slate",.12)
        if style in {"ac","filter"}:
            vents(a,(0,4.17,.73),4.65,7,.22)
            a.box((1.94,5.96,.76),(.62,.10,.08),glow,.04)
            for x in (-2.05,2.05):
                a.box((x,5.22,-.45),(.48,3.65,.20),"Ink",.06)
        elif style=="panel":
            panel(a,(-.63,5.20,.75),(3.22,1.75,.27),"Ink",glow,4)
            for j in range(3):
                a.rod((1.52,4.65+j*.55,.68),(1.52,4.65+j*.55,.93),.16,"Copper")
        else:
            for row in range(4):
                for col in range(10):
                    bolt(a,-2.2+col*.48,4.04+row*.56,.71,.044,color="Ink")
            for j,color in enumerate(("Copper","Amber","Teal","Steel")):
                x=-1.69+j*1.11
                a.box((x,4.86,.79),(.18,1.15,.17),color,.06,(0,0,(j-1.5)*.13))
                a.box((x,5.46,.82),(.48,.25,.24),"Steel",.08)
            if i==17:
                cooling_fan(a,4.4,.91,.39,"Copper")
    elif style in {"tanks","compressor"}:
        cylinders = 2 if style=="tanks" else 1
        for j in range(cylinders):
            x=(j-(cylinders-1)*.5)*1.68
            a.lathe((x,2.58,0),[(-1.8,.40),(-1.47,.76),(1.40,.76),(1.73,.43)],
                    "Brick" if j==0 else "Copper")
            for y in (1.42,3.6):
                a.torus((x,y,0),.79,.11,"Steel",axis=(0,1,0))
            a.lathe((x,4.31,0),[(-.12,.35),(.12,.35)],"Ink")
        a.box((0,4.79,.08),(2.48,.70,1.57),paint,.18)
        vents(a,(0,4.62,.92),1.78,3,.16)
        a.pipe([(-1.00,4.83,-.47),(-1.60,4.83,-.47),(-1.60,2.06,-.47),
                (-.85,2.06,-.47)],.14,"Copper")
        panel(a,(.73,3.14,.94),(.91,.64,.21),"Ink",rows=2)
    elif style in {"drum","sander","engine"}:
        if style=="drum":
            for x in (-1.75,1.75):
                a.rod((x,.49,.2),(x*.81,3.34,0),.30,"Slate")
            a.lathe((0,3.3,0),[(-1.62,1.41),(-1.32,1.91),(1.35,1.91),(1.72,1.64)],paint,(0,0,1),28)
            a.torus((0,3.3,1.76),1.53,.12,"Copper")
            a.rod((0,3.3,1.64),(0,3.3,1.82),1.37,"Ink",24)
        elif style=="sander":
            a.box((0,5,0),(2.55,9,2.12),"Slate",.23)
            a.box((0,5,1.12),(1.85,7.82,.27),"Ochre",.15)
            for j in range(10):
                a.box((0,1.70+j*.70,1.26),(1.62,.057,.05),"Ink",.018)
            a.box((0,9.43,0),(2.78,.39,2.26),paint,.12)
        else:
            a.box((0,2.28,0),(3.08,2.93,2.78),"Brick",.30)
            for x in (-1.05,1.05):
                for z in (-.99,-.32,.32,.99):
                    a.rod((x*.65,2.99,z),(x*1.63,4.52,z),.27,"Steel")
            a.box((0,4.5,0),(1.51,.39,2.54),"Copper",.13)
            a.torus((0,2,1.58),.94,.11,paint)
            vents(a,(0,2.9,1.48),1.38,3,.17)
        panel(a,(-1.53,1.3,1.62),(1.20,.75,.18),"Slate",rows=2)
    elif style in {"arc","laser","sonic"}:
        y = {"arc":7,"laser":6.7,"sonic":5.5}[style]
        radial = {"arc":1.62,"laser":1.34,"sonic":1.85}[style]
        a.box((0,2.13,0),(3.14,3.1,2.58),paint,.24)
        panel(a,(0,2.24,1.33),(2.47,1.09,.18),"Slate",glow)
        for side in (-1,1):
            a.rod((1.25*side,2.82,0),(radial*side,y-.18,0),.25,"Slate")
            a.rod((.62*side,3.65,.24),(radial*.84*side,y-.11,.24),.11,"Copper")
        a.lathe((0,y,0),[(-.55,radial*.66),(-.32,radial),(.17,radial),(.44,radial*.84)],
                "Slate",(0,0,1),26)
        a.torus((0,y,.46),radial*.86,.12,"Copper")
        a.torus((0,y,.51),radial*.64,.07,glow)
        a.rod((0,y,.30),(0,y,.55),radial*.45,"Screen",20)
        if style=="laser":
            a.rod((0,y,.39),(0,y,1.02),.25,"LightCyan")
        elif style=="sonic":
            for x in (-1.18,1.18):
                a.rod((x,y-1.45,.25),(x,y-1.45,.67),.23,"LightAmber")
        else:
            for z in (-1.03,1.03):
                wheels(a,-1.82,.57,z,.39,.31)
                wheels(a,1.82,.57,z,.39,.31)
    elif style in {"cnc","computer","nanobots"}:
        y = {"cnc":4.2,"computer":4.68,"nanobots":2.1}[style]
        width = {"cnc":6.05,"computer":5.16,"nanobots":5.44}[style]
        depth = {"cnc":3.99,"computer":2.62,"nanobots":3.43}[style]
        height = 2.72 if style=="nanobots" else y*1.77
        a.box((0,y,0),(width,height,depth),paint,.27)
        if style=="computer":
            for x in (-1.27,1.27):
                a.box((x,y,depth*.52),(2.12,height*.91,.16),"Slate",.13)
                for j in range(9):
                    a.box((x,1.61+j*.72,depth*.60),(1.69,.29,.11),"Ink",.058)
                    a.box((x+.56,1.61+j*.72,depth*.66),(.29,.072,.06),glow,.021)
            panel(a,(0,y+height*.51,depth*.20),(3.21,.65,.31),"Ink",glow)
        elif style=="cnc":
            a.box((-.55,y+.51,depth*.51),(3.85,3.58,.23),"Slate",.18)
            a.box((-.56,y+.51,depth*.57),(3.39,3.10,.09),"Glass",.11)
            a.rod((1.02,y-.12,depth*.61),(1.02,y+1.26,depth*.61),.07,"Copper")
            panel(a,(2.11,y+.29,depth*.56),(1.19,1.37,.25),"Ink",glow)
        else:
            a.lathe((0,3.54,0),[(-.24,1.63),(.24,1.63)],"Slate")
            a.orb((0,4.45,0),(2.76,2.29,2.76),"Glass")
            a.torus((0,3.83,0),1.35,.06,glow,axis=(0,1,0))
            for j in range(7):
                ang=math.tau*j/7
                a.box((.89*math.cos(ang),4.28+.25*math.sin(j),.89*math.sin(ang)),
                      (.20,.21,.18),glow,.04)
            panel(a,(0,1.91,depth*.54),(2.35,.82,.25),"Ink",glow)
    elif style=="robot":
        a.lathe((0,1.3,0),[(-.70,1.56),(-.36,1.80),(.23,1.75),(.66,1.18)],paint)
        joints=[(0,1.98,0),(-.67,4.73,.04),(1.34,6.44,.26),(2.74,5.18,.77)]
        for j,(start,end) in enumerate(zip(joints,joints[1:])):
            a.rod(start,end,.46-j*.06,"Copper" if j==0 else paint)
            a.orb(start,(1.31-j*.19,)*3,"Slate")
            a.rod((start[0],start[1],start[2]+.21),(start[0],start[1],start[2]+.61),.33-j*.04,"Steel")
        for z in (.53,1.03):
            a.box((2.85,4.89,z),(.24,.72,.19),"Ink",.05)
        panel(a,(0,1.13,1.43),(2.11,.53,.18),"Ink",glow)
    elif style in {"plasma","fusion","gravity","energy","blackhole","battery","infinity","reality","chrono"}:
        exotic(a,style,paint,glow)
    else:
        raise ValueError(style)
    return a


def exotic(a, style, paint, glow):
    if style in {"plasma","fusion","gravity","energy"}:
        y,rad = {"plasma":(3.25,1.48),"fusion":(4.44,1.88),
                 "gravity":(4.90,1.94),"energy":(5.42,1.61)}[style]
        color = {"plasma":"LightViolet","fusion":"LightAmber","gravity":"LightCyan","energy":"LightAmber"}[style]
        for t in (-1,1):
            pos=(0,y+t*(y-.83),0)
            a.lathe(pos,[(-.34,rad*.71),(-.17,rad*1.13),(.18,rad*1.13),(.36,rad*.73)],"Slate")
            a.torus(pos,rad*1.015,.05,color,axis=(0,1,0))
        for j in range(4):
            ang=j*math.tau/4+math.pi/4
            x,z=math.cos(ang)*rad, math.sin(ang)*rad
            a.rod((x,.96,z),(x,y*2-1,z),.16,"Copper" if style!="gravity" else "Steel")
            for h in (1.59,y*2-1.73):
                a.lathe((x,h,z),[(-.18,.28),(.18,.28)],paint)
        if style=="energy":
            a.rod((0,1.04,0),(0,y*2-.87,0),.40,color)
            for j in range(1,8):
                a.torus((0,1+j*1.12,0),rad*.86,.081,"Copper" if j%2 else color,axis=(0,1,0))
        elif style=="gravity":
            a.lathe((0,y,0),[(-y+.95,rad*.81),(y-.93,rad*.81)],"Glass",sides=24)
            for j in range(3):
                a.orb((.23*math.sin(j*3),2.7+j*2.1,.05),(.92,1.04,.92),color,6,13)
        else:
            a.orb((0,y,0),(rad*1.30,rad*1.44,rad*1.30),color,8,18)
            for j in (-1,1):
                a.torus((0,y,0),rad*.88,.09,"Copper",axis=(j*.72,.59,.20))
            a.lathe((0,y,0),[(-y+.86,rad*.97),(y-.86,rad*.97)],"Glass",sides=28)
        panel(a,(0,1.42,1.47),(2.32,.72,.22),"Ink",color)
    elif style=="blackhole":
        a.box((0,1.65,0),(3.51,2.21,2.72),paint,.23)
        for side in (-1,1):
            a.rod((side*.96,2.16,0),(side*1.99,5.55,0),.33,"Slate")
        a.orb((0,5.26,0),(2.39,2.39,2.39),"Rubber",9,22)
        a.torus((0,5.26,0),2.1,.18,"Copper",axis=(.20,.72,.69))
        a.torus((0,5.26,0),1.68,.072,glow,axis=(.20,.72,.69))
        a.torus((0,5.26,0),1.27,.064,"LightAmber",axis=(-.42,.22,1))
        panel(a,(0,1.56,1.45),(2.33,.76,.26),"Ink",glow)
    elif style=="reality":
        for j in range(3):
            ang=math.tau*j/3+.3
            x,z=math.cos(ang)*2.05,math.sin(ang)*2.05
            a.rod((x,.54,z),(x*.73,6.64,z*.73),.24,"Slate")
            a.rod((x*1.04,1.1,z*1.04),(x*.77,5.98,z*.77),.058,glow)
        for j in range(3):
            a.torus((0,4.52,0),2.09+j*.15,.064,
                    ("Copper","Violet","LightCyan")[j],axis=(math.sin(j*2.1),.43,math.cos(j*2.1)))
        panel(a,(0,1.25,1.32),(2.26,.72,.18),"Ink",glow)
    elif style=="chrono":
        a.box((0,5.33,-.28),(5.26,9.3,1.86),"Walnut",.31)
        for x in (-2.20,2.20):
            a.box((x,5.15,.79),(.38,8.49,.19),"Copper",.07)
        a.box((0,2.82,.72),(3.16,3.66,.09),"Screen",.08)
        a.rod((0,7.4,.72),(0,7.4,1.32),1.80,"Ivory",28)
        a.torus((0,7.4,1.39),1.69,.12,"Copper")
        for j in range(12):
            ang=j*math.tau/12
            a.box((1.47*math.sin(ang),7.4+1.47*math.cos(ang),1.43),(.105,.19,.08),"Ink",.035,(0,0,-ang))
        a.box((.26,7.51,1.48),(.68,.082,.073),"Slate",.025,(0,0,.36))
        a.box((-.09,7.73,1.49),(.071,.79,.09),"Copper",.024,(0,0,.25))
        a.box((0,10.05,-.08),(5.06,.32,2.22),"Copper",.11)
    elif style=="battery":
        for x in (-1.33,1.33):
            for z in (-.67,.67):
                a.lathe((x,4.12,z),[(-2.84,.41),(-2.55,.59),(2.61,.59),(2.88,.42)],"Ink")
                for h in (1.61,3.5,5.1,6.7):
                    a.torus((x,h,z),.57,.078,"Copper" if h in (1.61,6.7) else glow,axis=(0,1,0))
                a.box((x,4.12,z+.56),(.12,3.52,.07),glow,.035)
        a.box((0,7.43,0),(4.15,.39,3.19),paint,.16)
        panel(a,(0,1.16,1.34),(2.24,.61,.23),"Ink",glow)
    else:
        for side in (-1,1):
            x=side*2.82
            a.rod((x*.68,.49,0),(x,3.48,0),.27,"Steel")
            a.torus((x,4.75,0),2.24,.34,paint,sides=40)
            a.torus((x,4.75,.17),2.26,.11,"Copper",sides=40)
            a.torus((x,4.75,.26),1.91,.085,glow if side==1 else "LightCyan",sides=40)
            a.rod((x,4.75,-.04),(x,4.75,.04),1.83,"Glass",32)
            for k in range(8):
                ang=k*math.tau/8
                a.box((x+2.45*math.cos(ang),4.75+2.45*math.sin(ang),.20),
                      (.39,.21,.48),"Slate",.085,(0,0,ang))
        panel(a,(0,1.27,1.31),(2.39,.66,.23),"Ink",glow)


def build_converter():
    a = create("C00", "Brilho-Mática", "machines")
    base(a,"Copper",6.0,3.56)
    a.box((0,4.49,-.14),(5.85,8.27,3.35),"Petrol",.40)
    a.box((0,4.55,1.64),(5.17,7.53,.24),"Ink",.19)
    for x in (-2.55,2.55):
        a.box((x,4.51,1.79),(.27,6.97,.25),"Copper",.085)
        a.box((x,4.53,1.94),(.080,5.96,.054),"LightAmber",.024)
        for y in (1.42,7.81):
            bolt(a,x,y,1.99,.089)
    a.box((0,6.55,1.79),(4.83,2.97,.22),"Copper",.16)
    a.box((0,6.55,1.92),(4.50,2.64,.11),"Screen",.12)
    for j in range(4):
        a.box((-1.28+j*.58,6.42+j*.082,1.986),(.35,.36+j*.14,.032),"LightCyan",.014)
    a.box((0,2.04,1.85),(4.40,1.64,.27),"Slate",.14)
    a.box((0,1.29,2.14),(4.42,.23,.88),"Steel",.10)
    a.box((0,9.42,1.23),(6.27,1.66,.74),"Ink",.16)
    a.box((0,10.24,1.33),(6.68,.23,.94),"Copper",.082)
    for side in (-1,1):
        x=side*2.86
        a.pipe([(x,7.19,-1.2),(x,8.71,-1.2),(side*2.39,8.71,-1.2)],.14,"Copper")
    a.box((-1.35,4.14,1.91),(1.75,.76,.30),"Slate",.09)
    a.torus((1.30,4.10,2.08),.65,.093,"Copper")
    return a


UPGRADES = ["Prensa de fichas","Refinaria","Motor a vapor","Cofre de rendimento",
            "Acelerador","Soprador turbo","Bobina de faíscas","Motor crono"]


def build_upgrade(i, title):
    a = create(f"{'R' if i<4 else 'S'}{i%4+1:02}",title,"machines")
    warm = i<4
    paint = "Copper" if warm else "Petrol"
    color = "LightAmber" if warm else "LightCyan"
    base(a,paint,3.9,3.25)
    if i == 0:
        for x in (-1.37,1.37):
            a.box((x,3.01,0),(.38,5.11,.52),"Slate",.09)
        a.box((0,5.59,0),(3.50,.52,1.71),paint,.14)
        a.rod((0,5.43,0),(0,2.62,0),.22,"Steel")
        a.box((0,2.53,0),(2.56,.35,1.62),"Copper",.10)
        for j in range(3):
            a.rod((j*.70-.70,1.37,.23),(j*.70-.70,1.48,.23),.27,color)
    elif i == 1:
        for y in (1.62,5.16):
            a.lathe((0,y,0),[(-.27,1.50),(.27,1.54)],"Slate")
            a.torus((0,y+.12,0),1.45,.07,paint,axis=(0,1,0))
        a.lathe((0,3.39,0),[(-1.64,1.29),(1.64,1.29)],"Glass",sides=24)
        a.rod((0,1.79,0),(0,4.98,0),.34,color)
        for x in (-1.17,1.17):
            a.rod((x,1.72,.37),(x,5.15,.37),.12,"Steel")
    elif i == 2:
        a.lathe((0,2.60,0),[(-1.23,.75),(-.93,1.19),(.93,1.19),(1.23,.77)],"Brick",(1,0,0),21)
        for x in (-.79,.79):
            a.torus((x,2.60,0),1.18,.10,"Copper",axis=(1,0,0))
        a.pipe([(.54,3.65,0),(.54,5.06,0),(-.56,5.06,0),(-.56,4.32,0)],.20,"Copper")
        panel(a,(-.03,2.56,1.18),(1.04,.63,.20),"Ink",color,2)
    elif i == 3:
        a.box((0,2.58,0),(3.38,4.15,2.81),"Indigo",.22)
        a.box((0,2.75,1.47),(2.89,3.57,.26),"Slate",.14)
        a.torus((0,2.74,1.66),1.04,.13,"Copper")
        for j in range(3):
            ang=j*math.tau/3+.22
            a.rod((0,2.74,1.75),(.77*math.cos(ang),2.74+.77*math.sin(ang),1.75),.078,"Steel")
        a.rod((0,2.74,1.57),(0,2.74,1.86),.21,"Copper")
    elif i == 4:
        a.box((0,2.62,0),(2.54,4.23,2.26),"Petrol",.24)
        panel(a,(0,3.45,1.19),(2.05,1.18,.19),"Slate",color,4)
        a.rod((0,4.53,0),(0,5.56,0),.26,"Copper")
        a.torus((0,5.41,0),.37,.086,color,axis=(0,1,0))
    elif i == 5:
        a.box((0,2.08,-.20),(1.11,3.46,1.37),paint,.16)
        a.rod((0,3.9,-.38),(0,3.9,.18),1.62,"Ink",28)
        cooling_fan(a,3.9,.40,1.66,"Petrol")
        fan_blades(a,3.9,.43,1.51,"Copper")
        for x in (-1,1):
            a.rod((x*.96,.48,.38),(x*1.17,2.77,-.22),.19,"Copper")
    elif i == 6:
        a.rod((0,1.0,0),(0,5.79,0),.38,"Slate")
        for j in range(9):
            a.torus((0,1.68+j*.38,0),.65,.085,"Copper",axis=(0,1,0))
        a.lathe((0,5.58,0),[(-.22,.85),(.19,.87),(.28,.65)],paint)
        a.torus((0,5.85,0),.69,.078,color,axis=(0,1,0))
    else:
        a.box((0,4.25,-.13),(3.25,7.48,1.65),"Walnut",.22)
        a.box((0,3.52,.79),(2.36,4.10,.13),"Ink",.10)
        a.rod((0,6.35,.75),(0,6.35,1.09),1.28,"Ivory",24)
        a.torus((0,6.35,1.13),1.17,.09,"Copper")
        for j in range(12):
            ang=j*math.tau/12
            a.box((math.sin(ang)*.98,6.35+math.cos(ang)*.98,1.18),(.078,.14,.04),"Slate",.02,(0,0,-ang))
        a.box((0,6.60,1.24),(.075,.62,.057),"Slate",.02,(0,0,-.34))
        a.box((.22,6.35,1.24),(.48,.064,.057),"Copper",.02,(0,0,-.18))
        a.torus((0,8.08,0),.69,.11,paint,axis=(0,1,0))
    return a


def build_tool(i, title):
    a = create(f"T{i:02}",title,"tools")
    if i==1:
        rng = random.Random(79)
        for row in range(3):
            points, faces = [],[]
            off=row*.041
            count=11
            for side in (0,1):
                for x in range(count):
                    xx=-.87+1.74*x/(count-1)
                    for z in range(6):
                        zz=-.59+1.18*z/5
                        wave=.056*math.sin(zz*4+xx*5)+.034*math.sin(xx*8)
                        points.append((xx+(row-1)*.035,off+wave+side*.031,zz))
            layer=count*6
            for x in range(count-1):
                for z in range(5):
                    n=x*6+z
                    faces.extend([(n,n+1,n+7,n+6),(layer+n,layer+n+6,layer+n+7,layer+n+1)])
            outline=[i*6 for i in range(count)]+[(count-1)*6+j for j in range(1,6)]
            outline+=[i*6+5 for i in reversed(range(count-1))]+[j for j in range(4,0,-1)]
            for j,n in enumerate(outline):
                m=outline[(j+1)%len(outline)]
                faces.append((n,m,layer+m,layer+n))
            a.mesh("Linen" if row!=1 else "Paper",points,faces)
        for z in (-.48,.49):
            for j in range(16):
                x=-.76+j*.10
                y=.117+.056*math.sin(z*4+x*5)+.034*math.sin(x*8)
                a.rod((x,y,z),(x+.054,y+rng.uniform(-.01,.01),z),.010,"Accent",6)
    elif i==2:
        a.box((0,-.07,0),(1.65,.63,1.15),"Ochre",.24)
        a.box((0,.24,0),(1.63,.19,1.13),"Accent",.15)
        a.box((0,.34,0),(1.47,.06,.98),"Teal",.095)
        rng=random.Random(24)
        for j in range(34):
            x=rng.uniform(-.68,.68)
            yy=rng.uniform(-.30,.12)
            r=rng.uniform(.017,.046)
            a.orb((x,yy,.556),(2*r,2*r,.039),"Walnut",4,7)
            if j<23:
                a.orb((x,.375,rng.uniform(-.43,.43)),(r*2,.029,r*2),"Olive",4,7)
    elif i in (3,4):
        y=.06 if i==3 else .42
        z=-.22 if i==3 else -.54
        radius=.92 if i==3 else .98
        a.spin=(0,y,z)
        a.lathe((0,y,z),[(-.22,radius*.94),(-.18,radius),(-.025,radius),(.09,radius*.91)],
                "Linen" if i==4 else "Slate",(0,0,1),28,"Rotor")
        a.torus((0,y,z-.14),radius*.82,.07,"Ivory" if i==4 else "Accent",group="Rotor")
        a.rod((0,y,z),(0,y,z+.26),radius*.66,"Ink",22)
        for j in range(18):
            ang=j*math.tau/18
            rr=radius*.83
            a.box((math.cos(ang)*rr,y+math.sin(ang)*rr,z-.21),(.17,.048,.053),
                  "Steel" if i==3 else "Paper",.019,(0,0,ang),"Rotor")
        if i==3:
            a.rod((0,y,z+.18),(0,y,z+.52),.41,"Accent",18)
            a.torus((0,y,z+.46),.38,.055,"Copper")
            a.box((0,-.23,.38),(.65,.51,.71),"Rubber",.16,(.17,0,0))
        else:
            a.box((0,.33,.09),(.81,.66,1.08),"Accent",.20)
            a.box((0,-.61,.29),(.55,1.64,.52),"Ink",.15,(-.20,0,0))
            a.box((0,-1.31,.44),(.79,.33,.66),"Accent",.11)
            for side in (-1,1):
                for j in range(5):
                    a.box((side*.40,.30,.16+j*.107),(.045,.20,.047),"Slate",.012,(.23,0,0))
            a.box((0,-.39,.02),(.35,.28,.11),"Copper",.05,(.25,0,0))
    elif i==5:
        a.spin=(0,1.28,0)
        a.rod((0,-1.07,0),(0,.67,0),.26,"Ink",16)
        a.box((0,-.55,.01),(.57,1.06,.43),"Accent",.16,(-.13,0,0))
        for y in (-.98,-.61,-.29,.62):
            a.torus((0,y,0),.29,.048,"Copper",axis=(0,1,0),sides=20)
        for side in (-1,1):
            a.rod((side*.20,.41,-.05),(side*.61,1.28,-.05),.106,"Ivory")
            a.rod((side*.61,1.28,-.05),(side*.40,1.82,-.05),.081,"Ivory")
            a.rod((side*.27,.10,-.05),(side*.32,.69,-.05),.044,"LightCyan")
        a.rod((0,1.28,.10),(0,1.28,-.30),.57,"Slate",20,"Rotor")
        a.torus((0,1.28,-.33),.52,.083,"Accent",group="Rotor")
        a.orb((0,1.28,-.39),(.82,.82,.45),"Crystal",7,15,"Rotor")
        a.box((0,-.18,.26),(.36,.41,.11),"Screen",.062)
        for j in range(4):
            a.box((-.106+j*.074,-.24+j*.020,.326),(.043,.065+j*.037,.025),"LightCyan",.008)
    else:
        a.spin=(0,.86,-.37)
        a.box((0,-.58,.19),(.55,1.43,.53),"Rubber",.14,(-.23,0,0))
        a.box((0,-1.16,.37),(.76,.36,.65),"Accent",.11)
        a.box((0,.38,.16),(.94,.91,1.02),"Slate",.19)
        for side in (-1,1):
            a.box((side*.45,.37,.22),(.18,.56,.67),"Accent",.083)
            for j in range(3):
                a.box((side*.555,.29+j*.142,.25),(.053,.059,.43),"LightViolet",.019)
        a.lathe((0,.86,-.21),[(-.49,.72),(-.32,.82),(.26,.61)],"Ink",(0,0,1),20)
        for j in range(5):
            ang=j*math.tau/5
            a.box((.67*math.cos(ang),.86+.67*math.sin(ang),-.63),(.31,.13,.22),
                  "Copper",.055,(0,0,ang),"Rotor")
        a.torus((0,.86,-.69),.54,.07,"LightViolet",group="Rotor")
        a.orb((0,.86,-.546),(.82,.82,.49),"CrystalDark",8,16,"Rotor")
        a.box((0,.23,.70),(.56,.32,.076),"Screen",.055)
        a.box((0,.234,.749),(.32,.076,.022),"LightViolet",.013)
    return a


def specimen(key, title, radius, raw=False):
    a=create(key,title,"props")
    rng=random.Random(513)
    sides=8 if not raw else 11
    rings=[(-.86,.075),(-.19,.91),(.15,1.0),(.54,.63),(.65,.41)]
    if raw:
        rings=[(-.86,.40),(-.46,.85),(.01,1),(.55,.83),(.81,.35)]
    points=[]
    for row,(height,width) in enumerate(rings):
        for j in range(sides):
            angle=math.tau*j/sides+(.11 if row%2 else 0)
            r=radius*width*(rng.uniform(.78,1.17) if raw else 1)
            y=height*radius+(rng.uniform(-.12,.12)*radius if raw else 0)
            points.append((r*math.cos(angle),y,r*math.sin(angle)))
    colors=("Stone","StoneWarm","StoneDark") if raw else ("Crystal","CrystalLight","CrystalDark")

    def facet(color, corners):
        count=len(corners)
        inset=[tuple(v*.968 for v in point) for point in corners]
        faces=[tuple(range(count)),tuple(reversed(range(count,count*2)))]
        faces.extend((j,(j+1)%count,(j+1)%count+count,j+count) for j in range(count))
        a.mesh(color,corners+inset,faces)

    for band in range(len(rings)-1):
        for j in range(sides):
            slow=band*sides+j
            high=band*sides+(j+1)%sides
            color=colors[(band+2*j)%len(colors)]
            next_row=j+sides+band*sides
            adjacent=high+sides
            facet(color,[points[k] for k in (slow,high,adjacent)])
            facet(color,[points[k] for k in (slow,adjacent,next_row)])
    facet(colors[2], list(reversed(points[:sides])))
    facet(colors[1], points[-sides:])
    return a


def props():
    a=create("P01","Bancada de lapidação","props")
    for x in (-9.6,9.6):
        for z in (-5.1,5.1):
            a.box((x,1.30,z),(1.26,2.68,1.26),"Walnut",.16)
            a.box((x,.31,z),(1.37,.55,1.37),"Ink",.09)
            bolt(a,x,1.44,z+(.63 if z>0 else -.63),.16)
    for z in (-5.29,5.29):
        a.box((0,2.35,z),(20.4,.54,.63),"Walnut",.11)
    a.box((0,2.93,0),(24.8,1.02,14.73),"Oak",.30)
    a.box((0,3.45,0),(24.49,.14,14.48),"Walnut",.085)
    a.box((0,3.56,0),(22.4,.12,12.32),"Petrol",.088)
    for x in (-10.2,10.2):
        for z in (-5.6,5.6):
            a.lathe((x,3.63,z),[(-.06,.39),(.06,.39)],"Copper")
    a.box((0,2.94,7.49),(24,.68,.15),"Ink",.06)

    a=create("P02","Furgão do Museu","props")
    a.box((0,2.16,0),(7.81,.59,13.9),"Ink",.20)
    a.box((0,4.64,-4.93),(7.65,4.55,4.92),"Petrol",.53)
    a.box((0,3.77,-6.83),(7.44,2.49,2.02),"Petrol",.41)
    a.box((0,5.68,-7.05),(6.15,1.38,.18),"Glass",.19,(.18,0,0))
    a.box((0,3.83,-7.89),(4.25,1.22,.17),"Ink",.18)
    vents(a,(0,3.47,-7.98),3.78,4,.21)
    a.box((0,2.64,-7.99),(8.01,.43,.50),"Steel",.13)
    a.box((0,6.05,2.28),(7.69,6.88,8.69),"Ivory",.39)
    a.box((0,9.54,2.28),(7.63,.29,8.58),"Petrol",.13)
    a.box((0,2.67,6.74),(7.51,.48,.33),"Steel",.10)
    for x in (-1,1):
        a.box((x*2.85,4.14,-7.86),(1.04,.75,.20),"Ink",.14)
        a.box((x*2.85,4.16,-8.00),(.83,.52,.07),"LightWhite",.12)
        a.box((x*3.80,5.72,-4.99),(.15,1.18,2.53),"Glass",.15)
        a.box((x*3.89,4.62,-4.24),(.09,.13,.51),"Steel",.041)
        a.box((x*3.89,3.59,2.28),(.073,.59,8.16),"Petrol",.061)
        a.box((x*3.91,4.00,2.25),(.059,.09,8.08),"Copper",.031)
        a.box((x*2.85,2.93,6.63),(.85,.39,.19),"Brick",.085)
        a.box((x*3.97,5.50,-6.49),(.52,.69,.23),"Slate",.10)
        for z in (-5.16,4.42):
            wheels(a,x*3.88,1.35,z,1.48,.83)

    a=create("P03","Pedestal de exposição","props")
    a.box((0,.30,0),(8.32,.54,8.24),"Ink",.23)
    a.box((0,1.65,0),(7.78,2.36,7.72),"Petrol",.26)
    a.box((0,2.90,0),(8.46,.23,8.36),"Copper",.11)
    a.box((0,3.08,0),(8.06,.21,8.03),"Ivory",.10)
    for side in (-1,1):
        for z in (-3.86,3.86):
            a.lathe((side*3.86,3.23,z),[(-.06,.22),(.13,.19)],"Copper",sides=8)
    a.torus((0,3.20,0),2.30,.055,"Copper",axis=(0,1,0))

    a=create("P04","Balcão modular do laboratório","props")
    a.box((0,.36,0),(17.65,.68,3.60),"Slate",.16)
    for c in range(4):
        x=(c-1.5)*4.29
        a.box((x,1.87,0),(4.17,2.98,3.66),"Ivory",.16)
        for y in (1.33,2.47):
            a.box((x,y,1.86),(3.81,.96,.10),"Steel",.089)
            a.rod((x-.77,y+.12,2.00),(x+.77,y+.12,2.00),.067,"Ink",10)
    a.box((0,3.58,0),(18.08,.39,4.05),"Slate",.16)
    a.box((0,3.65,2.02),(17.42,.083,.07),"LightCyan",.03)

    a=create("P05","Estante técnica da oficina","props")
    for x in (-4.73,4.73):
        for z in (-1.28,1.28):
            a.box((x,4.14,z),(.25,8.18,.25),"Slate",.062)
    for y in (.59,3.09,5.61,8.09):
        a.box((0,y,0),(9.68,.26,2.74),"Walnut",.10)
    for y in (1.17,3.67,6.19):
        for x,paint in ((-2.89,"Petrol"),(-.45,"Ochre"),(2.54,"Brick")):
            a.box((x,y,0),(1.91,.91,1.61),paint,.15)
            a.box((x,y+.47,0),(1.99,.12,1.71),"Slate",.058)
            a.box((x,y+.17,.84),(.63,.17,.09),"Steel",.037)

    a=create("P06","Vaso facetado","props")
    a.lathe((0,.83,0),[(-.83,.66),(-.72,.79),(.55,.985),(.73,.91),(.83,.83)],"Brick",sides=12)
    a.lathe((0,1.61,0),[(-.13,.83),(.02,1.02),(.13,1.02)],"Paper",sides=12)
    a.box((0,1.74,0),(1.12,.08,1.02),"StoneDark",.08)
    for pos,color in (((-.31,2.23,.1),"Leaf"),((.34,2.42,.13),"Olive"),((.02,2.92,-.11),"LeafLight")):
        a.orb(pos,(1.42,1.21,1.45),color,5,8)

    a=create("P07","Arquivo refrigerado do porão","props")
    a.box((0,4.86,0),(3.8,9.3,2.68),"Ink",.23)
    a.box((0,5.03,1.40),(3.38,8.72,.22),"Slate",.17)
    for y in [1.27+j*.83 for j in range(10)]:
        a.box((0,y,1.56),(2.83,.61,.14),"Indigo",.082)
        a.box((-.98,y,1.64),(.36,.09,.05),"LightViolet",.018)
        vents(a,(.49,y-.12,1.66),1.17,3,.09)

    specimen("P08","Diamante facetado do museu",2.23)
    specimen("P09","Minério bruto de estudo",3.97,True)
    a=create("P10","Luminária industrial","props")
    a.box((0,0,0),(10.5,.44,.78),"Slate",.14)
    a.box((0,-.235,0),(9.87,.09,.47),"LightWhite",.035)
    for x in (-4.85,4.85):
        a.box((x,.11,0),(.42,.60,.94),"Copper",.10)


def pack_for(asset):
    if asset.key.startswith("M"):
        i=int(asset.key[1:])
        return next(name for limit,name in ((6,"01_Casa"),(12,"02_Garagem"),(18,"03_Oficina"),
                    (25,"04_Laboratorio"),(32,"05_Porao")) if i<=limit)
    return {"machines":"06_BrilhoMatica","tools":"07_Ferramentas","props":"08_Cenario"}[asset.pack]


def z_up(pos):
    return Vector((pos[0],-pos[2],pos[1]))


def bounds(points):
    lo=tuple(min(point[i] for point in points) for i in range(3))
    hi=tuple(max(point[i] for point in points) for i in range(3))
    return lo,hi


def solid_object(key, geom, color, center):
    mesh=bpy.data.meshes.new(key)
    mesh.from_pydata([z_up(v)-z_up(center) for v in geom.points],[],geom.faces)
    mesh.validate()
    edit=bmesh.new()
    edit.from_mesh(mesh)
    bmesh.ops.recalc_face_normals(edit,faces=list(edit.faces))
    edit.to_mesh(mesh)
    edit.free()
    mesh.update()
    mesh.calc_loop_triangles()
    mesh.materials.append(material(color))
    return bpy.data.objects.new(key,mesh)


def write_collection():
    scene=bpy.context.scene
    scene.name="Acervo • Oficina do Diamante"
    scene.unit_settings.system="METRIC"
    scene.unit_settings.scale_length=.28
    by_pack=defaultdict(list)
    for asset in ASSETS:
        by_pack[pack_for(asset)].append(asset)
    lookup={}
    manifest={}
    for pack,pieces in sorted(by_pack.items()):
        container=bpy.data.collections.new(pack.replace("_"," • ",1))
        scene.collection.children.link(container)
        export_objects=[]
        for j,asset in enumerate(pieces):
            pack_shift=(j%4*19,0,-(j//4)*19)
            stage_shift=(pack_shift[0],0,-int(pack[:2])*57+pack_shift[2])
            collection=bpy.data.collections.new(f"{asset.key} • {asset.title}")
            container.children.link(collection)
            entry={"name":asset.title,"pack":pack,"parts":[]}
            if asset.spin is not None:
                entry["spin"]=asset.spin
            manifest[asset.key]=entry
            lookup[asset.key]=[]
            for (group,color),geom in sorted(asset.geo.items()):
                name=f"{asset.key}_{group}_{color}"
                lo,hi=bounds(geom.points)
                size=tuple(round(hi[i]-lo[i],5) for i in range(3))
                center=tuple(round((hi[i]+lo[i])*.5,5) for i in range(3))
                obj=solid_object(name,geom,color,center)
                triangles=len(obj.data.loop_triangles)
                if not 0<triangles<=20000 or min(size)<=0:
                    raise ValueError(f"Invalid mesh {name}: {triangles}, {size}")
                obj.location=z_up(Vector(center)+Vector(pack_shift))
                obj["asset_key"]=asset.key
                obj["group"]=group
                obj["color"]=color
                collection.objects.link(obj)
                export_objects.append((obj,stage_shift,center))
                lookup[asset.key].append((obj,center))
                entry["parts"].append({"mesh":name,"center":center,"size":size,"color":color,
                                       "group":group,"triangles":triangles})
        bpy.ops.object.select_all(action="DESELECT")
        for obj,_,_ in export_objects:
            obj.select_set(True)
        bpy.ops.export_scene.gltf(filepath=str(EXPORT/f"{pack}.glb"),export_format="GLB",
                                  export_yup=True,export_apply=True,use_selection=True)
        for obj,shift,center in export_objects:
            obj.location=z_up(Vector(center)+Vector(shift))
    bpy.ops.object.select_all(action="SELECT")
    bpy.ops.export_scene.gltf(filepath=str(EXPORT/"Oficina_do_Diamante.glb"),export_format="GLB",
                              export_yup=True,export_apply=True,use_selection=True)
    bundle={"palette":PALETTE,"assets":manifest,"units":"studs","front":"+Z"}
    (EXPORT/"manifesto.json").write_text(json.dumps(bundle,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
    return lookup


def render_set(lookup,name,file,objects,camera,target,ortho,size):
    scene=bpy.data.scenes.new(name)
    for key,offset,scale,turn in objects:
        collection=bpy.data.collections.new(key+" • render")
        scene.collection.children.link(collection)
        spin=Euler((0,0,turn),"XYZ").to_matrix()
        for source,center in lookup[key]:
            ob=source.copy()
            collection.objects.link(ob)
            ob.location=z_up(offset)+spin@z_up(center)*scale
            ob.scale=(scale,)*3
            ob.rotation_euler.z=turn
    stage=Asset("stage","Estúdio","render")
    stage.box((0,-.76,0),(160,1.50,160),"Slate",.20)
    ground=solid_object("Piso de apresentação",stage.geo[("Body","Slate")],"Slate",(0,0,0))
    scene.collection.objects.link(ground)
    scene.world=bpy.data.worlds.new(name+" • ambiente")
    scene.world.use_nodes=True
    scene.world.node_tree.nodes.get("Background").inputs[0].default_value=(.15,.21,.28,1)
    scene.world.node_tree.nodes.get("Background").inputs[1].default_value=.49
    for label,pos,power,light_size,color in (
            ("Suave principal",(-16,-21,26),6600,19,(1,.83,.67)),
            ("Preenchimento",(19,-9,17),5100,16,(.64,.89,1)),
            ("Recorte",(-4,13,22),8100,13,(.55,.81,1)),
            ("Frontal",(0,-24,13),2600,11,(1,.76,.54))):
        data=bpy.data.lights.new(label,"AREA")
        data.energy=power
        data.shape="DISK"
        data.size=light_size
        data.color=color
        light=bpy.data.objects.new(label,data)
        scene.collection.objects.link(light)
        light.location=pos
        light.rotation_euler=(Vector(target)-light.location).to_track_quat("-Z","Y").to_euler()
    data=bpy.data.cameras.new(name)
    data.type="ORTHO"
    data.ortho_scale=ortho
    data.clip_end=1000
    view=bpy.data.objects.new("Câmera",data)
    scene.collection.objects.link(view)
    view.location=camera
    view.rotation_euler=(Vector(target)-view.location).to_track_quat("-Z","Y").to_euler()
    scene.camera=view
    scene.render.engine="CYCLES"
    scene.cycles.samples=20
    scene.cycles.use_denoising=True
    scene.render.resolution_x,scene.render.resolution_y=size
    scene.render.resolution_percentage=100
    scene.view_settings.view_transform="AgX"
    scene.render.image_settings.file_format="PNG"
    scene.render.filepath=str(ROOT/file)
    return scene


def author():
    bpy.ops.wm.read_factory_settings(use_empty=True)
    EXPORT.mkdir(parents=True,exist_ok=True)
    config=(ROOT.parent/"src"/"Config.luau").read_text(encoding="utf-8-sig")
    for i,(title,area,style) in enumerate(re.findall(r'\{Name="([^"]+)",.*?Area=(\d+),Style="([^"]+)"',config),1):
        build_machine(i,title,style,int(area))
    assert len(ASSETS)==32
    for i,title in enumerate(re.findall(r'\{Name="([^"]+)",Emoji=',config.split("C.Areas=")[0]),1):
        build_tool(i,title)
    assert len(ASSETS)==38
    build_converter()
    for i,title in enumerate(UPGRADES):
        build_upgrade(i,title)
    props()
    lookup=write_collection()
    hero=render_set(lookup,"01 • Bancada e conversora","bancada.png",[
        ("P01",(0,0,0),.89,0),("P09",(-.7,6.39,.55),.90,.39),
        ("C00",(13.1,0,-6.5),.99,-.18),("S02",(7.2,0,-8.9),.93,0),
        ("R02",(19.05,0,-7.1),.94,-.18),("M04",(-12.50,0,-4.13),.91,.08),
        ("T04",(-5.20,4.56,4.02),1.18,-.58),("T05",(5.09,4.27,4.41),1.22,.19),
        ("P06",(-12.86,0,4.33),.94,0),("P03",(9.2,0,6.1),.64,0),
        ("P08",(9.2,3.37,6.1),.62,.23)],(22,-43,23),(3.25,1.4,4.18),40,(1440,954))
    tools=[(f"T{i:02}",((i-3.5)*3.28,2.34,0),1.45,.20 if i%2 else -.38) for i in range(1,7)]
    render_set(lookup,"02 • Seis ferramentas","ferramentas.png",tools,
               (3.4,-30,11),(0,0,2.2),21.6,(1400,715))
    machines=[(key,((j%4-1.5)*7.75,0,-(j//4)*10.4),.83,.12 if j%2 else -.18)
              for j,key in enumerate(("M04","M08","M15","M23","M25","M26","M28","M32"))]
    render_set(lookup,"03 • Máquinas das cinco áreas","maquinas.png",machines,
               (16,-44,29),(0,4.2,4.0),34,(1438,942))
    bpy.context.window.scene=hero
    bpy.ops.wm.save_as_mainfile(filepath=str(ROOT/"Oficina do Diamante.blend"),compress=True)
    if "--renders" in sys.argv:
        for scene in bpy.data.scenes:
            if scene.camera:
                bpy.context.window.scene=scene
                bpy.ops.render.render(write_still=True)
    print(f"Oficina: {len(ASSETS)} modelos em {len(set(map(pack_for,ASSETS)))} arquivos GLB.")


if __name__=="__main__":
    author()
