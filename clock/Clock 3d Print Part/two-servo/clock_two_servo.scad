// Two positional servos, one traveling pusher. Units are mm and degrees.
// Local coordinates: X crosses the rear buttons, +Y is up, +Z is toward the rear.

/* [Preview and export] */
part = "assembly"; // [assembly, cradle, frame, carriage, selector_arm, press_arm, snooze, bushing, fit_rail, fit_carriage]
selected = 2; // [0:Park,1:Rear 1,2:Rear 2,3:Rear 3,4:Rear 4,5:Snooze]
pressed = false;
show_clock = true;

/* [Clock and alignment] */
clock_w = 92.1;
clock_h = 57.2;
clock_d = 25.4;
body_radius = 10;
body_clearance = 0.8;
rear_drop = 15;
rear_pitch = 10;
rear_rise = 0.8;
mount_drop = 17.8;
mount_adjust = 3.5;
rear_seat_gap = 0.25;
top_rise = 1.2;
top_span = 35;
top_depth = 10;
top_back_gap = 6;

/* [Servo fit and printed clearance] */
servo_length = 23;
servo_width = 12.2;
servo_depth = 17;
servo_ear_pitch = 27;
shaft_to_short_end = 5.8;
horn_face = 8; // Flange to exposed mounting face of the stock horn
hole_pitch = 6; // Pick two holes this far apart on the stock horn, or drill a matching pair
fit = 0.45; // Total dovetail clearance. Test with the fit coupon.
press_angle = 35; // Starting CAD estimate only. Calibrate each button on the clock.
snooze_press_angle = 24.7;
release_angle = 11;
limit_angle = 36;
snooze_limit = 25.5;

/* [Hidden] */
$fn = 36;
e = 0.04;
wall = 2.6;
row_y = clock_h/2 - rear_drop;
edge_y = clock_h/2-row_y;
mount_y = clock_h/2-mount_drop-row_y;
side_x = clock_w/2 + body_clearance/2 + wall + 4;
mount_z = clock_d+3.8;
p = clock_d + rear_rise;
rail_z = clock_d+23;
rail_y = -22;
rail_left = -24;
rail_right = 40;
selector_x = rear_pitch/2;
selector_y = -10;
selector_r = 25;
selector_face = rail_z+23;
selector_pin_d = 4.5;
pin_lo = rail_z+8.1;
slot_z = rail_z+8.5;
slot_length = 16;
slot_y = -28.5;
press_y = -13.5;
press_z = p+10.3;
press_r = 16;
tip_r = 2.15;
arm_thickness = 3.2;
snooze_x = 2.5*rear_pitch;
pivot_x = snooze_x+7;
pivot_y = -14;
pivot_z = p+4.8;
rocker_face = p+2.5;
top_x = 11.5;
top_z = clock_d-top_back_gap-top_depth/2+2.2;
top_rest = edge_y+top_rise+0.52;
pivot_bore = 5.65;
pivot_w = 5.6;
pivot_sleeve_l = pivot_w+0.32;
carrier_length = 17;

function button_x(n) = (n-2.5)*rear_pitch;
function target_x(n) = n == 0 ? 0 : button_x(n);
function select_angle(x) = asin((x-selector_x)/selector_r);
function nose_z(a) = press_z-press_r*sin(a)-tip_r;
function press_stroke(a) = max(0,p-nose_z(a));
function snooze_angle(a) = nose_z(a) >= rocker_face ? 0 :
    let(v = [-pivot_y,rocker_face-pivot_z], r = norm(v),
        phase = atan2(v[1],v[0]))
    max(0,phase-asin((nose_z(a)-pivot_z)/r));

assert(selected>=0 && selected<=5 && selected==floor(selected),
       "Select Park or one of the five buttons.");
assert(rear_drop >= mount_drop-mount_adjust && rear_drop <= mount_drop+mount_adjust,
       "Rear row is outside the adjustment slots.");
assert(abs(top_x)+2.5 < top_span/2,"Snooze foot falls outside the side of the bar.");
assert(release_angle < press_angle && press_angle <= limit_angle &&
       press_stroke(limit_angle) < 1.7,"Check press stroke limits.");
assert(nose_z(release_angle)-rocker_face > 1.8,"Release clearance is too small.");

module block(lo,hi) {
    translate(lo) cube(hi-lo);
}

module axis_x(x,y,z) {
    translate([x,y,z]) rotate([0,90,0]) children();
}

module y_slot(d,l,h) {
    hull() for(y=[-l/2,l/2]) translate([0,y,0]) cylinder(d=d,h=h);
}

