import std;
import business_phone from "..";

fn main() {
    let p = business_phone::format_number("+86 138-0013-8000");
    assert(p.ok && p.digit_count == 13 && p.formatted[..] == "+8613800138000");

    let bad = business_phone::format_number("+1234567890123456");
    assert(!bad.ok && bad.rc == 4);
    assert(business_phone::phone_diagnostic(bad.rc) == "e164_digit_length_out_of_range");
    print("E2E OK");
}
