// Clock servo attachment, revision 3. Millimeters and degrees.
// The front of the clock is Z=0. Rear motion is toward -Z in the assembly.

/* [View and export] */
part = "assembly"; // [assembly, single_channel, cradle, rear_guide, rear_upper, rear_lower, rear_keeper, top_guide, top_carrier, top_keeper, plunger, roller, servo_cover, clock_fit, servo_fit, slide_fit]
active_button = 0; // [0:Released, 1:Rear 1, 2:Rear 2, 3:Rear 3, 4:Rear 4, 5:Top]
show_clock = true;
show_servo_covers = true;
show_springs = true;

/* [Clock] */
clock_w = 92.1;
clock_h = 57.2;
clock_d = 25.4;
clock_corner_r = 10;
case_clearance = 0.8;   // Total clearance across width and height

rear_button_pitch = 10;
rear_button_d = 5;
rear_row_drop = 15;    // Top edge to center of row
rear_row_x = 0;        // Positive is right when viewed from front
rear_button_rise = 0.8;
rear_mount_drop = 17.8; // Centers the slots across the range of supplied offsets
rear_y_adjust = 3.5;   // Each direction, after a baseline slot clearance
rear_x_adjust = 0.7;

top_button_span = 35;
top_button_depth = 10;
top_button_back_gap = 6;
top_button_rise = 1.2;
top_press_x = 12;

/* [Servo and stock horn] */
servo_case_l = 23;
servo_case_w = 12.2;
servo_behind_flange = 17;
servo_fit_xy = 0.75;
servo_shaft_to_short_end = 5.8;
servo_ear_pitch = 27;
servo_shaft_to_near_ear = 8.25;
servo_ear_adjust = 0.55;
horn_radius = 12;
horn_face = 8;          // Mounting flange to outer face of horn
horn_washer = 0.25;     // Washer between the horn and roller
roller_d = 4.8;
roller_len = 4.4;
roller_bore = 2.3;
axle_head_d = 3.8;      // M2 low-profile button head
axle_head_h = 1.25;
axle_thread_l = 10;
axle_nut_h = 2.5;
cover_wall = 1.4;
cover_nut_space = 6;

/* [Plunger and spring] */
rest_angle = 38;
touch_angle = 52;
press_angle = 64;
end_angle = 69;         // Upper limit of the intended servo sweep
stroke_limit = 1.85;    // Mechanical stop, measured from release
slider_d = 5.0;
slider_flat = 3.8;
slide_clearance = 0.45; // Total width clearance, tune with slide_fit
guide_front = 3.2;     // From resting button face to front of guide
guide_t = 10.4;
spring_length_installed = 6.5;
spring_od = 7.15;
spring_id = 5.15;
spring_seat_depth = 0.4;
head_t = 3.0;
nose_pilot = 2.55;      // M3 tap
nose_head_d = 4.8;     // Proxy for the nylon adjustment screw head
nominal_tip_gap = 0.45; // Change the real gap by turning the nose screw
wing_y = 9.1;
wing_width = 8.7;

/* [Frame and fasteners] */
wall = 2.6;
front_lip = 2.0;
rear_rim_extra = 1.4;
carrier_t = 3.8;
keeper_t = 3.2;
ledge_t = 4.4;
m3_clear = 3.4;
m3_pilot = 2.65;
capture_hex_af = 5.8;

$fn = 40;
eps = 0.025;
inner_w = clock_w + case_clearance;
inner_h = clock_h + case_clearance;
clock_top = clock_h / 2;
frame_x = inner_w/2 + wall;
frame_y = inner_h/2 + wall;
rear_plane = clock_d + rear_button_rise;
rear_mount_z = rear_plane + guide_front;
rear_row_y = clock_top - rear_row_drop;
rear_bolt_y = clock_top - rear_mount_drop;
top_plane = clock_top + top_button_rise;
top_press_z = clock_d - top_button_back_gap - top_button_depth/2;

