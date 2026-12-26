// `w.xs` is a `[u8; 3]`, so it can't be bound to a `[u8; 4]`.
struct W::[N: u32] {
    xs: [u8; N],
}

program test.aleo {
    fn main(w: W::[3]) -> u8 {
        let v: [u8; 4] = w.xs;
        return v[0u32];
    }

    @noupgrade
    constructor() {}
}
