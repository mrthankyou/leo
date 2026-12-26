// The limit of 255 branch positions applies to a constructor too. This used to panic.
program test.aleo {
    mapping m: u8 => u8;

    fn noop() {}

    @custom
    constructor() {
        for i in 0u8..130u8 {
            if m.contains(i) {
                assert(i != 200u8);
            }
        }
    }
}
