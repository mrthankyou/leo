// A constant zero divisor in `div_wrapped` or `rem_wrapped` is reported as a division by zero.
program test.aleo {
    fn main(b: u8) -> u8 {
        let a: u8 = 0u8;
        let c: i32 = 0i32;
        let x: u8 = a.div_wrapped(a);
        let y: u8 = 5u8.rem_wrapped(a);
        let z: i32 = 7i32.div_wrapped(c);
        let w: i32 = (-7i32).rem_wrapped(c);
        return b + x + y + (z + w) as u8;
    }

    @noupgrade
    constructor() {}
}
