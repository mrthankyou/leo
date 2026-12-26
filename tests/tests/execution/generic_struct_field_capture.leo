/*
[case]
program = "field_capture.aleo"
function = "main"
input = ["{ xs: [3u8, 4u8, 5u8] }", "{ inner: { xs: [6u8, 7u8] } }"]
*/
// A field of a generic struct is bound without a type and captured by a `final` block.
// Its type must be `[u8; 3]`, not `[u8; N]`.
struct W::[N: u32] {
    xs: [u8; N],
}

struct Outer::[M: u32] {
    inner: W::[M],
}

program field_capture.aleo {
    mapping m: u8 => u8;

    fn main(w: W::[3], o: Outer::[2]) -> Final {
        let v = w.xs;
        let i = o.inner;
        let u = o.inner.xs;
        return final {
            m.set(0u8, v[2u32]);
            m.set(1u8, i.xs[0u32]);
            m.set(2u8, u[1u32]);
            assert_eq(m.get(0u8), 5u8);
            assert_eq(m.get(1u8), 6u8);
            assert_eq(m.get(2u8), 7u8);
        };
    }

    @noupgrade
    constructor() {}
}
