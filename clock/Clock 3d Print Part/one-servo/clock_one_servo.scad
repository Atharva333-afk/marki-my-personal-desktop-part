// One positional servo for four rear clock buttons and snooze.
// Reuses the clock cradle and the spring guide dimensions from revision 3.
use <../clock_actuator_mount.scad>

/* [Preview and export] */
part = "assembly"; // [assembly, selector, cradle, rear_base, rear_keeper, rear_pusher, cable_puller, top_base, top_keeper, top_pusher, yoke, servo_mount, driver, pawl, pawl_spacer, shaft, lobe, ratchet, detent, journal, dial, spacer_short, spacer_left, spacer_right, servo_fit]
station = 0; // [0:Home, 1:Rear 1, 2:Rear 2, 3:Rear 3, 4:Rear 4, 5:Snooze]
action = "release"; // [release, press, advance]
show_motor = true;

/* [Clock fit] */
clock_w1 = 92.1;
clock_h1 = 57.2;
clock_d1 = 25.4;
rear_drop = 15;
rear_bolt_drop = 17.8;
rear_slot_travel = 3.5;
rear_slot_x = 0.7;
rear_rise = 0.8;
top_rise = 1.2;
top_inset = 6;
top_button_d1 = 10;
top_press_x1 = 12;

/* [Mechanism] */
index_command = 66; // Relative to the horn's neutral reference
press_command = -38;
press_limit = -45;
drum_gap = 1.0;     // Clearance between the selected cam and pusher at rest
cable_slack = 0.15;
shaft_af = 9.15;
hex_fit = 0.38;
shaft_hole = 4.35;
journal_d = 11.65;
journal_fit = 0.52;
guide_rod_d = 4.0;
guide_rod_fit = 0.5;
pawl_tip_r = 1.35;
ratchet_root = 18.6;
ratchet_major = 22.5;
finger_r = 20.95;
pawl_offset = 81;
pawl_max_deflect = 33;
detent_r = 13.0;
detent_depth = 0.75;
detent_window = 8;
servo_body_l = 23;
servo_body_w = 12.2;
servo_case_fit = 0.75;
servo_ears = 27;
servo_shaft_offset = 5.8;
horn_stack = 8;

/* [Hidden] */
$fn = 48;
e = 0.025;
pitch = 10;
n = 6;
step = 60;
clock_top1 = clock_h1/2;
rear_origin = [0, clock_top1-rear_drop, clock_d1+rear_rise];
top_origin = [top_press_x1, clock_top1+top_rise, clock_d1-top_inset-top_button_d1/2];
top_anchor_y = 19.55; // Mating plane on the existing revision 3 cradle
top_bolt_z = 1.8;
mount_x = 52.45;
guide_front1 = 3.2;
guide_back1 = 13.6;
head_bottom1 = 19.7;
head_top1 = 22.7;
keeper_z1 = 34.6;
thumb_z1 = 54;
manual_stop = 1.85;
rear_posts1 = [-24, 34];
top_posts1 = [-11.8, 11.8];
rear_stem_y = -10.3;
rear_wire_y = -21.5;
top_wire_y = 17.2;
rear_xs = [for (i=[0:4]) -15+i*pitch];
top_cable_sleeve_z = 5.8;
rear_cable_sleeve_z = 33.1;