guide_back = guide_front + guide_t;
head_bottom = guide_back - spring_seat_depth + spring_length_installed;
head_top = head_bottom + head_t;
keeper_z = head_top + 11.9;
return_shoulder_h = 2.0;
return_shoulder_d = 7.3;
stop_top = head_bottom - stroke_limit;
stem_front = guide_front - 1.05;
keeper_half_y = 4.35;
keeper_slot_w = 5.2;
tail_d = 4.35;
pad_w = 8.4;
pad_y = 7.8;
pad_t = 2.8;
stop_inner_y = 4.4;
wing_y_min = -5.5;
wing_y_max = wing_y + roller_len/2 - 0.2;
rear_keeper_posts = [-24, 24];
top_keeper_posts = [-11.8, 11.8];

roller_start_w = horn_face + horn_washer;
flange_y = wing_y + roller_start_w + roller_len/2;
shaft_u = -horn_radius * (cos(touch_angle) + cos(end_angle))/2;
shaft_v = head_top + horn_radius * sin(touch_angle) + roller_d/2;
body_mid_v = shaft_v + servo_shaft_to_short_end - servo_case_l/2;
ear_far_v = shaft_v + servo_shaft_to_near_ear - servo_ear_pitch;
ear_near_v = shaft_v + servo_shaft_to_near_ear;
seat_lo = ear_far_v - 4.3;
seat_hi = ear_near_v + 4.3;
seat_w = servo_case_w + servo_fit_xy + 5.4;
thumb_z = seat_hi + 6.1;
shelf_holes_v = [32, 40];
ledge_y = flange_y + carrier_t;
wall_out_x = 7.4;
bank_end_x = 4.35;
side_wall_inboard_x = 4.65;
tower_x = frame_x + 3.4;
top_tower_x = -21.2;
top_cradle_bolt_x = [32, 42];
top_cradle_bolt_y = clock_top + 3;
top_flange_z = top_press_z + flange_y;

function rear_x(i) = (i - 1.5) * rear_button_pitch;
function orient_bank(i) = i % 2 == 0 ? 1 : -1;
function roller_x(angle) = shaft_u + horn_radius*cos(angle);
function travel_at(angle) = max(0, horn_radius*(sin(angle) - sin(touch_angle)));
function pin_travel(angle) = min(stroke_limit, travel_at(angle));

assert(slide_clearance > 0 && spring_id > slider_d && spring_od < stop_inner_y*2,
       "Check plunger, spring, and guide sizes.");
assert(end_angle < 90 && rest_angle < touch_angle
       && touch_angle < press_angle && press_angle <= end_angle,
       "Angles must follow the rising part of the horn arc.");
assert(travel_at(end_angle) < stroke_limit,
       "Servo end angle drives into the manual stroke stop.");
assert(abs(rear_row_y - rear_bolt_y) <= rear_y_adjust && abs(rear_row_x) <= rear_x_adjust,
       "Rear row is outside the mounting slots. Update rear_mount_drop or rear_x_adjust.");
assert(abs(top_press_x) + nose_head_d/2 < top_button_span/2,
       "Top pusher is outside the snooze bar.");
assert(flange_y - (horn_face - 1.35 + axle_thread_l) > tail_d/2 + 0.45,
       "The roller screw would rub the thumb stem.");
assert(keeper_z - return_shoulder_h - stroke_limit >
       head_top + roller_d + horn_radius*(sin(touch_angle)-sin(rest_angle)),
       "Increase the gap between the roller and thumb shoulder.");

// ---------- Cradle ----------

module rounded_rect(w, h, r) {
    offset(r = r) square([w - 2*r, h - 2*r], center = true);
}

module rounded_box(w, h, r, z, depth) {
    translate([0, 0, z]) linear_extrude(height = depth) rounded_rect(w, h, r);
}

module shell(depth) {
    difference() {
        rounded_box(2*frame_x, 2*frame_y, clock_corner_r + wall, -front_lip, depth + front_lip);
        rounded_box(inner_w, inner_h, clock_corner_r, -eps, depth + 2*eps);
        rounded_box(clock_w - 6, clock_h - 6, clock_corner_r - 2,
                    -front_lip - eps, front_lip + 2*eps);
        // Full opening above the snooze bar. The front lip is lower than the button.
        translate([-(top_button_span+5)/2, clock_top - 1, -eps])
            cube([top_button_span + 5, wall + 4, depth + 2*eps]);
        // Give the lower battery cover ridge a path in from the back.
        if (depth > 4)
            translate([-29, -frame_y - eps, 4])
                cube([58, wall + 4, depth - 4 + eps]);
    }
}

