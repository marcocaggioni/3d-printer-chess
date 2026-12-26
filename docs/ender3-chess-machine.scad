// Concept rendering: Ender-3 Pro chess machine with electromagnet gripper.
// Not to manufacturing accuracy -- a README illustration of the idea.
// Board: 8x8 squares of 27 mm on the 235x235 bed, pieces with same-height
// tops and steel discs, gantry carrying the electromagnet gripper.

use <../3d-models/electromagnet_gripper.scad>;

$fn = 48;
sq = 27; board = 8*sq; bx = -board/2; by = -board/2;
piece_h = 45;

module extrusion(len) cube([20,20,len], center=true);

module frame() {
    color([0.16,0.16,0.18]) {
        // base rails
        translate([-110,0,10]) rotate([90,0,0]) extrusion(340);
        translate([ 110,0,10]) rotate([90,0,0]) extrusion(340);
        translate([0,-160,10]) rotate([0,90,0]) extrusion(240);
        // uprights + top bar
        translate([-110,60,190]) extrusion(380);
        translate([ 110,60,190]) extrusion(380);
        translate([0,60,390]) rotate([0,90,0]) extrusion(240);
        // bed
        translate([0,0,42]) cube([235,235,6], center=true);
    }
    color([0.25,0.25,0.28]) translate([0,0,47]) cube([220,220,4], center=true);
}

module chessboard() {
    for (i=[0:7], j=[0:7])
        color((i+j)%2==0 ? [0.92,0.88,0.78] : [0.18,0.20,0.24])
            translate([bx+i*sq, by+j*sq, 49]) cube([sq-0.6, sq-0.6, 3]);
}

module piece(kind, col) {
    color(col) {
        translate([0,0,52]) cylinder(h=6, d=22);
        translate([0,0,58]) cylinder(h=piece_h-16, d1=18, d2=13);
        // same-height top cap for every piece
        translate([-8,-8,52+piece_h-10]) cube([16,16,10]);
        if (kind=="king")  translate([0,0,52+piece_h]) cube([4,4,8], center=true);
        if (kind=="queen") translate([0,0,52+piece_h+3]) sphere(d=9);
        if (kind=="rook")  for(a=[0:90:270]) rotate([0,0,a])
                               translate([6,0,52+piece_h+2]) cube([5,5,6],center=true);
    }
    // steel disc in the top
    color([0.65,0.65,0.70]) translate([0,0,52+piece_h-1.6]) cylinder(h=1.6,d=12);
}

module army() {
    back = ["rook","knight","bishop","queen","king","bishop","knight","rook"];
    for (i=[0:7]) {
        translate([bx+i*sq+sq/2, by+0.5*sq, 0]) piece(back[i],[0.95,0.80,0.35]);
        translate([bx+i*sq+sq/2, by+1.5*sq, 0]) piece("pawn",[0.95,0.80,0.35]);
        translate([bx+i*sq+sq/2, by+6.5*sq, 0]) piece("pawn",[0.85,0.30,0.22]);
        translate([bx+i*sq+sq/2, by+7.5*sq, 0]) piece(back[i],[0.85,0.30,0.22]);
    }
    // a couple of pieces already advanced
    translate([bx+4.5*sq, by+3.5*sq, 0]) piece("pawn",[0.95,0.80,0.35]);
}

module gantry() {
    gz = 52 + piece_h + 55;             // gantry height, mid-move
    hx = bx + 3.5*sq; hy = by + 4.5*sq; // head over e5-ish
    color([0.16,0.16,0.18]) {
        translate([0,60,gz+28]) rotate([0,90,0]) extrusion(240);   // X rail
        translate([hx,60,gz+28]) cube([46,26,52], center=true);    // carriage
        translate([hx,32,gz+28]) cube([34,34,40], center=true);    // hotend shroud
    }
    // electromagnet gripper under the shroud, holding a red pawn
    translate([hx,32,gz-30]) {
        color([0.20,0.45,0.75]) gripper();
        color([0.85,0.25,0.20]) cylinder(h=14.8,d=19.6);           // magnet
    }
    translate([hx,32,gz-30-6-piece_h]) piece("pawn",[0.85,0.30,0.22]);
}

frame();
chessboard();
army();
gantry();