lobebase = 7.4;
lobe_center_r = 10.8;
lobe_nose = 1.7;
lobe_r = lobe_center_r+lobe_nose;
lobe_t = 5;
axis_y = 9.1;
axis_z = head_top1+lobe_r+drum_gap;
shaft_a = -40.4;
dial_x = 46.2;
dial_t = 3.1;
shaft_b = dial_x+dial_t;
journal_l = 7.2;
ratchet_t = 4.4;
detent_x = 34.5;
detent_t = 4.5;
left_journal_x = shaft_a+ratchet_t;
right_journal_x = detent_x+detent_t;
spacer_left_x = left_journal_x+journal_l;
spacer_left_l = rear_xs[0]-lobe_t/2-spacer_left_x;
spacer_right_x = rear_xs[4]+lobe_t/2;
spacer_right_l = detent_x-spacer_right_x;
left_bearing_x = left_journal_x+journal_l/2;
right_bearing_x = right_journal_x+journal_l/2;
slide_xs = [-44.6,52.7];
slide_y = axis_y+27;
slide_z = axis_z-17.5;
bearing_t = 6.0;
bearing_od = 17.2;
servo_face_x = -55;
driver_x = servo_face_x+horn_stack;
driver_t = 3.6;
pawl_x = shaft_a+0.25;
pawl_t = 3.9;
pivot = [finger_r+5.5,-7];
tail = [finger_r+11.6,-7];
stop_pin = [tail[0],tail[1]+4.65];
band_pin = [tail[0]+1.6,tail[1]+10.8];
cam_base = 8.5;
cam_offset = 8.7;
cam_tip = 2.65;
cam_heading = -34;
cam_slack = 0.1;
follower_z = axis_z-cam_base-cam_slack;
rod_stock_z = slide_z+4.4;
yoke_z0 = axis_z-5;
yoke_z1 = axis_z+5;

function pp(r,a) = [r*cos(a),r*sin(a)];
function rot(p,a) = [p[0]*cos(a)-p[1]*sin(a),p[0]*sin(a)+p[1]*cos(a)];
function lift(q) = max(0, cam_tip+cam_offset*cos(cam_heading+q+90)-cam_base-cam_slack);
function cam_project(phase,i) = max(lobebase, lobe_nose+lobe_center_r*cos(phase-(i+1)*step));
function stroke(q,phase,i) = max(0,lift(q)+cam_project(phase,i)-lobe_r-drum_gap);
function phase_angle() = station*step+(action == "advance" ? step : 0);
function servo_angle() = action == "press" ? press_command : action == "advance" ? index_command : 0;

assert(station>=0 && station<6,"Station must be from 0 to 5.");
assert(lift(0)==0 && lift(index_command)==0,"The press cam must clear the yoke during indexing.");
assert(lift(press_limit)-drum_gap < manual_stop,"Reduce the press cam stroke.");

module rp(w,h,r) {
    offset(r=r) square([w-2*r,h-2*r],center=true);
}

module rr(w,h,r,z,t) {
    translate([0,0,z]) linear_extrude(height=t) rp(w,h,r);
}

// Local wheel coordinates U, V, W map to world Y, Z, X.
module wheel_axis(x,y=axis_y,z=axis_z) {
    multmatrix([[0,0,1,x],[1,0,0,y],[0,1,0,z],[0,0,0,1]]) children();
}

module hex2(af) {
    circle(d=af/cos(30),$fn=6);
}

module hex_ring(h) {
    difference() {
        children();
        translate([0,0,-e]) linear_extrude(height=h+2*e) hex2(shaft_af+hex_fit);
    }
}

module shaft() {
    difference() {
        linear_extrude(height=shaft_b-shaft_a) hex2(shaft_af);
        translate([0,0,-e]) cylinder(d=shaft_hole,h=shaft_b-shaft_a+2*e);
    }
}

module spacer(h,d=14) {
    hex_ring(h) cylinder(d=d,h=h);
}

module lobe() {
    hex_ring(lobe_t)
        linear_extrude(height=lobe_t)
            rotate([0,0,-90]) hull() {
                circle(r=lobebase);
                translate([lobe_center_r,0]) circle(r=lobe_nose);
            }
}

function tooth_points() = [
    for (k=[0:5]) each concat(
        [pp(ratchet_root,90+k*step),pp(ratchet_major,90+k*step)],
        [for (j=[1:19]) pp(ratchet_major-(ratchet_major-ratchet_root)*j/20,
                            90+k*step+step*j/20)]
    )
];

