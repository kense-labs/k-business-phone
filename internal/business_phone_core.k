namespace business_phone_core;

import std;

fn is_sep(c: u8) -> bool {
    return c == 32 || c == 45 || c == 40 || c == 41;
}

fn is_digit(c: u8) -> bool {
    return c >= 48 && c <= 57;
}
