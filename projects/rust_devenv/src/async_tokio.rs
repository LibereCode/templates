//! You need to add dependency `tokio` first:
//! ```sh
//! cargo add tokio
//!
//! # Optional (minimal server, feature-poor)
//! cargo add mini-redis
//! nix shell nixpkgs#mini-redis-cli && mini-redis-server
//! ```
//!
//! Examples are from [official beginners guide](https://tokio.rs/tokio/tutorial/hello-tokio)
//! They should be the `main()` function in _./main.rs_

// ---

// use mini_redis::{client, Result};
// #[tokio::main]
// /// version 1
// async fn main() -> Result<()> {
//     // Open a connection to the mini-redis address.
//     let mut client = client::connect("127.0.0.1:6379").await?;
//
//     // Set the key "hello" with value "world"
//     client.set("hello", "world".into()).await?;
//
//     // Get key "hello"
//     let result = client.get("hello").await?;
//
//     println!("got value from the server; result={:?}", result);
//
//     Ok(())
// }

// ---

// #[tokio::main]
// /// version 2
// async fn main() {
//     // Calling `say_world()` does not execute the body of `say_world()`.
//     let op = say_world();
//
//     // This println! comes first
//     println!("hello");
//
//     // Calling `.await` on `op` starts executing `say_world`.
//     op.await;
// }
// async fn say_world() {
//     println!("world");
// }

// ---