module retaining_boss() {
    hull() {
        translate([tower_x - 5.95, rear_bolt_y - 9, rear_mount_z - 10])
            cube([11.9, 18, 10]);
        translate([frame_x - 1.5, rear_bolt_y - 9, rear_mount_z - 18])
            cube([1.5, 18, 1]);
    }
}

module cradle() {
    difference() {
        union() {
            shell(clock_d + rear_rim_extra);
            for (s = [-1, 1]) {
                scale([s, 1, 1]) retaining_boss();
                // Rear feet widen the footprint under the motor assembly.
                translate([s*35.1 - 3.8, -frame_y - 1.2, -front_lip])
                    cube([7.6, 3.9, rear_plane + seat_hi - 4 + front_lip]);
            }
            for (x = top_cradle_bolt_x)
                translate([x - 4.0, top_cradle_bolt_y - 2.65, 5])
                    cube([8, 5.3, top_flange_z - 5]);
        }
        for (s = [-1, 1]) {
            translate([s*tower_x, rear_bolt_y, rear_mount_z - 4])
                cylinder(d = m3_clear, h = 4 + eps);
            // Insert M3 hex nuts through the front of the two side bosses.
            translate([s*tower_x, rear_bolt_y, -front_lip - eps])
                cylinder(d = capture_hex_af/cos(30), h = rear_mount_z + front_lip - 3.25, $fn = 6);
        }
        for (x = top_cradle_bolt_x)
            translate([x, top_cradle_bolt_y, top_flange_z - 8])
                cylinder(d = m3_pilot, h = 8 + eps);
    }
}

// ---------- Linear guide, plunger, keeper ----------

module shaft_profile(d, flat) {
    intersection() {
        circle(d = d);
        square([d + 1, flat], center = true);
    }
}

module keyed_bore(z, height) {
    translate([0, 0, z])
        linear_extrude(height = height)
            shaft_profile(slider_d + slide_clearance, slider_flat + slide_clearance);
}

module guide_strip(positions, posts) {
    x0 = min(posts) - 4;
    x1 = max(posts) + 4;
    difference() {
        union() {
            translate([x0, -6.1, guide_front]) cube([x1-x0, 12.2, guide_t]);
            for (s = [-1, 1])
                translate([x0, s*(stop_inner_y + 0.85) - 0.85, guide_back - eps])
                    cube([x1-x0, 1.7, stop_top - guide_back + eps]);
            for (x = posts)
                translate([x, 0, guide_back - eps])
                    cylinder(d = 6.9, h = keeper_z - guide_back + eps);
        }
        for (x = positions)
            translate([x, 0, 0]) {
                keyed_bore(guide_front - eps, guide_t + 2*eps);
                translate([0, 0, guide_back - spring_seat_depth])
                    cylinder(d = spring_od + 0.45, h = spring_seat_depth + eps);
            }
        for (x = posts)
            translate([x, 0, keeper_z - 6.5])
                cylinder(d = m3_pilot, h = 6.5 + eps);
    }
}

module keeper(positions, posts) {
    x0 = min(posts) - 4;
    w = max(posts) + 4 - x0;
    difference() {
        translate([x0, -keeper_half_y, keeper_z]) cube([w, 2*keeper_half_y, keeper_t]);
        // The open slots let the keeper slide under all thumb pads together.
        for (x = positions)
            translate([x, 0, keeper_z - eps]) union() {
                cylinder(d = keeper_slot_w, h = keeper_t + 2*eps);
                translate([-keeper_slot_w/2, 0, 0])
                    cube([keeper_slot_w, keeper_half_y + eps, keeper_t + 2*eps]);
            }
        for (x = posts)
            translate([x, 0, keeper_z - eps]) cylinder(d = m3_clear, h = keeper_t + 2*eps);
    }
}

