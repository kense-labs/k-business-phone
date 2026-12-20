import std;
import business_phone from "..";

fn main() {
    let p = business_phone::format_number("+86 138-0013-8000");
    assert(p.ok && p.digit_count == 13 && p.formatted[..] == "+8613800138000");

    let bad = business_phone::format_number("+1234567890123456");
    assert(!bad.ok && bad.rc == 4);
    assert(business_phone::phone_diagnostic(bad.rc) == "e164_digit_length_out_of_range");

    let b1 = business_phone::format_number("8613800138000");
    assert(!b1.ok && b1.rc == 1);
    let b2 = business_phone::format_number("+86abc");
    assert(!b2.ok && b2.rc == 2);
    let b3 = business_phone::format_number("+01234567");
    assert(!b3.ok && b3.rc == 3);
    assert(business_phone::phone_diagnostic(0) == "ok");
    assert(business_phone::phone_diagnostic(1) == "missing_e164_plus_prefix");
    assert(business_phone::phone_diagnostic(2) == "illegal_phone_character");
    assert(business_phone::phone_diagnostic(3) == "leading_zero_country_code");
    print("E2E OK");
}