module ratchet() {
    hex_ring(ratchet_t)
        linear_extrude(height=ratchet_t) polygon(tooth_points());
}

function detent_points() = [
    for (k=[0:5]) each
        [for (a=[0,detent_window,18,28,38,step-detent_window])
            pp(a==0 ? detent_r-detent_depth : detent_r,k*step+a)]
];

module detent() {
    difference() {
        hex_ring(detent_t) linear_extrude(height=detent_t) polygon(detent_points());
        // One deep visible witness pit marks Home.
        translate([8.6,0,detent_t-0.75]) cylinder(d=2.9,h=0.8);
    }
}

module dial() {
    difference() {
        hex_ring(dial_t) cylinder(d=23,h=dial_t);
        for (i=[0:5])
            translate([8.55*cos(-i*step),8.55*sin(-i*step),dial_t-0.65])
                linear_extrude(height=0.7)
                    text(str(i),size=3.0,halign="center",valign="center");
    }
}

module rotating_drum(phase, displacement) {
    z=axis_z-displacement;
    color("#566578") wheel_axis(shaft_a,axis_y,z) rotate([0,0,phase]) shaft();
    color("#d29344") wheel_axis(shaft_a,axis_y,z) rotate([0,0,phase]) ratchet();
    for (x=[left_journal_x,right_journal_x])
        color("#a6b4bd") wheel_axis(x,axis_y,z) rotate([0,0,phase]) spacer(journal_l,journal_d);
    color("#778998") wheel_axis(spacer_left_x,axis_y,z) rotate([0,0,phase]) spacer(spacer_left_l);
    color("#778998") wheel_axis(spacer_right_x,axis_y,z) rotate([0,0,phase]) spacer(spacer_right_l);
    for (i=[0:4]) {
        color(i+1==station ? "#f5b24c" : "#7e9aaf")
            wheel_axis(rear_xs[i]-lobe_t/2,axis_y,z)
                rotate([0,0,phase-(i+1)*step]) lobe();
        if (i<4)
            color("#778998") wheel_axis(rear_xs[i]+lobe_t/2,axis_y,z)
                rotate([0,0,phase]) spacer(pitch-lobe_t);
    }
    color("#c1724a") wheel_axis(detent_x,axis_y,z) rotate([0,0,phase]) detent();
    color("#bd833f") wheel_axis(dial_x,axis_y,z) rotate([0,0,phase]) dial();
}

module driver_cam_shape() {
    hull() {
        circle(r=cam_base);
        translate(pp(cam_offset,cam_heading)) circle(r=cam_tip);
    }
}

module driver() {
    post_h = pawl_x-driver_x+pawl_t-0.15;
    difference() {
        union() {
            linear_extrude(height=driver_t) union() {
                driver_cam_shape();
                rotate([0,0,pawl_offset])
                    hull() {
                        translate([9,0]) circle(r=3.2);
                        translate(pivot) circle(r=3.6);
                        translate(stop_pin) circle(r=3.0);
                        translate(band_pin) circle(r=3.1);
                    }
            }
            rotate([0,0,pawl_offset]) translate(stop_pin)
                cylinder(r=2.2,h=post_h);
        }
        // Stock horn tongue sits on the back. Use two M2 screws through the slot.
        translate([0,0,-e]) cylinder(d=6,h=driver_t+2*e);
        hull()
            for (r=[4.8,9.8])
                translate([r,0,-e]) cylinder(d=2.25,h=driver_t+2*e);
        rotate([0,0,pawl_offset])
            for (pt=[pivot,band_pin])
                translate([pt[0],pt[1],-e]) cylinder(d=3.3,h=driver_t+2*e);
    }
}

