import std;
import visual_geo from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for mw_i in 0..2 {
        for lon_i in 0..4 {
            for lat_i in 0..4 {
                let mw = mw_i * 360;
                let lon = if lon_i == 0 { -200 } else if lon_i == 1 { -180 } else if lon_i == 2 { 0 } else { 180 };
                let lat = if lat_i == 0 { -100 } else if lat_i == 1 { -90 } else if lat_i == 2 { 45 } else { 90 };
                let exp = mw > 0 && lon >= -180 && lon <= 180 && lat >= -90 && lat <= 90;
                let r = visual_geo::project_points(lon, lat, mw, 180);
                let post = if exp {
                    r.rc == 0 && r.px == lon + 180 && r.py == 90 - lat
                } else {
                    r.rc > 0 && r.px == 0 && r.py == 0
                };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
