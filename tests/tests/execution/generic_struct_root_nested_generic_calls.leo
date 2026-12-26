/*
[case]
program = "nested_root.aleo"
function = "main"
input = []
*/
// `outer::[M]` calls `inner::[M]`, which names generic structs declared at the program's root:
// in its body, as a parameter type, and through a member of another generic struct.
struct Pair::[N: u32] {
    x: u32,
}

struct Wrap::[N: u32] {
    pair: Pair::[N],
    xs: [u32; N],
}

fn outer::[M: u32]() -> u32 {
    return inner::[M]() + take::[M](Pair::[M] { x: M }) + wrap::[M]();
}

fn inner::[N: u32]() -> u32 {
    let p: Pair::[N] = Pair::[N] { x: N };
    return p.x;
}

fn take::[N: u32](p: Pair::[N]) -> u32 {
    return p.x * 10u32;
}

fn wrap::[N: u32]() -> u32 {
    let w: Wrap::[N] = Wrap::[N] { pair: Pair::[N] { x: N }, xs: [N; N] };
    return w.pair.x * 100u32 + w.xs[0u32] * 1000u32;
}

program nested_root.aleo {
    fn main() -> u32 {
        return outer::[2u32]();
    }

    @noupgrade
    constructor() {}
}