module rounded(w,h,r,z,t) {
    translate([0,0,z]) linear_extrude(t)
        offset(r=r) square([w-2*r,h-2*r],center=true);
}

module cradle_shell() {
    outer_w = clock_w+body_clearance+2*wall;
    outer_h = clock_h+body_clearance+2*wall;
    difference() {
        rounded(outer_w,outer_h,body_radius+wall,-2,clock_d+3.4);
        rounded(clock_w+body_clearance,clock_h+body_clearance,body_radius,-e,clock_d+1.4+2*e);
        rounded(clock_w-6,clock_h-6,body_radius-2,-2-e,2+2*e);
        block([-top_span/2-2,clock_h/2-1,-e],[top_span/2+2,outer_h/2+e,clock_d+2]);
        block([-29,-outer_h/2-e,4],[29,-clock_h/2+2,clock_d+2]);
    }
}

module cradle() {
    outer = clock_w/2+body_clearance/2+wall;
    difference() {
        union() {
            translate([0,-row_y,0]) cradle_shell();
            for (s=[-1,1]) scale([s,1,1]) {
                block([outer-0.8,mount_y-6,-2],[side_x+4.3,mount_y+6,mount_z]);
                block([34,-clock_h/2-row_y-3,-2],
                      [41,-clock_h/2-row_y-0.53,selector_face+15]);
            }
        }
        for (x=[-side_x,side_x])
            translate([x,mount_y,mount_z-11]) cylinder(d=2.6,h=11+e);
    }
}

// Dovetail extrudes along X. Widest surface faces the rear.
module rail_section(x,length,clearance=0) {
    multmatrix([[0,0,1,x],[1,0,0,rail_y],[0,1,0,rail_z],[0,0,0,1]])
        linear_extrude(length)
            offset(delta=clearance/2)
                polygon([[-4.5,0],[4.5,0],[7.5,4.4],[-7.5,4.4]]);
}

// SG90 mounting opening and ear holes, on its local flange at Z=0.
// The longer end of the case is in -X and the horn is in +Z.
module servo_cut() {
    block([shaft_to_short_end-servo_length-0.5,-servo_width/2-0.4,-servo_depth-10],
          [shaft_to_short_end+0.5,servo_width/2+0.4,1]);
    for (x=[8.25,8.25-servo_ear_pitch])
        translate([x,0,-8]) cylinder(d=1.65,h=9);
}

module servo_plate() {
    difference() {
        block([-23,-9,-4],[12.5,9,0]);
        servo_cut();
    }
}

module servo() {
    color("#2855ae") union() {
        block([shaft_to_short_end-servo_length,-servo_width/2,-servo_depth],
              [shaft_to_short_end,servo_width/2,5.5]);
        block([-21.6,-servo_width/2,0],[11,servo_width/2,2]);
        cylinder(d=5.5,h=horn_face);
    }
}

module selector_mount() {
    translate([selector_x,selector_y,selector_face]) rotate([180,0,0]) children();
}

module press_mount() {
    // Local servo X maps to world Y. The horn faces +X and the case is to its left.
    multmatrix([[0,0,1,-horn_face-arm_thickness/2],[1,0,0,press_y],[0,1,0,press_z],[0,0,0,1]])
        children();
}

