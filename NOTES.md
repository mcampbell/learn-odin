# Teaching Notes

## Learner Profile
- Experienced developer (35+ years)
- C/C++ background — C++ knowledge is **1995-era**: pre-C++98. C is ANSI C (C89) of the same vintage
- Pre-dates: `auto` type deduction, `constexpr`, smart pointers, move semantics, `nullptr`, `enum class`, RAII as a named concept
- Understands lambdas as a concept (from other languages, not from C++) — safe to use the term
- Familiar with most functional programming patterns (map/filter/reduce, higher-order functions, closures conceptually)
- NOT familiar with complicated type hierarchies or type-level programming — avoid advanced generics, typeclasses, CRTP, template metaprogramming, variance/subtyping as analogies
- Familiar with STL containers and algorithms — but rusty on specifics, will need to look things up. Safe to reference as a touchpoint, not as a load-bearing analogy
- Familiar with: C89 `for`/`while` loops, raw pointers, manual `new`/`delete`, `#define` macros, header files, `printf`/`iostream`, basic templates, `malloc`/`free`
- No Rust/Go/Zig experience — focus on Odin's uniqueness, not comparisons
- Looking to expand toolkit, not for a specific project (yet)

## Teaching Approach
- Assume solid understanding of systems concepts (memory, pointers, compilation)
- AVOID analogies to: `auto`, `constexpr`, smart pointers, RAII (as a term), move semantics, `nullptr`, `enum class`, template metaprogramming, advanced type hierarchies
- Heavy emphasis on memory allocation paradigms and design patterns
- Practical focus on dependency management and project structure
- Build toward confidence reading/writing real Odin code

## Preferences
- Ubuntu Linux only (simplify all examples)
- Uses `mise` for environment management
- Zone of proximal development: intermediate-to-advanced
- Can handle complexity if it's grounded in their C/C++ knowledge
- Benefits from direct comparison/contrast with C/C++
- Do NOT auto-open lesson files with `xdg-open` or similar. Write to disk; user opens them.
