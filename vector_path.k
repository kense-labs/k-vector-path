namespace vector_path;

import std;
import .internal.vector_path_core;

struct PathBuilder {
    count:     i64  = 0,
    capacity:  i64  = 16,
    has_point: bool = false,
    closed:    bool = false,
    cur_x:     i64  = 0,
    cur_y:     i64  = 0,
    min_x:     i64  = 0,
    min_y:     i64  = 0,
    max_x:     i64  = 0,
    max_y:     i64  = 0,
}

struct PathOpResult {
    ok:     bool = false,
    rc:     i64  = 0,
    bbox_w: i64  = 0,
    bbox_h: i64  = 0,
    count:  i64  = 0,
}

inline fn path_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "coordinate_out_of_bounds"; }
    if rc == 2 { return "path_capacity_exceeded"; }
    return "unknown_error";
}

inline fn move_to(p: PathBuilder&, x: i64, y: i64) -> PathOpResult {
    if abs(x) > 100000 || abs(y) > 100000 {
        return PathOpResult { ok: false, rc: 1, .. };
    }
    if p.count >= p.capacity {
        return PathOpResult { ok: false, rc: 2, .. };
    }
    p.cur_x = x;
    p.cur_y = y;
    p.closed = false;
    p.count += 1;
    vector_path_core::update_bounds(p.min_x, p.min_y, p.max_x, p.max_y, p.has_point, x, y);
    return PathOpResult { ok: true, rc: 0, bbox_w: p.max_x - p.min_x, bbox_h: p.max_y - p.min_y, count: p.count };
}

inline fn line_to(p: PathBuilder&, x: i64, y: i64) -> PathOpResult {
    return move_to(p, x, y);
}
