/*
seed = 123456789

[case]
program = "test.aleo"
function = "main"
input = ["3u8", "true"]

[case]
program = "test.aleo"
function = "main"
input = ["0u8", "false"]
*/

// A call returning `T` can be used where `T?` is expected, like any other `T` expression.
fn h(x: u8) -> u8 {
    return x;
}

fn g(x: u8?) -> u8 {
    return x.unwrap_or(100u8);
}

// Returns `none` for 0.
fn o(x: u8) -> u8? {
    if x == 0u8 {
        return none;
    }
    return x;
}

program test.aleo {
    fn main(k: u8, cond: bool) -> u8 {
        let a: u8? = o(k);

        let b: u8? = h(k);
        assert_eq(b.unwrap(), k);

        let c: u8? = cond ? k : h(k + 1u8);
        assert_eq(c.unwrap(), cond ? k : k + 1u8);

        let d: [u8?; 2] = [k, h(k)];
        assert_eq(d[1u32].unwrap(), k);

        let e: u8 = g(h(k));
        assert_eq(e, k);

        let f: address? = std::ctx::caller();
        assert_eq(f.unwrap(), std::ctx::caller());

        let p: u8? = o(k).unwrap_or(9u8);
        assert_eq(p.unwrap(), k == 0u8 ? 9u8 : k);

        let q: u8? = a.unwrap_or(cond ? 1u8 : 2u8);
        assert_eq(q.unwrap(), k == 0u8 ? (cond ? 1u8 : 2u8) : k);

        return b.unwrap() + e + p.unwrap() + q.unwrap();
    }

    @noupgrade
    constructor() {}
}