module frame() {
    difference() {
        union() {
            rail_section(rail_left,rail_right-rail_left);
            block([-side_x-4,rail_y-4.5,rail_z-2.3],[side_x+4,rail_y+4.5,rail_z+e]);
            for (s=[-1,1]) scale([s,1,1]) {
                block([side_x-5,-7.2,mount_z],[side_x+5,7.2,mount_z+4]);
                // The flat pads keep the clock against the front rim.
                block([clock_w/2-8,0.5,clock_d+rear_seat_gap],
                      [clock_w/2-3,5.8,mount_z+2]);
                block([clock_w/2-8,0.5,mount_z+0.25],
                      [side_x+0.5,5.8,mount_z+3.2]);
                hull() {
                    block([side_x-5,mount_y-7.5,mount_z+2],[side_x+5,mount_y-3,mount_z+4]);
                    block([side_x-5,rail_y-4.5,rail_z-4],[side_x+5,rail_y+4.5,rail_z]);
                }
                hull() {
                    block([side_x-5,rail_y-4.5,rail_z-4],[side_x+5,rail_y+4.5,rail_z]);
                    block([side_x-5,-40.2,rail_z+21],[side_x+5,-37.0,rail_z+27]);
                }
            }
            // Rear lower crossmember, with uprights outside the servo's case aperture.
            block([-side_x-5,-40.2,rail_z+21],[side_x+5,-36.7,rail_z+27]);
            for (x=[selector_x-22.8,selector_x+9])
                block([x,-37,selector_face],[x+3.2,selector_y-8,selector_face+4]);
            selector_mount() servo_plate();
            // Snooze pivot pedestal is forward of the slider.
            hull() {
                block([pivot_x+3.05,pivot_y-4,pivot_z-4],
                      [pivot_x+11,pivot_y+4,pivot_z+4]);
                block([pivot_x+7,rail_y-4,rail_z-4],
                      [pivot_x+14,rail_y+4,rail_z+0.02]);
            }
            // Return-band post and rest stop, both outside carriage travel.
            block([pivot_x+3.15,1,p+5.05],[pivot_x+8,6,p+7]);
            hull() {
                block([pivot_x+6.3,pivot_y,pivot_z-3],[pivot_x+10,pivot_y+3,pivot_z+3]);
                block([pivot_x+6.3,2,p+5.05],[pivot_x+8,4,p+6]);
            }
            axis_x(pivot_x+3.15,3,p+7.1) cylinder(d=4.0,h=8);
        }
        for (x=[-side_x,side_x])
            translate([x,0,mount_z-e]) y_slot(3.4,2*mount_adjust,4+2*e);
        axis_x(pivot_x+3.05-e,pivot_y,pivot_z) cylinder(d=2.6,h=9);
        // Pivot support is one-sided. Keep the moving rocker free across its width.
    }
}

module carriage() {
    difference() {
        union() {
            block([-carrier_length/2,rail_y-9,rail_z+0.18],
                  [carrier_length/2,rail_y+9,rail_z+7.6]);
            block([-4.3,slot_y-slot_length/2-3.3,rail_z+6],
                  [4.3,slot_y+slot_length/2+3.3,slot_z+3]);
            // Project the mount under the dovetail and keep the press horn in front of it.
            block([-13.6,rail_y-9,rail_z-4.8],[-6,rail_y-5.2,rail_z+3]);
            hull() {
                block([-13.6,rail_y-9,rail_z-4.8],[-9.2,rail_y-5.2,rail_z+0.5]);
                block([-13.55,-36,press_z+6.6],[-9.55,-28,press_z+9]);
            }
            press_mount() servo_plate();
        }
        rail_section(-16,carrier_length/2+16+e,fit);
        press_mount() servo_cut();
        translate([0,slot_y,rail_z+7.7]) y_slot(selector_pin_d+0.45,slot_length,8);
    }
}

module horn_fasteners() {
    for(r=[4,4+hole_pitch]) translate([0,r,0]) cylinder(d=1.6,h=7,center=true);
}

module selector_arm() {
    difference() {
        union() {
            hull() {
                cylinder(d=8,h=2.8);
                translate([0,selector_r,0]) cylinder(d=7,h=2.8);
            }
            translate([0,selector_r,2.76])
                cylinder(d=selector_pin_d,h=selector_face-horn_face-pin_lo-2.76);
        }
        cylinder(d=3.6,h=7,center=true);
        horn_fasteners();
    }
}

module press_arm() {
    difference() {
        union() {
            hull() {
                cylinder(d=8,h=arm_thickness);
                translate([0,press_r,0]) cylinder(r=tip_r,h=arm_thickness);
            }
            translate([0,press_r,0]) cylinder(r=tip_r,h=arm_thickness);
        }
        cylinder(d=3.6,h=7,center=true);
        horn_fasteners();
    }
}

module rocker_at(a) {
    translate([0,pivot_y,pivot_z]) rotate([-a,0,0])
        translate([0,-pivot_y,-pivot_z]) children();
}

