namespace business_phone;

import std;
import .internal.business_phone_core;

struct E164Number {
    ok:          bool     = false,
    rc:          i64      = 0,
    digit_count: i64      = 0,
    formatted:   u8[..20] = "",
}

inline fn phone_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "missing_e164_plus_prefix"; }
    if rc == 2 { return "illegal_phone_character"; }
    if rc == 3 { return "leading_zero_country_code"; }
    return "e164_digit_length_out_of_range";
}

inline fn format_number(raw: const u8[:]) -> E164Number {
    if raw.len < 2 || raw[0] != 43 {
        return E164Number { ok: false, rc: 1, .. };
    }
    var out:    u8[..20] = "+";
    var digits: i64      = 0;
    for i in 1..raw.len {
        let c = raw[i];
        if business_phone_core::is_sep(c) { continue; }
        if !business_phone_core::is_digit(c) {
            return E164Number { ok: false, rc: 2, .. };
        }
        if digits == 0 && c == 48 {
            return E164Number { ok: false, rc: 3, .. };
        }
        if digits < 16 { out.push(c); }
        digits += 1;
    }
    if digits < 7 || digits > 15 {
        return E164Number { ok: false, rc: 4, .. };
    }
    return E164Number { ok: true, rc: 0, digit_count: digits, formatted: out };
}
