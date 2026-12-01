mod async_tokio;
mod multi_threaded;

const COOL_STRING: &str = "Foobar123 (idk)";
fn main() {
    println!("Hello, PREFERRED_SETUP_RUST !");
    println!("Here is a COOL_STRING: {}", { COOL_STRING });

    println!("---");
    println!("Multi-thread example (order is not guaranteed):");
    multi_threaded::simple();
}
