// ==========================================================
// FULL RESTORED LID - WITH ALL LABELS AND BRANDING
// ==========================================================

$fn = 60;
length = 155; width = 80; r_ext = 4.0; c_ext = 1.5; 
usb_flat_l = 26.5; shift = 3.5;
usb1_x_pos = (length - 8.5 - 4 - usb_flat_l) - shift;
v_hole1_x = (usb1_x_pos - 5 - 7.5); 
v_hole2_x = v_hole1_x - 7.5 - 10.0; 
left_jack_center_y = width / 2;
dc_jacks_back_x = 8.5 + 6 + 6; // Re-defined based on master dimensions

lid();

module lid() {
    lid_t = 3.5; text_depth = 0.5; overlap = 0.1;
    difference() {
        hull() {
            for(x=[r_ext, length-r_ext], y=[r_ext, width-r_ext]) 
                translate([x, y, 0]) cylinder(r=r_ext, h=0.01);
            for(x=[r_ext, length-r_ext], y=[r_ext, width-r_ext]) 
                translate([x, y, lid_t-c_ext]) cylinder(r=r_ext-c_ext, h=0.01);
            for(x=[r_ext, length-r_ext], y=[r_ext, width-r_ext]) 
                translate([x, y, lid_t]) cylinder(r=r_ext-c_ext, h=0.01);
        }
        for(x=[4.25, length-4.25], y=[4.25, width-4.25]) {
            translate([x, y, -1]) cylinder(d=3.4, h=lid_t + 2);
            translate([x, y, lid_t - 1.5]) cylinder(d=6.0, h=2);
        }

        // --- BRANDING ---
        translate([length/2 + 2.5, width/2, lid_t - text_depth + overlap])
            linear_extrude(height = text_depth)
                text("Astro Power Box", size = 4.2, font = "Orbitron:style=Bold", halign = "center", valign = "center");

        translate([length/2 - 27.5, width/2, lid_t - text_depth + overlap])
            linear_extrude(height = text_depth) {
                difference() {
                    circle(r = 4.5);
                    translate([2.0, 0.8, 0]) circle(r = 4.1);
                }
            }

        // --- LABELS ---
        translate([8, left_jack_center_y, lid_t - text_depth + overlap])
            rotate([0, 0, 90])
                linear_extrude(height = text_depth)
                    text("12v Output", size = 3.0, font = "Helvetica:style=Bold", halign = "center", valign = "center");

        translate([usb1_x_pos + (usb_flat_l / 2), 9, lid_t - text_depth + overlap])
            linear_extrude(height = text_depth)
                text("5V - 5A", size = 2.8, font = "Helvetica:style=Bold", halign = "center", valign = "center");

        v_label_center_x = (v_hole1_x + (v_hole2_x + 7.5)) / 2;
        translate([v_label_center_x, 9, lid_t - text_depth + overlap])
            linear_extrude(height = text_depth)
                text("5v - 3Amp", size = 2.8, font = "Helvetica:style=Bold", halign = "center", valign = "center");

        // Rear Panel Labels
        translate([(dc_jacks_back_x - 3), width - 7, lid_t - text_depth + overlap])
            linear_extrude(height = text_depth) text("DEW", size = 2.8, font = "Helvetica:style=Bold", halign = "center", valign = "center");
        translate([(dc_jacks_back_x - 3), width - 11, lid_t - text_depth + overlap])
            linear_extrude(height = text_depth) text("9V", size = 2.8, font = "Helvetica:style=Bold", halign = "center", valign = "center");
        translate([(dc_jacks_back_x - 3) + (1 * 17), width - 7, lid_t - text_depth + overlap])
            linear_extrude(height = text_depth) text("BAT", size = 2.8, font = "Helvetica:style=Bold", halign = "center", valign = "center");
        translate([(dc_jacks_back_x - 3) + (1 * 17), width - 11, lid_t - text_depth + overlap])
            linear_extrude(height = text_depth) text("12v", size = 2.8, font = "Helvetica:style=Bold", halign = "center", valign = "center");
        translate([(dc_jacks_back_x - 3) + (2 * 17), width - 7, lid_t - text_depth + overlap])
            linear_extrude(height = text_depth) text("INPUT", size = 2.5, font = "Helvetica:style=Bold", halign = "center", valign = "center");
        translate([(dc_jacks_back_x - 3) + (2 * 17), width - 11, lid_t - text_depth + overlap])
            linear_extrude(height = text_depth) text("14v", size = 2.5, font = "Helvetica:style=Bold", halign = "center", valign = "center");
    }
}