module pawl() {
    difference() {
        linear_extrude(height=pawl_t) union() {
            hull() {
                translate([finger_r,0]) circle(r=pawl_tip_r);
                translate([finger_r+2.85,0]) circle(r=1.05);
            }
            hull() {
                translate([finger_r+2.85,0]) circle(r=1.05);
                translate(pivot) circle(r=3.25);
            }
            hull() {
                translate(pivot) circle(r=3.25);
                translate(tail) circle(r=2.35);
            }
        }
        translate([pivot[0],pivot[1],-e]) cylinder(d=3.45,h=pawl_t+2*e);
        translate([tail[0],tail[1],-e]) cylinder(d=2.15,h=pawl_t+2*e);
    }
}

module pawl_spacer() {
    h=pawl_x-driver_x-driver_t;
    difference() {
        cylinder(d=5.3,h=h);
        translate([0,0,-e]) cylinder(d=3.4,h=h+2*e);
    }
}

module servo_drive(q,deflection=0) {
    color("#5a9eb2") wheel_axis(driver_x) rotate([0,0,q]) driver();
    color("#de9a48") wheel_axis(pawl_x) rotate([0,0,q+pawl_offset])
        translate(pivot) rotate([0,0,deflection]) translate(-pivot) pawl();
    color("#a6b4bd") wheel_axis(driver_x+driver_t) rotate([0,0,q+pawl_offset])
        translate(pivot) pawl_spacer();
}

module rear_posts_new() {
    for (x=rear_posts1)
        difference() {
            hull() {
                translate([x,0,guide_back1-2]) cylinder(d=6.9,h=2.2);
                translate([x,rear_stem_y,guide_back1+9.3]) cylinder(d=6.9,h=keeper_z1-guide_back1-9.3);
            }
            translate([x,rear_stem_y,keeper_z1-6.5])
                cylinder(d=2.65,h=6.5+e);
        }
}

module guide_body_without_posts() {
    difference() {
        guide_strip(rear_xs,rear_posts1);
        for (x=rear_posts1)
            translate([x,0,guide_back1]) cylinder(d=7.1,h=keeper_z1);
    }
}

// Cable housing enters from the positive end of its axis.
module cable_seat(h=9) {
    difference() {
        cylinder(d=8.2,h=h);
        translate([0,0,-e]) cylinder(d=1.6,h=h+2*e);
        translate([0,0,1.6]) cylinder(d=4.25,h=h-1.6+e);
    }
}

module rear_base() {
    difference() {
        union() {
            guide_body_without_posts();
            rear_posts_new();
            for (s=[-1,1]) {
                hull() {
                    translate([s*mount_x-5.9,-10,guide_front1]) cube([11.8,20,5.2]);
                    translate([s*41.7-3.4,0.5,guide_front1]) cube([6.8,8,5.2]);
                    translate([s<0 ? -28 : 35,0,guide_front1]) cube([2,6,6]);
                }
            }
            for (x=slide_xs)
                hull() {
                    translate([x-5.9,5,guide_front1]) cube([11.8,5,5.2]);
                    translate([x,slide_y,slide_z]) cylinder(d=11.8,h=4.4);
                }
            // The fixed left stand supports the separate servo mounting plate.
            hull() {
                translate([servo_face_x,3,guide_front1]) cube([4.5,7,5.2]);
                translate([servo_face_x,axis_y+19,axis_z-1.0]) cube([4.5,9,15.0]);
            }
            // Input housing anchor below the moving cable-puller wing.
            hull() {
                translate([35.7,-15.3,keeper_z1-7.6]) cube([5.8,6,5.0]);
                translate([rear_xs[4],rear_wire_y,rear_cable_sleeve_z-e]) cylinder(d=8.2,h=1.2);
            }
            translate([rear_xs[4],rear_wire_y,rear_cable_sleeve_z]) cable_seat();
        }
        for (s=[-1,1])
            translate([s*mount_x,0,guide_front1-e]) hull()
                for (d=[-rear_slot_travel,rear_slot_travel])
                    translate([0,d,0]) scale([1+2*rear_slot_x/3.4,1,1])
                        cylinder(d=3.4,h=5.2+2*e);
        for (x=slide_xs)
            translate([x,slide_y,guide_front1-e])
                cylinder(d=4.35,h=slide_z+4.4-guide_front1+2*e);
        for (v=[3.5,10.0])
            wheel_axis(servo_face_x-e,axis_y+23.5,axis_z+v)
                cylinder(d=2.65,h=4.6);
        // Keep the inner edge of the left guide stand out of the ratchet sweep.
        translate([shaft_a-0.35,8,8.5])
            cube([ratchet_t+0.75,45,axis_z]);
        translate([rear_xs[4],rear_wire_y,rear_cable_sleeve_z-5]) cylinder(d=1.6,h=6.65);
    }
}