module plunger() {
    difference() {
        union() {
            translate([0, 0, stem_front])
                linear_extrude(height = head_bottom - stem_front + eps)
                    shaft_profile(slider_d, slider_flat);
            translate([0, (wing_y_min+wing_y_max)/2, 0])
                rounded_box(wing_width, wing_y_max-wing_y_min, 0.7, head_bottom, head_t);
            translate([0, 0, head_top - eps])
                cylinder(d = tail_d, h = thumb_z - pad_t - head_top + 2*eps);
            translate([0, 0, keeper_z - return_shoulder_h])
                cylinder(d = return_shoulder_d, h = return_shoulder_h);
            hull() {
                translate([0, 0, thumb_z - pad_t - 2.2]) cylinder(d = tail_d, h = 0.4);
                rounded_box(pad_w, pad_y, 1.4, thumb_z - pad_t, 0.4);
            }
            rounded_box(pad_w, pad_y, 1.4, thumb_z - pad_t, pad_t);
        }
        translate([0, 0, stem_front - eps]) cylinder(d = nose_pilot, h = 10.2);
    }
}

module nose_screw() {
    head_h = 1.5;
    translate([0, 0, nominal_tip_gap])
        cylinder(d = nose_head_d, h = head_h);
    translate([0, 0, nominal_tip_gap + head_h - eps])
        cylinder(d = 3, h = 8);
}

// ---------- Side supports and servo mounts ----------

module side_support(x, outside, signs) {
    translate([x, 0, 0]) scale([outside, 1, 1])
        difference() {
            union() {
                translate([-5.6, -9.7, guide_front])
                    cube([5.6+wall_out_x, 19.4, 4.8]);
                for (s = signs)
                    scale([1, s, 1]) {
                        // Ramped outside wall and ledge for a plate printed separately.
                        hull() {
                            translate([side_wall_inboard_x, 0, guide_front])
                                cube([wall_out_x-side_wall_inboard_x, 9.7, 0.8]);
                            translate([side_wall_inboard_x, 0, 21])
                                cube([wall_out_x-side_wall_inboard_x, ledge_y+ledge_t,
                                      seat_hi-21]);
                        }
                        hull() {
                            translate([side_wall_inboard_x, ledge_y, 21])
                                cube([wall_out_x-side_wall_inboard_x, ledge_t, 1.2]);
                            translate([-5.1, ledge_y, 31])
                                cube([wall_out_x+5.1, ledge_t, seat_hi-31]);
                        }
                    }
            }
            for (s = signs, v = shelf_holes_v)
                translate([0, s*(ledge_y+ledge_t/2), v])
                    rotate([90, 0, 0]) cylinder(d = m3_clear, h = ledge_t + 2*eps, center = true);
        }
}

rear_positions = [for (i = [0:3]) rear_x(i)];

module rear_guide() {
    difference() {
        union() {
            guide_strip(rear_positions, rear_keeper_posts);
            for (s = [-1, 1]) {
                side_support(s*tower_x, s, [-1, 1]);
                // These offset arms leave the lower half of the rear open.
                scale([s, 1, 1])
                    hull() {
                        translate([25.8, -2, guide_front])
                            cube([1, 8, guide_t]);
                        translate([tower_x - 5.4, 2, guide_front])
                            cube([1, 6, 4.8]);
                    }
                // A compressible pad here keeps the clock seated against the front lip.
                translate([s*42.6 - 3.2, 1.2, guide_front])
                    cube([6.4, 7.2, 4.8]);
            }
        }
        for (s = [-1, 1])
            translate([s*tower_x, 0, guide_front - eps])
                hull()
                    for (dy = [-rear_y_adjust, rear_y_adjust])
                        translate([0, dy, 0])
                            scale([1+2*rear_x_adjust/m3_clear, 1, 1])
                                cylinder(d = m3_clear, h = 4.8 + 2*eps);
    }
}

