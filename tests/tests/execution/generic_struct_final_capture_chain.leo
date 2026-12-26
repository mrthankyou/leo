/*
seed = 7

[case]
program = "capture_top.aleo"
function = "main"
input = ["3u8"]
*/
// A `final` block captures a generic struct. A program two imports away can't see that struct, but
// it does handle the `Final`, whose type lists the captured types.
struct W::[N: u32] {
    xs: [u8; N],
    a: u8,
}

program capture_base.aleo {
    mapping m: u8 => u8;

    fn store(x: u8) -> Final {
        let w: W::[1] = W::[1] { xs: [x], a: x };
        return final {
            m.set(0u8, w.a);
        };
    }

    @noupgrade
    constructor() {}
}

// --- Next Program --- //

import capture_base.aleo;

program capture_mid.aleo {
    fn relay(x: u8) -> Final {
        let f: Final = capture_base.aleo::store(x);
        return final {
            f.run();
        };
    }

    @noupgrade
    constructor() {}
}

// --- Next Program --- //

import capture_mid.aleo;

program capture_top.aleo {
    fn main(x: u8) -> Final {
        let f: Final = capture_mid.aleo::relay(x);
        return final {
            f.run();
        };
    }

    @noupgrade
    constructor() {}
}
