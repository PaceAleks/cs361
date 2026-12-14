# CS 361 · Standard ML and Prolog

Aleks Museridze · Programming Languages · Fall 2026

Both assignments include runnable source, tests and recorded interpreter output. The page numbers below refer to the course PDFs.

| Assignment | Source and tests | Recorded results |
| --- | --- | --- |
| Standard ML | [Functions](SML/functions.sml) · [Examples](SML/examples.sml) · [Tests](SML/tests.sml) · [Type errors](SML/type-errors.txt) | [162 assertions and 6 expected type errors](SML/results.txt) |
| Prolog | [Programs](Prolog/) · [Tests](Prolog/tests.pl) | [177 checks and two execution traces](Prolog/results.txt) |

## Running the tests

From this folder, use Node.js and npm. The recorded run used Node.js 24, SOSML 1.6.11 and SWI-Prolog 10.1.21 through swipl-wasm 8.3.1.

```sh
npm ci --ignore-scripts
npm test
```

The [runner](run-tests.cjs) sends each program to its language interpreter. A failed assertion, unexpected type check result or incorrect Prolog answer stops the run. Use `npm run record` to refresh both result files after the tests pass. The timestamps are in UTC. Trace timings and variable numbers may vary.

## Standard ML

| Slides | Examples |
| --- | --- |
| Programming Languages 29–30 and SML 7, 13–20 | Integer and real functions, arithmetic, Boolean expressions, type inference, bindings, maximum, factorial and greatest common divisor |
| SML 22–36 | Tuples and selectors, lists, head and tail, constructors, concatenation, length, doubling, reversing and equality |
| SML 38–44 | Pattern matching, higher-order functions, mapping, powers, currying and partial application |
| SML 46–47 | Natural numbers with `Zero` and `Suc`, addition, multiplication and conversion |
| SML 48–55 | All sample trees, lookup, three traversal orders, subtree selection and the empty-tree exception |
| SMLExercises | Typed tuples and lists, an inferred function type, Fibonacci and two ways to add five |

The output shows 98 expressions with their values and types before the assertions. The interpreter warns about free type variables for `concat([],[])` and `reverse nil`. Neither call supplies an element that would tell it what type the empty result contains. The tests also check both with a concrete element type.

The six invalid expressions run separately. For example, `reverse` compares a list to `nil`, so it requires an equality type. Reals do not meet that constraint. The pattern-matching version `reverse1` can reverse a list of reals.

Two details matter when running the slides. On page 40, `reverse1` calls itself so it stays polymorphic. On page 43, the recursive power call uses `exp1 x (y-1)` so the exponent decreases. The numeric functions raise `Domain` for inputs outside their recursive definitions. The course recursion slide starts Fibonacci at 1, 1. The earlier 0, 1 version is available as `Previous.fib`.

For an interactive SML session, start in `SML` and load these files in order.

```sml
use "functions.sml";
use "examples.sml";
use "tests.sml";
```

## Prolog

| Slides | Programs and queries |
| --- | --- |
| Programming Languages 32–33 and Prolog1 7, 10, 20–28 | [Logic and the royal family](Prolog/logic.pl), unification, resolution and grandparent queries |
| Prolog1 29–32 | [Likes](Prolog/likes.pl), variable bindings, arithmetic, comparisons and type checks |
| Prolog1 33–37 | [Number and language predicates](Prolog/examples.pl), factorial, Fibonacci and backtracking |
| Prolog1 38–42 | [List predicates and bubble sort](Prolog/lists.pl), built-in list operations and [cut](Prolog/cut.pl) |
| Prolog exercise sheet 10–19 | [Operators, geometry, family relations, sums and lists](Prolog/exercises.pl), with the operator queries in the tests |

Each check compares the complete ordered list of answers with the expected list. For example, `likes(mary,X)` gives `[sue,tom]`. The query `examples:talkswith(bob,allen)` has no solution, while `examples:talkswith(Who,allen)` gives `[mary]`. The family tests temporarily add two facts to check cousins and grandsons, then remove them.

Module names distinguish the two meanings of `g/2` and the different versions of `f/2`. The royal family facts make Victoria a grandparent of George V, so `logic:g(victoria,george5)` succeeds while `logic:p(victoria,george5)` fails. On page 40, the two names `append` and `append1` share a complete implementation.

The cut on page 41 commits only after the head matches. With a fresh output, `cut_example:f(0,Y)` gives only 1. With the output already bound, `cut_example:f(0,5)` skips that first clause and succeeds. The tests show how `f_checked/2` prevents that result.

The last three checks compare bubble sort, membership and every append split against SWI-Prolog on all 81 lists of length four over {-1, 0, 1}. The sorting reference is `msort/2` because it preserves duplicates. The result file ends with the factorial and bubble sort traces.

To use SWI-Prolog directly, start in `Prolog` and run the following command.

```sh
swipl -q -s tests.pl -g run_checks -g run_traces -t halt
```
