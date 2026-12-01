use core::f64;
use std::{
    thread::spawn,
    time::{SystemTime, UNIX_EPOCH},
};

/// Threads will do the job in background.
/// Here they will print as soon as they can, which is why
/// they all print before the _"slow zero"_ is done.
pub fn simple() {
    println!("1st spawned.");
    let first = spawn(|| {
        println!(
            "First thread🧐. Btw: sec since unix_time = {}",
            SystemTime::now()
                .duration_since(UNIX_EPOCH)
                .unwrap()
                .as_secs()
        );
    });

    // This is slow, but _3rd_ do not have to wait.
    println!("2nd spawned.");
    let middle = spawn(|| {
        let mut f: f64 = 54321.09876;
        for i in 1..123_789 {
            let j: f64 = i.into();
            f = f.sqrt() * j.sqrt();
        }

        println!(
            "middle thread spawned second🤪. weird nr f = {}",
            f.powf(f64::consts::PI.sqrt())
        );
    });

    println!("3rd spawned.");
    let last = spawn(|| {
        println!("Last thread spawned last (ie: 3rd)🤔");
    });

    // This is also slow but not a thread,
    // and therefor bellow have to wait until this is done.
    let mut f: f64 = 54321.09876;
    for i in 1..123_456_789 {
        let j: f64 = i.into();
        f = f.sqrt() * j.sqrt();
    }
    println!("slow zero = {}", f.powf(f64::consts::PI.sqrt()) * 0.0);

    println!("1st join()");
    first.join().unwrap();
    println!("2nd join()");
    middle.join().unwrap();
    println!("3rd join()");
    last.join().unwrap();
}