module top_guide() {
    difference() {
        union() {
            guide_strip([0], top_keeper_posts);
            side_support(top_tower_x, -1, [1]);
            translate([top_tower_x, -5.9, guide_front])
                cube([-top_tower_x - 14, 11.8, 4.8]);
        }
        // Windows on the underside clear the two cradle bosses during installation.
        for (x = top_cradle_bolt_x)
            translate([top_press_x - x - 4.3, 4.7 - top_press_z, guide_front - eps])
                cube([8.6, top_flange_z - 4.4,
                      top_cradle_bolt_y + 2.95 - top_plane - guide_front + eps]);
    }
}

// Carrier coordinates: U along the button row, V outward from the clock,
// W toward the servo output. The ear seats are at W=0.
module servo_pose(s, x = 0) {
    translate([x, s*flange_y, 0])
        rotate([90, 0, 0])
            rotate([0, s == 1 ? 0 : 180, 0]) children();
}

module seat_blank(u = 0) {
    translate([u + shaft_u - seat_w/2, seat_lo, -carrier_t])
        cube([seat_w, seat_hi - seat_lo, carrier_t]);
}

module seat_cuts(u = 0) {
    translate([u + shaft_u, body_mid_v, 0])
        rounded_box(servo_case_w + servo_fit_xy, servo_case_l + servo_fit_xy,
                    0.48, -carrier_t - eps, carrier_t + 2*eps);
    for (v = [ear_far_v, ear_near_v])
        translate([u + shaft_u, v, -carrier_t - eps])
            hull()
                for (dy = [-servo_ear_adjust, servo_ear_adjust])
                    translate([0, dy, 0]) cylinder(d = 2.3, h = carrier_t + 2*eps);
}

module carrier_holes(x, vs) {
    for (v = vs)
        translate([x, v, -carrier_t - eps])
            cylinder(d = m3_clear, h = carrier_t + 2*eps);
}

module rear_carrier(s) {
    offsets = [for (i = [0:3]) if (orient_bank(i) == s) s*rear_x(i)];
    support_half_w = tower_x + bank_end_x;
    difference() {
        union() {
            for (u = offsets) seat_blank(u);
            translate([-support_half_w, 24, -carrier_t])
                cube([2*support_half_w, seat_hi-24, carrier_t]);
        }
        for (u = offsets) seat_cuts(u);
        for (x = [-tower_x, tower_x]) carrier_holes(x, shelf_holes_v);
        for (x = [-36, 33])
            translate([x - 2.8, 31, -carrier_t - eps])
                cube([5.6, 2.6, carrier_t + 2*eps]);
    }
}

module top_carrier() {
    v_cradle = top_cradle_bolt_y - top_plane;
    difference() {
        union() {
            seat_blank();
            translate([top_tower_x - bank_end_x, 24, -carrier_t])
                cube([-top_tower_x + bank_end_x, seat_hi - 24, carrier_t]);
            hull() {
                for (x = top_cradle_bolt_x)
                    translate([top_press_x - x, v_cradle, -carrier_t])
                        cylinder(d = 8, h = carrier_t);
                translate([top_tower_x + 1.2, 7.2, -carrier_t])
                    cylinder(d = 7, h = carrier_t);
            }
            hull() {
                translate([top_tower_x + 1.2, 7.2, -carrier_t])
                    cylinder(d = 7, h = carrier_t);
                translate([shaft_u-seat_w/2, 12, -carrier_t])
                    cube([6, 17, carrier_t]);
            }
        }
        seat_cuts();
        carrier_holes(top_tower_x, shelf_holes_v);
        for (x = top_cradle_bolt_x) carrier_holes(top_press_x - x, [v_cradle]);
        // Keep the carrier lugs out of the clock's rear insertion path.
        translate([-clock_w, -10, -carrier_t - eps])
            cube([2*clock_w, 10 + clock_top + 0.3 - top_plane, carrier_t + 2*eps]);
    }
}

module servo_fit() {
    translate([-shaft_u, -seat_lo, carrier_t])
        difference() {
            seat_blank();
            seat_cuts();
        }
}

