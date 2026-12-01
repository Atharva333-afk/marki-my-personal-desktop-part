#!/usr/bin/env python3
"""Check the one-servo clock CAD, its ratchet motion, and all five outputs."""
import argparse
from dataclasses import dataclass
from itertools import combinations, product
from math import cos, radians, sin
from pathlib import Path
import sys
from tempfile import TemporaryDirectory

import numpy as np

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "verification"))
from verify_design import command, load_dials, offset_z, read_solid, transform, translate, volume_overlap

PARTS = (
    "cradle", "rear_base", "rear_keeper", "rear_pusher", "cable_puller", "top_base",
    "top_keeper", "top_pusher", "yoke", "servo_mount", "driver", "pawl",
    "pawl_spacer", "shaft", "lobe", "ratchet", "detent", "journal", "dial",
    "spacer_short", "spacer_left", "spacer_right", "servo_fit",
)
WHEEL = np.array(((0,0,1), (1,0,0), (0,1,0)))
TOP = ((-1,0,0), (0,0,1), (0,1,0))
FLIP = ((1,0,0), (0,-1,0), (0,0,-1))


def rot(a):
    c, s = cos(radians(a)), sin(radians(a))
    return np.array(((c,-s), (s,c)))


def rz(a):
    out = np.eye(3)
    out[:2,:2] = rot(a)
    return out


def lift(d, q):
    return max(0, d["cam_tip"]+d["cam_offset"]*cos(radians(d["cam_heading"]+q+90))
               -d["cam_base"]-d["cam_slack"])


def strokes(d, q, phase):
    reach = [max(d["lobebase"], d["lobe_nose"]+d["lobe_center_r"]*cos(radians(phase-(i+1)*60)))
             for i in range(5)]
    return [max(0, lift(d,q)+r-d["lobe_r"]-d["drum_gap"]) for r in reach]


class Ratchet:
    """Pin-on-ramp contact with a pivoting pawl and the CAD tooth profile."""
    def __init__(self, d):
        self.d = d
        root, major = d["ratchet_root"], d["ratchet_major"]
        points = []
        for k in range(6):
            a = 90+k*60
            points.extend([rot(a) @ (root,0),rot(a) @ (major,0)])
            points.extend(rot(a+3*j) @ (major-(major-root)*j/20,0) for j in range(1,20))
        self.points = np.array(points)
        self.links = np.roll(self.points,-1,axis=0)-self.points
        self.link_l2 = np.sum(self.links**2,axis=1)
        self.pivot = np.array(d["pivot"])
        self.neutral_pin = np.array((d["finger_r"],0))

    def gap(self, q, phase, flex=0, shift=0):
        p = self.pivot + rot(flex) @ (self.neutral_pin-self.pivot)
        p = rot(-phase) @ (rot(q+self.d["pawl_offset"]) @ p + (0,shift))
        towards = p-self.points
        t = np.clip(np.sum(towards*self.links,axis=1)/self.link_l2,0,1)
        nearest = np.min(np.linalg.norm(towards-t[:,None]*self.links,axis=1))
        # Rays through a horizontal scan line identify a center inside a tooth.
        x, y = self.points.T
        x1, y1 = np.roll(x,-1), np.roll(y,-1)
        cuts = (y1>p[1]) != (y>p[1])
        ray = x[cuts]+(p[1]-y[cuts])*(x1[cuts]-x[cuts])/(y1[cuts]-y[cuts])
        if np.count_nonzero(ray>p[0]) % 2:
            nearest = -nearest
        return nearest-self.d["pawl_tip_r"]

    def advance(self, start):
        phase = start
        for q in np.linspace(0, self.d["index_q"], 265):
            if self.gap(q,phase) < 0:
                lo, hi = phase, phase+1.2
                assert self.gap(q,hi)>0, f"Index pawl jams at servo angle {q:.2f}"
                for _ in range(15):
                    mid = (lo+hi)/2
                    if self.gap(q,mid)<0:
                        lo = mid
                    else:
                        hi = mid
                phase = hi
        return phase

    def deflection(self, q, phase, shift):
        if self.gap(q,phase,shift=shift) >= -0.0001:
            return 0
        for angle in np.linspace(-0.25,-self.d["pawl_max_deflect"],132):
            if self.gap(q,phase,angle,shift) >= -0.0001:
                return angle
        raise ValueError(f"Pawl cannot climb the ramp at {q:.1f}° / {phase:.1f}°")


