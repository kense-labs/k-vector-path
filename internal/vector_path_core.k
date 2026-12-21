namespace vector_path_core;

import std;

inline fn update_bounds(min_x: i64&, min_y: i64&, max_x: i64&, max_y: i64&, has_pt: bool&, x: i64, y: i64) {
    if !has_pt {
        min_x = x;
        max_x = x;
        min_y = y;
        max_y = y;
        has_pt = true;
    } else {
        if x < min_x { min_x = x; }
        if x > max_x { max_x = x; }
        if y < min_y { min_y = y; }
        if y > max_y { max_y = y; }
    }
}
