import std;
import visual_geo from "..";

fn main() {
    let np = visual_geo::project_points(0, 90, 360, 180);
    assert(np.ok && np.px == 180 && np.py == 0);

    let bad = visual_geo::project_points(200, 0, 360, 180);
    assert(!bad.ok && bad.rc == 2);
    assert(visual_geo::geo_diagnostic(bad.rc) == "coordinates_out_of_wgs84_range");

    let eq = visual_geo::project_points(-180, -90, 360, 180);
    assert(eq.ok && eq.px == 0 && eq.py == 180);
    assert(visual_geo::geo_diagnostic(0) == "ok");
    assert(visual_geo::geo_diagnostic(1) == "invalid_map_dimensions");
    assert(visual_geo::geo_diagnostic(2) == "coordinates_out_of_wgs84_range");
    assert(visual_geo::geo_diagnostic(99) == "unknown_error");
    let cov_r_1 = visual_geo::project_points(0, 90, 0, 180);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
