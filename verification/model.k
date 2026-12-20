import std;
import business_phone from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let nums: const u8[:][16] = [
        "+1 (415) 555-2671",
        "+86-13800138000",
        "+44 20 7946 0958",
        "+81-3-1234-5678",
        "+1234567",
        "+123456789012345",
        "+1234567890123456",
        "+123456",
        "8613800138000",
        "+0123456789",
        "+1-415-ABC-2671",
        "+",
        "+33 1 42 68 53 00",
        "+65-6789-1234",
        "+49 (30) 123456",
        "+99999999999999999",
    ];
    let exps: const bool[16] = [
        true, true, true, true, true, true,
        false, false, false, false, false, false,
        true, true, true, false,
    ];
    for i in 0..16 {
        let r = business_phone::format_number(nums[i]);
        let post = if exps[i] { r.rc == 0 && r.digit_count >= 7 && r.digit_count <= 15 && r.formatted[..].len == r.digit_count + 1 } else { r.rc > 0 };
        law(i, exps[i], r.ok, post);
    }
}
