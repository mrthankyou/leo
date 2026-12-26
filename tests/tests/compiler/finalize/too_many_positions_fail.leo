// Each `if` compiles to two branch positions, so 130 of them exceed snarkVM's limit of 255.
program test.aleo {
    mapping m: u8 => u8;

    fn main(k: u8) -> Final {
        return final {
            for i in 0u8..130u8 {
                if k > i {
                    assert(k != 0u8);
                }
            }
            m.set(k, k);
        };
    }

    @noupgrade
    constructor() {}
}
