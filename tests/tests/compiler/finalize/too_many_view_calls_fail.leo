// A finalize can contain at most 32 `view fn` calls.
program test.aleo {
    mapping m: u32 => u32;

    fn main(k: u32) -> Final {
        return final {
            let s: u32 = 0u32;
            for i: u32 in 0u32..33u32 {
                s = s + count(i);
            }
            m.set(k, s);
        };
    }

    view fn count(k: u32) -> u32 {
        return m.get_or_use(k, 0u32);
    }

    @noupgrade
    constructor() {}
}
