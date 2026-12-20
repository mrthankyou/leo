// A constant cast that does not fit its target type is still rejected.
program test.aleo {
    fn main(b: u8) -> u8 {
        const A: u16 = 300u16;
        return b + A as u8;
    }

    @noupgrade
    constructor() {}
}
