// --- BOX ONLY (Print-Optimized, No USB Shelf) ---
$fn = 60; 
length = 155; width = 80; height = 28.0; wall = 3.0; pillar = 8.5;
shift = 3.5; vusb_plate_width = 24.0; jack_d = 10.0;
jack_pitch = 17.0; jack_z_clearance = 15.0; r_ext = 4.0;
usb_flat_l = 26.5; usb_mod_w = 66.6;

// MOVED 2 mm toward the right pillar (+X direction)
usb1_x_pos = (length - pillar - 4 - usb_flat_l) - shift + 2.0;

v_hole1_x = (usb1_x_pos - 5 - 7.5); 
vusb1_plate_x = v_hole1_x - 3.0 - 1.5; 
v_hole2_x = v_hole1_x - 7.5 - 10.0; 
vusb2_plate_x = v_hole2_x - 3.0 - 1.5; 
dc_new_x = pillar + 6 + (19.2 / 2); 
dc_jacks_back_x = pillar + 6 + 6;
left_jack_center_y = width / 2; 
sw_w = 19.2; sw_h = 13.0;

// PRINT-OPTIMIZED: Thicker vertical plates
vusb_plate_thickness = 2.0;     // was 1.5 mm → now 2.0 mm

main_box();

module flat_profile(l, w, h, r) {
    hull() {
        for(x=[r, l-r], y=[r, w-r]) translate([x, y, 0]) cylinder(r=r, h=h);
    }
}

module main_box() {
    difference() {
        union() {
            difference() {
                flat_profile(length, width, height, r_ext);
                translate([wall, wall, wall]) 
                    cube([length - (wall * 2), width - (wall * 2), height + 5]);
            }
            for(x=[0, length-pillar], y=[0, width-pillar])
                intersection() {
                    translate([x, y, 0]) cube([pillar, pillar, height]);
                    flat_profile(length, width, height, r_ext);
                }
            
            // Vertical USB plates - thicker
            translate([vusb1_plate_x, wall, wall]) 
                cube([vusb_plate_thickness, vusb_plate_width, height - wall]);
            translate([vusb2_plate_x, wall, wall]) 
                cube([vusb_plate_thickness, vusb_plate_width, height - wall]);
        }
        
        // Screw holes
        for(x=[4.25, length-4.25], y=[4.25, width-4.25])
            translate([x, y, height - 20]) cylinder(d=2.8, h=21);
        
        // Left audio jacks
        for (i = [-1 : 1]) 
            translate([-5, left_jack_center_y + (i * jack_pitch), jack_z_clearance]) 
                rotate([0, 90, 0]) cylinder(d=jack_d, h=15);
        
        // DC switch cutout
        translate([dc_new_x - (sw_w/2), -5, (height/2) - (sw_h/2)]) 
            cube([sw_w, 15, sw_h]);
        
        // Back DC jacks
        for (i = [0 : 2]) {
            translate([(dc_jacks_back_x - 3) + (i * jack_pitch), width + 5, jack_z_clearance]) 
                rotate([90, 0, 0]) cylinder(d=jack_d, h=15);
        }
        
        // USB cutout in right wall
        translate([usb1_x_pos + 5.0, -5, 5.0]) cube([15, 10, 8]); 
        
        // Vertical USB holes
        translate([v_hole1_x, -5, 6]) cube([7.5, 10, 15]); 
        translate([v_hole2_x, -5, 6]) cube([7.5, 10, 15]); 
    }
}