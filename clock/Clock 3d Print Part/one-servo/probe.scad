include <clock_one_servo.scad>

sample = "dims";
if (sample == "dims") {
    echo(rear_origin=rear_origin,top_origin=top_origin,guide_front=guide_front1,
         keeper_z=keeper_z1,thumb_z=thumb_z1,head_top=head_top1,
         rear_xs=rear_xs,shaft_a=shaft_a,shaft_b=shaft_b,dial_x=dial_x,
         rear_wire_y=rear_wire_y,top_wire_y=top_wire_y,
         rear_cable_sleeve_z=rear_cable_sleeve_z,top_cable_sleeve_z=top_cable_sleeve_z,
         journal_l=journal_l,left_journal_x=left_journal_x,right_journal_x=right_journal_x,
         spacer_left_x=spacer_left_x,spacer_right_x=spacer_right_x,
         detent_x=detent_x,lobe_t=lobe_t,axis_y=axis_y,axis_z=axis_z,
         follower_z=follower_z,driver_x=driver_x,driver_t=driver_t,pawl_x=pawl_x,
         servo_face_x=servo_face_x,cam_tip=cam_tip,cam_offset=cam_offset,
         cam_base=cam_base,cam_heading=cam_heading,cam_slack=cam_slack,
         pawl_offset=pawl_offset,pawl_max_deflect=pawl_max_deflect,pivot=pivot,
         finger_r=finger_r,pawl_tip_r=pawl_tip_r,ratchet_root=ratchet_root,
         ratchet_major=ratchet_major,detent_window=detent_window,
         index_q=index_command,press_q=press_command,press_limit=press_limit,
         lobebase=lobebase,lobe_nose=lobe_nose,lobe_center_r=lobe_center_r,lobe_r=lobe_r,
         drum_gap=drum_gap,manual_stop=manual_stop,cable_slack=cable_slack);
}
else if (sample == "clock") clock_case_model();
else if (sample == "servo") servo_proxy();
else if (sample == "tip") translate([0,0,0.45]) cylinder(d=4.8,h=1.5);
else if (sample == "axle_head") cylinder(d=7.6,h=2.2);
