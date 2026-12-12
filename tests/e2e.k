import std;
import http_negotiate from "..";
fn main() {
    let offers = ["application/json", "application/yaml", "application/gzip"]; var index = 99;
    assert(http_negotiate::select_variant("application/*;q=0.5, application/json;q=0, */*;q=1", offers, index) == 0 && index == 1);
    assert(http_negotiate::select_variant("APPLICATION/GZIP;Q=1.000", offers, index) == 0 && index == 2);
    assert(http_negotiate::select_variant("application/json;q=1.001", offers, index) == 1 && index == 2);
    assert(http_negotiate::select_variant("text/*", offers, index) == 406 && index == 2);
    assert(http_negotiate::select_variant("", offers, index) == 0 && index == 0);
    assert(http_negotiate::select_variant("application/json, */*;q=", offers, index) == 1 && index == 0);
    print("E2E OK");
}
