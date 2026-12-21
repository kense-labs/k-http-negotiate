namespace http_negotiate;
import std;
struct Preference { main: u8[..127], sub: u8[..127], weight: i64 }
inline fn negotiate_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; } if rc == 1 { return "invalid Accept header"; } if rc == 2 { return "invalid representation"; } return "not acceptable";
}
inline fn qvalue(s: const u8[:]) -> i64 {
    if s.len == 0 || s.len > 5 || (s[0] != 48 && s[0] != 49) { return -1; }
    let base = if s[0] == 49 { 1000 } else { 0 }; if s.len == 1 { return base; }
    if s[1] != 46 { return -1; } var q = base; var place = 100;
    for c in s[2..] { if c < 48 || c > 57 { return -1; } q += place * (c - 48); place /= 10; }
    return if q > 1000 { -1 } else { q };
}
inline fn media(s: const u8[:], wild: bool, out: Preference&) -> bool {
    let raw, params, has = split_once(s, 59); let major, minor, ok = split_once(trim(raw), 47);
    if !ok || major.len == 0 || major.len > 127 || minor.len == 0 || minor.len > 127 { return false; }
    if major == "*" && minor != "*" { return false; }
    var parts = str("");
    for i in 2 {
        let token = if i == 0 { major } else { minor };
        for c in token {
            if !ascii::is_alnum(c) && !contains("!#$&^_.+-", c) && !(wild && token == "*") { return false; }
            parts.push(if c >= 65 && c <= 90 { c + 32 } else { c });
        }
    }
    var q = 1000;
    if has {
        let param = trim(params);
        if !wild || param.len < 3 || (param[0] != 81 && param[0] != 113) || param[1] != 61 { return false; }
        q = qvalue(param[2..]); if q < 0 { return false; }
    }
    out = Preference { parts[0..major.len], parts[major.len..], q }; return true;
}
fn select_variant(accept: const u8[:], offers: const (const u8[:])[:], selected: i64&) -> i64 {
    if accept.len > 8192 || offers.len > 64 { return 1; }
    for c in accept { if (c < 32 && c != 9) || c == 127 { return 1; } }
    let header = if accept.len == 0 { "*/*" } else { accept }; if ends_with(header, ",") { return 1; }
    var rules: Preference[>..] = [];
    for entry in split(header, 44) {
        var p = Preference { "", "", 0 }; if rules.len >= 64 || !media(entry, true, p) { return 1; }
        rules.push(p);
    }
    var best = 0; var index: i64 = -1;
    for i in offers.len {
        var item = Preference { "", "", 0 }; if !media(offers[i], false, item) { return 2; }
        var specificity: i64 = -1; var q = 0;
        for r in rules {
            var rank: i64 = -1;
            if r.main[..] == "*" { rank = 0; }
            else if r.main[..] == item.main[..] { if r.sub[..] == "*" { rank = 1; } else if r.sub[..] == item.sub[..] { rank = 2; } }
            if rank > specificity { specificity = rank; q = r.weight; }
        }
        if q > best { best = q; index = i; }
    }
    if index < 0 { return 406; } selected = index; return 0;
}
