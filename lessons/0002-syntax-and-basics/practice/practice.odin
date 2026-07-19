package main

import "core:fmt"

main :: proc() {
     fmt.println("test: ", things( a=2))
}

things :: proc(a: int, b: int = 10) -> (int, int) {
  return a, b
}