module snooze() {
    dimension = pivot_w/2;
    difference() {
        union() {
            hull() {
                axis_x(pivot_x-dimension,pivot_y,pivot_z) cylinder(d=9,h=pivot_w);
                block([pivot_x-dimension,-1.7,rocker_face-1.0],
                      [pivot_x+dimension,3,rocker_face]);
            }
            block([snooze_x-2.8,-1.9,rocker_face-1.0],
                  [pivot_x+dimension,3,rocker_face]);
            hull() {
                block([snooze_x-dimension,1,rocker_face-1.0],
                      [snooze_x+dimension,3,rocker_face-0.2]);
                block([snooze_x-dimension,6,p+3.7],
                      [snooze_x+dimension,8,p+6.2]);
            }
            block([snooze_x-dimension,6,p+3.7],
                  [snooze_x+dimension,top_rest+3.8,p+6.2]);
            // Keep the bridge over the clock; the cylindrical foot sits over the snooze bar.
            hull() {
                block([snooze_x-dimension,top_rest+0.4,p+3.7],
                      [snooze_x+dimension,top_rest+3.8,p+6.2]);
                block([top_x-2.5,top_rest+0.4,top_z-2.5],
                      [top_x+2.5,top_rest+3.8,top_z+2.5]);
            }
            translate([top_x,top_rest,top_z]) rotate([-90,0,0]) cylinder(d=5,h=1.4);
            axis_x(pivot_x+dimension-0.5,3.5,p+2.6) cylinder(d=3.4,h=3.2);
            // A toe just touches the fixed upright at the released angle.
            hull() {
                block([pivot_x+dimension-1,1.1,p+1.65],[pivot_x+dimension,3.2,p+2.3]);
                block([pivot_x+dimension-1,1.1,p+4.55],[pivot_x+4.6,3.2,p+5.04]);
            }
        }
        axis_x(pivot_x-dimension-e,pivot_y,pivot_z) cylinder(d=pivot_bore,h=pivot_w+2*e);
    }
}

module bushing() {
    difference() {
        cylinder(d=5.25,h=pivot_sleeve_l);
        translate([0,0,-e]) cylinder(d=3.35,h=pivot_sleeve_l+2*e);
    }
}

module clock_model() {
    color("#25262b") clock_case();
    color("#585960") for (i=[1:4])
        translate([button_x(i),0,clock_d-e]) cylinder(d=5,h=rear_rise+e);
    color("#585960") translate([0,edge_y-e,clock_d-top_back_gap-top_depth/2])
        rotate([-90,0,0]) rounded(top_span,top_depth,2,0,top_rise+e);
}

module clock_case() {
    difference() {
        translate([0,-row_y,0]) rounded(clock_w,clock_h,body_radius,0,clock_d);
        for (i=[1:4])
            translate([button_x(i),0,clock_d-1.7]) cylinder(d=5.35,h=1.7+e);
    }
}

module press_at(x,a) {
    translate([x,press_y,press_z]) rotate([-a,0,0]) axis_x(-arm_thickness/2,0,0)
        children();
}

module selector_at(x) {
    translate([selector_x,selector_y,selector_face-horn_face])
        rotate([0,0,select_angle(x)]) rotate([180,0,0]) children();
}

module assembly() {
    x = target_x(selected);
    angle = pressed && selected>0 ? (selected==5 ? snooze_press_angle : press_angle) : release_angle;
    if (show_clock) clock_model();
    color("#343943") cradle();
    color("#687785") frame();
    color("#dcaa52") translate([x,0,0]) carriage();
    selector_mount() servo();
    translate([x,0,0]) press_mount() servo();
    color("#df7929") selector_at(x) selector_arm();
    color("#ff8c39") press_at(x,angle) press_arm();
    color("#c56841") rocker_at(selected==5 ? snooze_angle(angle) : 0) snooze();
    color("#696c76") axis_x(pivot_x+3.05-pivot_sleeve_l,pivot_y,pivot_z) bushing();
}

module fit_carriage() {
    translate([0,-rail_y,-rail_z-0.18]) difference() {
        block([0,rail_y-9,rail_z+0.18],[10,rail_y+9,rail_z+7.6]);
        rail_section(-e,10+2*e,fit);
    }
}

// Assembly-space geometry is available to the mesh verifier via raw_* exports.
if (part=="assembly") assembly();
else if (part=="raw_clock") clock_case();
else if (part=="raw_cradle") cradle();
else if (part=="raw_frame") frame();
else if (part=="raw_carriage") carriage();
else if (part=="raw_snooze") snooze();
else if (part=="raw_press_servo") press_mount() servo();
else if (part=="raw_selector_servo") selector_mount() servo();
else if (part=="cradle") translate([0,row_y,2]) cradle();
else if (part=="frame") translate([0,rail_z+23,40.2]) rotate([90,0,0]) frame();
else if (part=="carriage") rotate([0,-90,0]) translate([13.6,28,-rail_z]) carriage();
else if (part=="selector_arm") selector_arm();
else if (part=="press_arm") press_arm();
else if (part=="snooze") rotate([0,90,0]) translate([-pivot_x-5.5,0,-p]) snooze();
else if (part=="bushing") bushing();
else if (part=="fit_rail") translate([0,-rail_y,-rail_z]) rail_section(0,10);
else if (part=="fit_carriage") fit_carriage();