module slide_fit() {
    difference() {
        rounded_box(11, 11, 1.1, 0, guide_t);
        keyed_bore(-eps, guide_t + 2*eps);
    }
}

module servo_cover() {
    w = servo_case_w + servo_fit_xy;
    l = servo_case_l + servo_fit_xy;
    h = servo_behind_flange - cover_nut_space + cover_wall;
    difference() {
        translate([-w/2-cover_wall, -cover_wall, 0])
            cube([w+2*cover_wall, l+cover_wall, h]);
        translate([-w/2, 0, cover_wall])
            cube([w,l+eps,h]);
    }
}

module roller() {
    difference() {
        cylinder(d = roller_d, h = roller_len);
        translate([0, 0, -eps]) cylinder(d = roller_bore, h = roller_len + 2*eps);
    }
}

// ---------- Assembly and mechanical proxies ----------

module rear_pose() {
    translate([rear_row_x, rear_row_y, rear_plane]) children();
}

module top_pose() {
    translate([top_press_x, top_plane, top_press_z])
        rotate([90, 0, 180]) children();
}

module servo_body() {
    translate([shaft_u, body_mid_v, -servo_behind_flange])
        rounded_box(servo_case_w, servo_case_l, 0.65, 0, servo_behind_flange + horn_face - 3);
    hull()
        for (v = [ear_far_v, ear_near_v])
            translate([shaft_u, v, 0]) cylinder(d = 6, h = 1.65);
    // The spline seats in the matching horn bore at the hub.
    translate([shaft_u, shaft_v, 0]) cylinder(d = 5.8, h = horn_face - 1.35);
}

module cover_in_place() {
    translate([shaft_u, body_mid_v + (servo_case_l+servo_fit_xy)/2,
               -servo_behind_flange - cover_wall])
        rotate([0, 0, 180]) servo_cover();
}

module horn_pose(angle) {
    translate([shaft_u, shaft_v, 0]) rotate([0, 0, -angle]) children();
}

module horn_body(angle) {
    horn_pose(angle)
        translate([0, 0, horn_face - 1.35])
            hull() {
                cylinder(d = 6.2, h = 1.35);
                translate([horn_radius, 0, 0]) cylinder(d = 4.2, h = 1.35);
            }
}

module roller_in_place(angle) {
    horn_pose(angle)
        translate([horn_radius, 0, roller_start_w]) roller();
}

module roller_hardware(angle, shaft = true) {
    outer_w = roller_start_w + roller_len;
    head_face_w = horn_face - 1.35;
    horn_pose(angle) translate([horn_radius, 0, 0]) {
        translate([0, 0, head_face_w - axle_head_h])
            cylinder(d = axle_head_d, h = axle_head_h);
        translate([0, 0, outer_w])
            cylinder(d = 4.6, h = horn_washer + axle_nut_h, $fn = 6);
        translate([0, 0, outer_w + horn_washer + axle_nut_h])
            cylinder(d = 2, h = head_face_w + axle_thread_l - outer_w - horn_washer - axle_nut_h);
        if (shaft)
            translate([0, 0, head_face_w])
                cylinder(d = 2, h = outer_w + horn_washer + axle_nut_h - head_face_w);
    }
}

module moving_plunger(s, x, travel) {
    translate([x, 0, -travel])
        rotate([0, 0, s == 1 ? 0 : 180]) children();
}

module spring_proxy(travel) {
    h = spring_length_installed - travel;
    // Show the spring as horizontal wire sections for inspecting clearances.
    for (i = [1:5])
        translate([0, 0, guide_back - spring_seat_depth + h*i/6])
            difference() {
                cylinder(d = spring_od, h = 0.35);
                translate([0, 0, -eps]) cylinder(d = spring_id, h = 0.35 + 2*eps);
            }
}

module channel(s, x, angle) {
    travel = pin_travel(angle);
    color("#ffc16c") moving_plunger(s, x, travel) plunger();
    color("#d7dde2") moving_plunger(s, x, travel) nose_screw();
    if (show_springs)
        color("#aab5bc") translate([x,0,0]) spring_proxy(travel);
    servo_pose(s, x) {
        color("#3c628c") servo_body();
        if (show_servo_covers) color("#2b5266") cover_in_place();
        color("#e9e0c8") horn_body(angle);
        color("#f6cc76") roller_in_place(angle);
        color("#d7dde2") roller_hardware(angle);
    }
}

