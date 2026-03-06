include <openscad-utilities/common.scad>

passport_length = 127.2;
passport_depth = 4.8;
passport_width = 89.2;

wall_width = 0.9;

length = passport_length + 2 * wall_width;
depth = passport_depth + 2 * wall_width;
width = passport_width + wall_width;

edge_d = 1.2;
notch_d = 30;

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
                            cylinder(d = notch_d, h = depth);
                    }
                }
                sphere(d = edge_d);
            }
        }
        translate([wall_width, wall_width, wall_width])
            cube([passport_length, passport_depth, passport_width]);
    }
}
