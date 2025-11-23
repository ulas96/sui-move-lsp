/// Example Sui Move module to test LSP configuration and syntax highlighting
/// This demonstrates various Move syntax features for text coloring

// Single-line comment
/* Multi-line comment
   spanning multiple lines */

module example::hello_world {
    use sui::object::{Self, UID};
    use sui::transfer;
    use sui::tx_context::{Self, TxContext};
    use sui::event;
    use std::string::{Self, String};
    use std::vector;
    use std::option::{Self, Option};

    // ===== Constants =====

    /// Constant with integer value
    const MAX_TEXT_LENGTH: u64 = 1000;

    /// Hex constant
    const HEX_VALUE: u64 = 0xFF;

    /// Boolean constant
    const DEBUG_MODE: bool = true;

    // ===== Error Constants =====

    const E_TEXT_TOO_LONG: u64 = 0;
    const E_INVALID_INPUT: u64 = 1;
    const E_NOT_AUTHORIZED: u64 = 2;

    // ===== Structs =====

    /// A simple object that can be created and transferred
    public struct HelloWorld has key, store {
        id: UID,
        text: String,
        count: u64,
        active: bool,
        tags: vector<String>,
    }

    /// Struct with different abilities
    public struct Config has key {
        id: UID,
        admin: address,
        max_count: u64,
    }

    /// Struct for events
    public struct MessageEvent has copy, drop {
        sender: address,
        text: String,
        timestamp: u64,
    }

    /// Generic struct
    public struct Container<T: store> has key, store {
        id: UID,
        value: T,
        metadata: vector<u8>,
    }

    /// Struct with phantom type parameter
    public struct Coin<phantom T> has key, store {
        id: UID,
        balance: u64,
    }

    // ===== Public Entry Functions =====

    /// Create a new HelloWorld object with default values
    public entry fun create(ctx: &mut TxContext) {
        let hello = HelloWorld {
            id: object::new(ctx),
            text: string::utf8(b"Hello, Sui Move!"),
            count: 0,
            active: true,
            tags: vector::empty(),
        };
        transfer::transfer(hello, tx_context::sender(ctx));
    }

    /// Create with custom text
    public entry fun create_with_text(text: vector<u8>, ctx: &mut TxContext) {
        // Assert length is valid
        assert!(vector::length(&text) <= MAX_TEXT_LENGTH, E_TEXT_TOO_LONG);

        let hello = HelloWorld {
            id: object::new(ctx),
            text: string::utf8(text),
            count: 0,
            active: true,
            tags: vector::empty(),
        };

        // Emit event
        event::emit(MessageEvent {
            sender: tx_context::sender(ctx),
            text: hello.text,
            timestamp: 0, // Would be from clock in real scenario
        });

        transfer::transfer(hello, tx_context::sender(ctx));
    }

    /// Update the text field
    public entry fun update_text(hello: &mut HelloWorld, new_text: vector<u8>) {
        assert!(vector::length(&new_text) <= MAX_TEXT_LENGTH, E_TEXT_TOO_LONG);
        hello.text = string::utf8(new_text);
        hello.count = hello.count + 1;
    }

    /// Add a tag to the tags vector
    public entry fun add_tag(hello: &mut HelloWorld, tag: vector<u8>) {
        vector::push_back(&mut hello.tags, string::utf8(tag));
    }

    // ===== Public Functions =====

    /// Get the text from a HelloWorld object
    public fun get_text(hello: &HelloWorld): String {
        hello.text
    }

    /// Get count value
    public fun get_count(hello: &HelloWorld): u64 {
        hello.count
    }

    /// Check if active with boolean operators
    public fun is_active(hello: &HelloWorld): bool {
        hello.active && hello.count > 0
    }

    /// Demonstrating control flow with if-else
    public fun check_status(hello: &HelloWorld): u8 {
        if (hello.active && hello.count > 10) {
            2 // Active
        } else if (!hello.active) {
            0 // Inactive
        } else {
            1 // Pending
        }
    }

    /// Function with while loop
    public fun calculate_sum(n: u64): u64 {
        let sum = 0;
        let i = 0;
        while (i <= n) {
            sum = sum + i;
            i = i + 1;
        };
        sum
    }

    /// Function demonstrating loop and break
    public fun find_first_match(items: &vector<u64>, target: u64): Option<u64> {
        let len = vector::length(items);
        let i = 0;
        loop {
            if (i >= len) {
                break
            };
            let item = *vector::borrow(items, i);
            if (item == target) {
                return option::some(i)
            };
            i = i + 1;
        };
        option::none()
    }

    /// Generic function
    public fun create_container<T: store>(value: T, ctx: &mut TxContext): Container<T> {
        Container {
            id: object::new(ctx),
            value,
            metadata: vector::empty(),
        }
    }

    /// Function with multiple return values
    public fun get_stats(hello: &HelloWorld): (String, u64, bool) {
        (hello.text, hello.count, hello.active)
    }

    // ===== Math and Operators =====

    /// Demonstrating arithmetic operators
    public fun arithmetic_demo(a: u64, b: u64): u64 {
        let sum = a + b;
        let diff = a - b;
        let product = a * b;
        let quotient = a / b;
        let remainder = a % b;

        sum + diff + product + quotient + remainder
    }

    /// Demonstrating comparison operators
    public fun comparison_demo(a: u64, b: u64): bool {
        let eq = (a == b);
        let ne = (a != b);
        let lt = (a < b);
        let le = (a <= b);
        let gt = (a > b);
        let ge = (a >= b);

        eq || ne || lt || le || gt || ge
    }

    /// Demonstrating logical operators
    public fun logical_demo(a: bool, b: bool): bool {
        let and_result = a && b;
        let or_result = a || b;
        let not_result = !a;

        and_result || or_result || not_result
    }

    // ===== Destructuring and Pattern Matching =====

    /// Destructure struct
    public fun destructure_hello(hello: HelloWorld): (UID, String, u64) {
        let HelloWorld { id, text, count, active: _, tags: _ } = hello;
        (id, text, count)
    }

    // ===== Testing Functions =====

    #[test]
    fun test_calculate_sum() {
        assert!(calculate_sum(10) == 55, 0);
    }

    #[test]
    fun test_arithmetic() {
        let result = arithmetic_demo(10, 5);
        assert!(result > 0, 0);
    }

    #[test_only]
    public fun create_for_testing(ctx: &mut TxContext): HelloWorld {
        HelloWorld {
            id: object::new(ctx),
            text: string::utf8(b"Test"),
            count: 0,
            active: true,
            tags: vector::empty(),
        }
    }
}
