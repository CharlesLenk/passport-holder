include <openscad-utilities/common.scad>

passport_length = 127;
passport_depth = 5;
passport_width = 89;

wall_width = 0.9;

length = passport_length + 2 * wall_width;
depth = passport_depth + 2 * wall_width;
width = passport_width + wall_width;

edge_d = 1.2;
notch_edge_r = 4 + edge_d/2;
notch_width = 30 + edge_d;
notch_depth = 20 + edge_d/2;

passport_case();

module passport_case() {
    difference() {
        translate([edge_d/2, edge_d/2, edge_d/2]) {
            adjusted_len = length - edge_d;
            adjusted_height = width - edge_d;

            minkowski() {
                difference() {
                    cube([adjusted_len, depth - edge_d, adjusted_height]);
                    translate([adjusted_len/2, 0, adjusted_height]) {
                        rotate([-90, 0, 0])
                            notch_cut();
                    }
                }
                sphere(d = edge_d);
            }
        }
        translate([wall_width, wall_width, wall_width])
            cube([passport_length, passport_depth, passport_width]);
    }
}

module notch_cut() {
    linear_extrude(depth)
        rotate(90)
            union() {
                translate([0, -notch_width/2])
                    rounded_square_2([notch_depth, notch_width], c2 = notch_edge_r, c3 = notch_edge_r);
                reflect([0, 1])
                    translate([0, notch_width/2])
                        difference() {
                            square([notch_edge_r, notch_edge_r]);
                            translate([notch_edge_r, notch_edge_r])
                                circle(notch_edge_r);
                        }
            }
}