module rear_keeper() {
    translate([0,rear_stem_y,0]) keeper(rear_xs,rear_posts1);
}

module rear_pusher(cable=false) {
    difference() {
        union() {
            intersection() {
                plunger();
                translate([-20,-20,0]) cube([40,40,head_top1]);
            }
            translate([-4.1,rear_stem_y-3.5,head_bottom1])
                cube([8.2,-rear_stem_y+2.5,head_top1-head_bottom1]);
            translate([0,rear_stem_y,head_top1-e])
                cylinder(d=4.35,h=thumb_z1-2.78-head_top1+e);
            translate([0,rear_stem_y,keeper_z1-2]) cylinder(d=7.3,h=2.0);
            hull() {
                translate([0,rear_stem_y,thumb_z1-5.2]) cylinder(d=4.35,h=0.5);
                translate([0,rear_stem_y,thumb_z1-2.8]) rr(8.4,7.8,1.35,0,2.8);
            }
            if (cable)
                hull() {
                    translate([-3.1,rear_stem_y-1,head_bottom1]) cube([6.2,5,3.0]);
                    translate([0,rear_wire_y,head_bottom1]) cylinder(d=6.0,h=3);
                }
        }
        if (cable)
            translate([0,rear_wire_y,head_bottom1-e]) cylinder(d=1.45,h=3.0+2*e);
    }
}

module top_pusher() {
    difference() {
        union() {
            plunger();
            hull() {
                translate([-3.0,8.2,head_bottom1]) cube([6.0,2.0,3.0]);
                translate([0,top_wire_y,head_bottom1]) cylinder(d=6.2,h=3.0);
            }
        }
        translate([0,top_wire_y,head_bottom1-e]) cylinder(d=1.45,h=3.0+2*e);
    }
}

module top_base() {
    difference() {
        union() {
            guide_strip([0],top_posts1);
            translate([0,top_wire_y,top_cable_sleeve_z+9])
                rotate([180,0,0]) cable_seat();
            hull() {
                translate([-3.7,5.0,guide_front1]) cube([7.4,1.1,guide_back1-guide_front1]);
                translate([0,top_wire_y,top_cable_sleeve_z+1.0])
                    cylinder(d=8.2,h=5.4);
            }
            // Anchor the cradle bolt ears on a continuous, gusseted flange.
            translate([0,top_anchor_y+3.8,0]) rotate([90,0,0])
                linear_extrude(height=3.8)
                    hull() for (x=[-20,-30])
                        translate([x,top_bolt_z]) circle(d=8.0);
            hull() {
                translate([-22,top_anchor_y+1.2,guide_front1]) cube([5,2.5,3.2]);
                translate([-14.6,3.7,guide_front1]) cube([3,2.4,guide_back1-guide_front1]);
            }
        }
        for (x=[-20,-30])
            translate([x,top_anchor_y+3.8+e,top_bolt_z])
                rotate([90,0,0]) cylinder(d=3.4,h=4.0);
        for (x=[-20,-30])
            translate([x-4.3,0.5,guide_front1-e])
                cube([8.6,top_anchor_y-0.5,1.62]);
        // Keep the lugs out of the clock's removal path.
        translate([-40,-5,-10]) cube([40,40,9.1]);
        translate([0,top_wire_y,top_cable_sleeve_z+6.4]) cylinder(d=1.6,h=10);
        translate([0,top_wire_y,top_cable_sleeve_z-0.2]) cylinder(d=4.25,h=7.6);
    }
}

