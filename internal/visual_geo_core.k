namespace visual_geo_core;

inline fn valid_lon_lat(lon: i64, lat: i64) -> bool {
    return lon >= -180 && lon <= 180 && lat >= -90 && lat <= 90;
}