def check_kinematics(d, rat):
    notes = []
    for station in range(6):
        start = station*60
        end = rat.advance(start)
        assert abs(end-start-60) < d["detent_window"]/2
        assert end-start>59.5
        for q in np.linspace(0,d["index_q"],133):
            assert max(strokes(d,q,start+q)) == 0, "Indexing forces a button down"
        # On the first part of the return the rigid tooth unloads its small
        # overrun before the detent seats. Then the pawl follows the ramp.
        seated_q = d["index_q"]-max(0,end-start-60)-0.3
        for q in np.linspace(seated_q,0,133):
            rat.deflection(q,start+60,0)
        for phi in (start-2,start,start+2):
            for q in np.linspace(d["press_limit"],0,91):
                out = strokes(d,q,phi)
                rat.deflection(q,phi,lift(d,q))
                for i,t in enumerate(out):
                    if i!=station-1 or station==0:
                        assert t==0, f"Unselected output {i+1} moves"
                    assert t < d["manual_stop"], "Cam overdrives physical stop"
            out = strokes(d,d["press_q"],phi)
            if station:
                assert out[station-1] > 1.1
            else:
                assert max(out) == 0
    overrun = rat.advance(0)-60
    press = strokes(d,d["press_q"],60)[0]
    press_max = strokes(d,d["press_limit"],60)[0]
    notes.append(f"Rigid-pin model reaches one tooth plus {overrun:.2f}° at the index endpoint, inside the detent's capture region.")
    notes.append("All six advance and return paths clear the pawl's modeled swing limit. Press and index regions drive different outputs.")
    notes.append("Checked every station throughout the press arc, including ±2° of detent error. Only the selected output moves. Home moves none.")
    notes.append(f"Nominal plunger travel is {press:.3f} mm, or {press-d['cable_slack']:.3f} mm at the snooze receiver with modeled cable slack. The full modeled press range stays under {press_max:.3f} mm.")
    commands = 0
    for start, target in product(range(6),repeat=2):
        state = start
        for _ in range((target-start)%6):
            state = (state+1)%6
        assert state == target
        for _ in range(2):
            assert not any(strokes(d,0,state*60))
            assert sum(t>0 for t in strokes(d,d["press_q"],state*60)) == (state!=0)
        commands += 1
    notes.append(f"{commands} start/target sequences, including two presses at the same selection, pass the selector-state model.")
    return notes


@dataclass
class Item:
    name: str
    shape: object
    group: str


