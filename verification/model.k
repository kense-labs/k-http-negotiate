import std;
import http_negotiate from "..";
fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    let q = ["0", "0.001", "0.2", "0.50", "1.0", "1.1", "-1"]; let offers = ["application/json", "application/yaml", "text/plain"];
    var n = 0; for a in 7 { for b in 7 { for c in 5 {
        let h = str("*/*;q=", q[c], ",application/*;q=", q[b], ",application/json;q=", q[a]);
        var selected = 88; let rc = http_negotiate::select_variant(h, offers, selected);
        let ok = a < 5 && b < 5 && a + b + c != 0;
        let expected = if a >= b && a >= c { 0 } else { if b >= c { 1 } else { 2 } };
        law(n, ok, rc == 0, selected == (if ok { expected } else { 88 })); n += 1;
    } } }
}
