namespace visual_geo;

import std;
import .internal.visual_geo_core;

struct GeoPixel {
    ok: bool = false,
    rc: i64  = 0,
    px: i64  = 0,
    py: i64  = 0,
}

inline fn geo_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_map_dimensions"; }
    if rc == 2 { return "coordinates_out_of_wgs84_range"; }
    return "unknown_error";
}

inline fn project_points(lon_deg: i64, lat_deg: i64, map_w: i64, map_h: i64) -> GeoPixel {
    if map_w <= 0 || map_h <= 0 {
        return GeoPixel { ok: false, rc: 1, .. };
    }
    if !visual_geo_core::valid_lon_lat(lon_deg, lat_deg) {
        return GeoPixel { ok: false, rc: 2, .. };
    }
    let px = ((lon_deg + 180) * map_w) / 360;
    let py = ((90 - lat_deg) * map_h) / 180;
    return GeoPixel { ok: true, rc: 0, px: px, py: py };
}