class Model:
    def __init__(self,d,m):
        self.d, self.m = d,m

    def rear(self,m):
        return translate(m,self.d["rear_origin"])

    def top(self,m):
        return transform(m,TOP,self.d["top_origin"])

    def wheel(self,m,x,angle=0,shift=0):
        return transform(m,WHEEL@rz(angle),(x,self.d["axis_y"],self.d["axis_z"]-shift))

    def fixed(self):
        d,m=self.d,self.m
        return [
            Item("cradle",offset_z(m["cradle"],-2),"base"),
            Item("clock",m["clock"],"clock"),
            Item("rear base",self.rear(offset_z(m["rear_base"],d["guide_front"])),"base"),
            Item("rear keeper",self.rear(offset_z(m["rear_keeper"],d["keeper_z"])),"guide"),
            Item("servo mount",self.rear(self.wheel(offset_z(m["servo_mount"],-3.5),d["servo_face_x"])),"mount"),
            Item("servo body",self.rear(self.wheel(m["servo"],d["servo_face_x"])),"servo"),
            Item("top base",self.top(offset_z(m["top_base"],-0.9)),"base"),
            Item("top keeper",self.top(offset_z(m["top_keeper"],d["keeper_z"])),"guide"),
        ]

    def moving(self,q,phase,flex):
        d,m=self.d,self.m
        shift=lift(d,q)
        pieces=[Item("yoke",self.rear(offset_z(m["yoke"],d["follower_z"]-4.5-shift)),"yoke")]
        for name,x,angle in (
            ("shaft",d["shaft_a"],phase),("ratchet",d["shaft_a"],phase),
            ("left journal",d["left_journal_x"],phase),("right journal",d["right_journal_x"],phase),
            ("detent",d["detent_x"],phase),("spacer_left",d["spacer_left_x"],phase),
            ("spacer_right",d["spacer_right_x"],phase),
            ("dial",d["dial_x"],phase),("axle_head",d["shaft_a"]-2.2,phase),
        ):
            mesh=m["journal" if "journal" in name else name]
            pieces.append(Item(name,self.rear(self.wheel(mesh,x,angle,shift)),"rotor"))
        for i,x in enumerate(d["rear_xs"]):
            angle=phase-(i+1)*60
            pieces.append(Item(f"cam {i+1}",self.rear(self.wheel(m["lobe"],x-d["lobe_t"]/2,angle,shift)),"rotor"))
            if i<4:
                pieces.append(Item(f"spacer {i+1}",self.rear(self.wheel(m["spacer_short"],x+d["lobe_t"]/2,phase,shift)),"rotor"))
            z=-strokes(d,q,phase)[i]
            mesh=m["cable_puller" if i==4 else "rear_pusher"]
            mesh=transform(mesh,FLIP,(x,0,d["thumb_z"]+z))
            pieces.append(Item(f"rear pusher {i+1}",self.rear(mesh),"pusher"))
            if i<4:
                pieces.append(Item(f"rear tip {i+1}",self.rear(translate(m["tip"],(x,0,z))),f"tip{i+1}"))
        top_z=-max(0,strokes(d,q,phase)[4]-d["cable_slack"])
        pieces.append(Item("top pusher",self.top(transform(m["top_pusher"],FLIP,(0,0,53.2061+top_z))),"pusher"))
        pieces.append(Item("top tip",self.top(offset_z(m["tip"],top_z)),"tip5"))
        pieces.append(Item("servo driver",self.rear(self.wheel(m["driver"],d["driver_x"],q)),"driver"))
        pivot=(*d["pivot"],0)
        pawl=transform(m["pawl"],rz(flex),np.asarray(pivot)-rz(flex)@pivot)
        pieces.append(Item("pawl",self.rear(self.wheel(pawl,d["pawl_x"],q+d["pawl_offset"])),"pawl"))
        spacer=translate(m["pawl_spacer"],pivot)
        pieces.append(Item("pawl spacer",self.rear(self.wheel(spacer,d["driver_x"]+d["driver_t"],q+d["pawl_offset"])),"driver"))
        return pieces


