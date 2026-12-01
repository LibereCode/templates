//! Simple "Hello, World!" module

const PLANET: &str = "World";

pub fn hello_print(greeting: &str) {
    println!("{greeting}, {PLANET}!");
}