module clock_case_model() {
    difference() {
        rounded_box(clock_w, clock_h, clock_corner_r, 0, clock_d);
        // Recesses permit the proxy buttons to travel into the case.
        rear_pose()
            for (i = [0:3])
                translate([rear_x(i), 0, -3.3]) cylinder(d = 6.3, h = 3.5);
        translate([0, clock_top, top_press_z])
            rotate([-90, 0, 0])
                rounded_box(top_button_span+0.7, top_button_depth+0.7, 1.8, -3, 3.5);
    }
}

module clock_proxy() {
    color("#313b4e") clock_case_model();
    color("#9bbcc4") rounded_box(clock_w - 14, clock_h - 15, 5.0, -0.2, 0.22);
    color("#6d7886") rear_pose()
        for (i = [0:3]) {
            d = active_button == i+1 ? max(0, travel_at(press_angle)-nominal_tip_gap) : 0;
            translate([rear_x(i), 0, -1.1-d]) cylinder(d = rear_button_d, h = 1.1);
        }
    color("#6d7886")
        translate([0, top_plane - (active_button == 5 ? max(0, travel_at(press_angle)-nominal_tip_gap) : 0),
                   top_press_z])
            rotate([-90, 0, 0])
                rounded_box(top_button_span, top_button_depth, 1.8, -1.9, 1.9);
}

module rear_fixed() {
    rear_guide();
    keeper(rear_positions, rear_keeper_posts);
    for (s = [-1, 1]) servo_pose(s) rear_carrier(s);
}

module top_fixed() {
    top_guide();
    keeper([0], top_keeper_posts);
    servo_pose(1) top_carrier();
}

module assembly() {
    if (show_clock) clock_proxy();
    color("#276f71") cradle();
    rear_pose() {
        color("#367f83") rear_guide();
        color("#51a1a3") keeper(rear_positions, rear_keeper_posts);
        for (s = [-1, 1]) color("#397d90") servo_pose(s) rear_carrier(s);
        for (i = [0:3])
            channel(orient_bank(i), rear_x(i), active_button == i+1 ? press_angle : rest_angle);
    }
    top_pose() {
        color("#367f83") top_guide();
        color("#51a1a3") keeper([0], top_keeper_posts);
        color("#397d90") servo_pose(1) top_carrier();
        channel(1, 0, active_button == 5 ? press_angle : rest_angle);
    }
}

if (part == "assembly") assembly();
else if (part == "single_channel") {
    color("#367f83") top_guide();
    color("#51a1a3") keeper([0], top_keeper_posts);
    color("#397d90") servo_pose(1) top_carrier();
    channel(1, 0, active_button == 5 ? press_angle : rest_angle);
}
else if (part == "cradle") translate([0, 0, front_lip]) cradle();
else if (part == "rear_guide") translate([0, 0, -guide_front]) rear_guide();
else if (part == "rear_upper") translate([0, 0, carrier_t]) rear_carrier(1);
else if (part == "rear_lower") translate([0, 0, carrier_t]) rear_carrier(-1);
else if (part == "rear_keeper") translate([0, 0, -keeper_z]) keeper(rear_positions, rear_keeper_posts);
else if (part == "top_guide") translate([0, 0, -guide_front]) top_guide();
else if (part == "top_carrier") translate([0, 0, carrier_t]) top_carrier();
else if (part == "top_keeper") translate([0, 0, -keeper_z]) keeper([0], top_keeper_posts);
else if (part == "plunger") translate([0, 0, thumb_z]) rotate([180, 0, 0]) plunger();
else if (part == "roller") roller();
else if (part == "servo_cover") servo_cover();
else if (part == "clock_fit") translate([0, 0, front_lip]) shell(3);
else if (part == "servo_fit") servo_fit();
else if (part == "slide_fit") slide_fit();
