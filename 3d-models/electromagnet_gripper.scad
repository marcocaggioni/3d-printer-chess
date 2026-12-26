// Electromagnet gripper for a stock Bowden Ender-3 Pro chess robot.
// Fork of matou/3d-printer-chess, electromagnet variant.
// See docs/electromagnet-design.md.
//
// One printed part, no moving parts:
//   - socket that holds a 20 mm class 5 V electromagnet (P20/15 style),
//     magnet face flush with the bottom of the holder;
//   - centering cone below the magnet that registers into the recess
//     in each piece top and centres the steel disc under the magnet;
//   - a flat mounting plate with two M3 slots to bolt/clip to the
//     hotend shroud (slot positions are parameters: measure your shroud).
//
// Print orientation: as modelled, cone down. No supports needed if the
// cone angle stays >= 45 deg. PETG preferred (near hotend, coil warmth).
//
// Coordinate convention: origin at magnet face centre, +Z up.
// In the controller, magnet_z_offset = (magnet face) - (nozzle tip).

/* [Magnet] */
magnet_d       = 20.0;  // electromagnet body diameter
magnet_h       = 15.0;  // electromagnet body height
magnet_clear   = 0.4;   // diametral clearance in the socket
wire_notch_w   = 6.0;   // slot for the coil wires

/* [Holder] */
wall           = 2.4;   // socket wall thickness
roof           = 3.0;   // material above the magnet
cone_h         = 6.0;   // centering cone height below the magnet face
cone_mouth_d   = 24.0;  // cone mouth diameter (piece top cap is 16 mm sq)
cone_throat_d  = 17.0;  // cone throat, clears the 16 mm piece cap

/* [Mount plate] */
plate_w        = 44.0;  // X size
plate_d        = 30.0;  // Y size
plate_t        = 3.0;   // thickness
slot_spacing   = 32.0;  // M3 slot centres, X -- MEASURE YOUR SHROUD
slot_len       = 8.0;   // slot length, Y (adjustment range)
m3_clear       = 3.4;

$fn = 96;

socket_od = magnet_d + magnet_clear + 2*wall;
body_h    = magnet_h + roof;

module cone() {
    // Hollow frustum: outer cone minus inner cone, open at the bottom.
    difference() {
        cylinder(h = cone_h + 2, d1 = cone_mouth_d, d2 = socket_od);
        translate([0, 0, -0.01])
            cylinder(h = cone_h + 2.02, d1 = cone_mouth_d - 2*wall,
                     d2 = cone_throat_d);
    }
}

module socket() {
    difference() {
        cylinder(h = body_h, d = socket_od);
        // magnet cavity, open at the bottom so the face sits flush at z=0
        translate([0, 0, -0.01])
            cylinder(h = magnet_h + 0.01, d = magnet_d + magnet_clear);
        // wire notch through the wall, upper part
        translate([-wire_notch_w/2, 0, magnet_h - 5])
            cube([wire_notch_w, socket_od/2 + 1, roof + 5.01]);
        // centre screw hole (many P20 magnets have an M3/M4 tapped hole)
        translate([0, 0, magnet_h - 0.01])
            cylinder(h = roof + 0.02, d = m3_clear);
    }
}

module plate() {
    difference() {
        translate([-plate_w/2, -plate_d/2, body_h-1])
            cube([plate_w, plate_d, plate_t]);
        for (sx = [-slot_spacing/2, slot_spacing/2])
            hull() for (sy = [-slot_len/2, slot_len/2])
                translate([sx, sy, body_h - 0.01])
                    cylinder(h = plate_t + 0.02, d = m3_clear);
    }
}

module gripper() {
    translate([0, 0, -cone_h]) cone();
    socket();
    plate();
}

gripper();

// Reference only (not printed): the magnet and a piece top.
// %translate([0,0,0]) cylinder(h = magnet_h, d = magnet_d);
// %translate([-8,-8,-cone_h-4]) cube([16,16,4]);