def check_geometry(a,rat):
    d=a.d
    fixed=a.fixed()
    bad={}
    def look(left,right,state):
        lg,rg=left.group,right.group
        # The clock-end screw threads seat in the corresponding printed pusher.
        same_tip=(lg=="pusher" and rg.startswith("tip") or rg=="pusher" and lg.startswith("tip"))
        if same_tip and left.name[-1]==right.name[-1]:
            return
        if {left.name,right.name}=={"top pusher","top tip"}:
            return
        if lg==rg and lg=="driver":
            return
        volume=volume_overlap(left.shape,right.shape)
        if volume>0.025:
            key=(left.name,right.name)
            if key not in bad or bad[key][1]<volume:
                bounds=np.asarray((left.shape ^ right.shape).bounding_box()).round(2).tolist()
                bad[key]=(state,volume,bounds)
    for l,r in combinations(fixed,2):
        look(l,r,"static")
    probes=0
    for station in range(6):
        phase=station*60
        released=a.moving(0,phase,0)
        parked=[p for p in released if p.group=="pusher"]
        pressing=a.moving(d["press_q"],phase,rat.deflection(d["press_q"],phase,lift(d,d["press_q"])))
        by_name={p.name:p for p in pressing}
        if volume_overlap(by_name["servo driver"].shape,released[0].shape) < 0.1:
            raise ValueError("The pressure cam fails to pick up the yoke")
        for i in range(1,6):
            overlap=volume_overlap(by_name[f"cam {i}"].shape,parked[i-1].shape)
            if (overlap>0.025) != (station==i):
                raise ValueError(f"Drive cam {i} has incorrect reach at station {station}")
        q_values=(0,-15,d["press_q"],d["press_limit"])
        for q in q_values:
            flex=rat.deflection(q,phase,lift(d,q))
            moving=a.moving(q,phase,flex)
            for l,r in combinations(moving,2):
                look(l,r,f"station {station} servo {q:g}°")
            for l,r in product(moving,fixed):
                look(l,r,f"station {station} servo {q:g}°")
            probes+=1
        for i in range(1,6):
            name=f"rear pusher {i}" if i<5 else "top pusher"
            tip_name=f"rear tip {i}" if i<5 else "top tip"
            drop=(0,0,-d["manual_stop"]) if i<5 else (0,-d["manual_stop"],0)
            hand_move=[Item(p.name,translate(p.shape,drop),p.group)
                       if p.name in {name,tip_name} else p for p in released]
            for l,r in combinations(hand_move,2):
                look(l,r,f"station {station} manual button {i}")
            for l,r in product(hand_move,fixed):
                look(l,r,f"station {station} manual button {i}")
            probes+=1
    for q in (12,25,38,49,60,d["index_q"]):
        # On the return sweep the next detent has seated at 60°.
        if q==d["index_q"]:
            phase=rat.advance(0)
        else:
            phase=60
        flex=rat.deflection(q,phase,0)
        moving=a.moving(q,phase,flex)
        for l,r in combinations(moving,2):
            look(l,r,f"index return at {q:g}°")
        for l,r in product(moving,fixed):
            look(l,r,f"index return at {q:g}°")
        probes+=1
    if bad:
        for (l,r),(state,vol,bounds) in bad.items():
            print(f"{state}: {l} / {r}: {vol:.3f} mm³, bounds {bounds}")
        raise ValueError(f"{len(bad)} printed or proxy part intersections")
    return [f"No unintended solid overlaps in {probes} assembly poses covering release, press, manual use, and index return.",
            "Mesh contact checks confirm the pressure cam picks up the yoke and the drum contacts the selected pusher only."]


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--openscad",default="openscad")
    parser.add_argument("--report",type=Path)
    parser.add_argument("--preview",type=Path)
    parser.add_argument("--kinematics-only",action="store_true")
    parser.add_argument("--render",action="store_true",help="Render all printable parts before verifying.")
    args=parser.parse_args()
    with TemporaryDirectory(prefix="clock_one_servo_") as temp:
        temp=Path(temp)
        source=HERE/"probe.scad"
        command(args.openscad,source,temp/"dims.echo",part="checking",sample="dims")
        d=load_dials(temp/"dims.echo")
        rat=Ratchet(d)
        notes=check_kinematics(d,rat)
        if not args.kinematics_only:
            if args.render:
                for name in PARTS:
                    command(args.openscad,HERE/"clock_one_servo.scad",HERE/"stl"/f"{name}.stl",part=name)
            m={name:read_solid(HERE/"stl"/f"{name}.stl") for name in PARTS}
            for name,solid in m.items():
                assert len(solid.decompose())==1,f"{name} is disconnected"
                assert abs(solid.bounding_box()[2])<0.002,f"{name} does not sit on the build plate"
            for name in ("clock","servo","tip","axle_head"):
                command(args.openscad,source,temp/f"{name}.stl",part="checking",sample=name)
                m[name]=read_solid(temp/f"{name}.stl")
            notes.insert(0,f"{len(PARTS)} printable parts are connected manifold solids on the build plate.")
            print(notes[0],flush=True)
            model=Model(d,m)
            notes+=check_geometry(model,rat)
            if args.preview:
                from render_selector import render_selector
                render_selector(model,rat,args.preview)
        report="\n".join(["# One-servo selector verification","",*[f"- {s}" for s in notes],"",
            "These checks use idealized rigid geometry. They do not measure detent force, pawl reset, cable friction, or clock button travel on the hardware.",""])
        print(report,end="")
        if args.report:
            args.report.write_text(report)


if __name__=="__main__":
    main()
