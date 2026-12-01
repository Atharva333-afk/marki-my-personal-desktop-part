// Shared motion and hardware proxies consumed by verify_design.py.
include <../clock_actuator_mount.scad>

probe = "dimensions";
if (probe == "dimensions") {
    echo(front_lip=front_lip, guide_front=guide_front, carrier_t=carrier_t,
         keeper_z=keeper_z, keeper_t=keeper_t, thumb_z=thumb_z,
         seat_hi=seat_hi, frame_y=frame_y);
    echo(rear_origin=[rear_row_x,rear_row_y,rear_plane],
         rear_positions=rear_positions, rear_bolt_y=rear_bolt_y,
         rear_y_adjust=rear_y_adjust, rear_x_adjust=rear_x_adjust,
         top_origin=[top_press_x,top_plane,top_press_z]);
    echo(flange_y=flange_y, shaft_u=shaft_u, shaft_v=shaft_v,
         roller_start_w=roller_start_w, horn_radius=horn_radius, roller_d=roller_d,
         roller_len=roller_len, wing_y=wing_y, wing_width=wing_width,
         rest=rest_angle, touch=touch_angle, press=press_angle, end=end_angle,
         stop=stroke_limit, gap=nominal_tip_gap, slider_d=slider_d,
         spring_id=spring_id, spring_len=spring_length_installed, pad_w=pad_w, pad_t=pad_t);
}
else if (probe == "clock") clock_case_model();
else if (probe == "servo") servo_body();
else if (probe == "cover") cover_in_place();
else if (probe == "horn") translate([-shaft_u,-shaft_v,0]) horn_body(0);
else if (probe == "axle") translate([-shaft_u,-shaft_v,0]) roller_hardware(0, false);
else if (probe == "tip") translate([0,0,nominal_tip_gap]) cylinder(d=nose_head_d,h=1.5);
