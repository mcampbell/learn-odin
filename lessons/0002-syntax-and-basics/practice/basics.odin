package main

import "core:fmt"

GREETING :: "Hellope!"

add :: proc(a: int, b: int) -> int {
    return a + b
}

divide :: proc(a: int, b: int) -> (q: int, r: int) {
    q = a / b
    r = a % b
    return
}

main :: proc() {
    total: int
    total = add(3, 4)
    fmt.println(GREETING, total)

    q, r := divide(17, 5)
    fmt.println("17 / 5 =", q, "remainder", r)
}