module top_keeper() {
    keeper([0],top_posts1);
}

module yoke() {
    difference() {
        union() {
            translate([slide_xs[0],slide_y-3.8,yoke_z0])
                cube([slide_xs[1]-slide_xs[0],7.6,10]);
            for (x=slide_xs)
                translate([x,slide_y,yoke_z0]) cylinder(d=10.8,h=10);
            for (x=[left_bearing_x,right_bearing_x])
                hull() {
                    wheel_axis(x-bearing_t/2) cylinder(d=bearing_od,h=bearing_t);
                    translate([x-bearing_t/2,slide_y-3.6,yoke_z0])
                        cube([bearing_t,7.2,10]);
                }
            // Cam pushes on this flat pad, outside the indexing tooth plane.
            translate([driver_x,axis_y-7,follower_z-4.5])
                cube([driver_t,23.2,4.5]);
            translate([driver_x,axis_y+12.3,follower_z-4.5])
                cube([driver_t,3.9,yoke_z0+2.6-follower_z+4.5]);
            translate([driver_x,axis_y+12.3,yoke_z0])
                cube([slide_xs[0]-driver_x+1.0,slide_y-axis_y-9.3,2.6]);
            // M5 spring ball sits on +U, facing the detent pockets.
            translate([detent_x-1.1,axis_y+detent_r+0.5,axis_z-4.4])
                cube([detent_t+2.2,7.0,8.8]);
            translate([detent_x,axis_y+detent_r+3,axis_z-3.8])
                cube([right_bearing_x-detent_x,5,7.6]);
            // Fixed witness above the rotating numbered dial.
            hull() {
                translate([right_bearing_x+1.5,axis_y+11.85,axis_z-1.3])
                    cube([2.9,4.3,2.6]);
                translate([dial_x+dial_t-1.1,axis_y+11.85,axis_z-0.6])
                    cube([1.15,1.1,1.2]);
            }
        }
        for (x=slide_xs)
            translate([x,slide_y,yoke_z0-e]) cylinder(d=guide_rod_d+guide_rod_fit,h=10+2*e);
        for (x=[left_bearing_x,right_bearing_x])
            wheel_axis(x-bearing_t/2-e) cylinder(d=journal_d+journal_fit,h=bearing_t+2*e);
        translate([detent_x+detent_t/2,axis_y+detent_r+7.6,axis_z])
            rotate([90,0,0]) cylinder(d=4.25,h=7.3);
        translate([detent_x+detent_t/2,slide_y+5.9,axis_z])
            rotate([90,0,0]) cylinder(d=6.25,h=10.1);
    }
}

module servo_mount() {
    // W=0 is the ear seating plane. The body and mount thickness are on -W.
    center_u=servo_shaft_offset-servo_body_l/2;
    difference() {
        union() {
            translate([center_u,0,0]) rr(servo_body_l+13,servo_body_w+8,1.9,-3.5,3.5);
            hull() {
                for (v=[3.5,10.0])
                    translate([23.5,v,-3.5]) cylinder(d=8.1,h=3.5);
                translate([center_u+8,1,-3.5]) cylinder(d=11.0,h=3.5);
            }
        }
        translate([center_u,0,0]) rr(servo_body_l+servo_case_fit,servo_body_w+servo_case_fit,
                                     0.55,-3.5-e,3.5+2*e);
        for (u=[center_u-servo_ears/2,center_u+servo_ears/2])
            hull() for (du=[-0.55,0.55])
                translate([u+du,0,-3.5-e]) cylinder(d=2.3,h=3.5+2*e);
        for (v=[3.5,10.0])
            translate([23.5,v,-3.5-e]) cylinder(d=3.4,h=3.5+2*e);
    }
}

module servo_proxy() {
    mid=servo_shaft_offset-servo_body_l/2;
    translate([mid,0,0]) rr(servo_body_l,servo_body_w,0.7,-17,22);
    cylinder(d=5.6,h=horn_stack-1.35);
    translate([mid-15.8,-2.2,-11]) cube([6.0,4.4,4.4]);
}

module rear_pose1() { translate(rear_origin) children(); }
module top_pose1() {
    translate(top_origin)
        multmatrix([[-1,0,0,0],[0,0,1,0],[0,1,0,0],[0,0,0,1]]) children();
}

module working_top(d=0) {
    color("#287477") top_base();
    color("#549d99") top_keeper();
    color("#ffb953") translate([0,0,-d]) top_pusher();
    color("#e4e7e7") translate([0,0,-d]) nose_screw();
}

module selector(q,phase) {
    d=lift(q);
    color("#276f73") rear_base();
    color("#4c9a95") rear_keeper();
    color("#4d8aa7") translate([0,0,-d]) yoke();
    rotating_drum(phase,d);
    servo_drive(q,q>0 ? -3 : q<0 ? -4 : 0);
    color("#6d9aa5") wheel_axis(servo_face_x) servo_mount();
    if (show_motor) color("#345470") wheel_axis(servo_face_x) servo_proxy();
    for (x=slide_xs)
        color("#c2c7ca") translate([x,slide_y,rod_stock_z-3])
            cylinder(d=guide_rod_d,h=yoke_z1-rod_stock_z+7);
    for (i=[0:4]) {
        t=min(manual_stop,stroke(q,phase,i));
        color("#f5ad49") translate([rear_xs[i],0,-t]) rear_pusher(i==4);
        if(i<4) color("#e4e7e7") translate([rear_xs[i],0,-t]) nose_screw();
    }
}

module assembly1() {
    q=servo_angle();
    phase=phase_angle();
    color("#26323f") clock_case_model();
    color("#237071") cradle();
    rear_pose1() selector(q,phase);
    top_pose1() working_top(max(0,stroke(q,phase,4)-cable_slack));
}

if(part=="assembly") assembly1();
else if(part=="selector") selector(servo_angle(),phase_angle());
else if(part=="cradle") translate([0,0,2]) cradle();
else if(part=="rear_base") translate([0,0,-guide_front1]) rear_base();
else if(part=="rear_keeper") translate([0,0,-keeper_z1]) rear_keeper();
else if(part=="rear_pusher") translate([0,0,thumb_z1]) rotate([180,0,0]) rear_pusher();
else if(part=="cable_puller") translate([0,0,thumb_z1]) rotate([180,0,0]) rear_pusher(true);
else if(part=="top_base") translate([0,0,0.9]) top_base();
else if(part=="top_keeper") translate([0,0,-keeper_z1]) top_keeper();
else if(part=="top_pusher") translate([0,0,53.2061]) rotate([180,0,0]) top_pusher();
else if(part=="yoke") translate([0,0,4.5-follower_z]) yoke();
else if(part=="servo_mount") translate([0,0,3.5]) servo_mount();
else if(part=="driver") driver();
else if(part=="pawl") pawl();
else if(part=="pawl_spacer") pawl_spacer();
else if(part=="shaft") shaft();
else if(part=="lobe") lobe();
else if(part=="ratchet") ratchet();
else if(part=="detent") detent();
else if(part=="journal") spacer(journal_l,journal_d);
else if(part=="dial") dial();
else if(part=="spacer_short") spacer(pitch-lobe_t);
else if(part=="spacer_left") spacer(spacer_left_l);
else if(part=="spacer_right") spacer(spacer_right_l);
else if(part=="servo_fit") servo_fit();
