# A5: Interpreter

**Deadline:** Thursday, 12/03/26, 11:59 pm

*This assignment is to be done as individuals, not with partners or teams.*

**Table of Contents**

- [A5: Interpreter](#a5-interpreter)
  - [Introduction](#introduction)
  - [Assignment Information](#assignment-information)
    - [Objectives](#objectives)
    - [What we provide](#what-we-provide)
    - [Grading issues](#grading-issues)
    - [Prohibited OCaml features](#prohibited-ocaml-features)
  - [Part 1: Read the Release Code and the Writeup](#part-1-read-the-release-code-and-the-writeup)
    - [Reading and writing Typst](#reading-and-writing-typst)
  - [Part 2: Type Checker and Interpreter](#part-2-type-checker-and-interpreter)
  - [Part 3: Test Harness](#part-3-test-harness)
  - [Part 4: Metatheory (CSE 505 students only)](#part-4-metatheory-cse-505-students-only)
  - [What to Turn In](#what-to-turn-in)
  - [Assessment](#assessment)

## Introduction

In this assignment you are a language designer and implementer for a small language called Ruse.
Ruse is based on [Scheme](https://en.wikipedia.org/wiki/Scheme_(programming_language)), but it is typed.
Its syntax, type system and three equivalent semantics are described in [`doc/A5.typ`](doc/A5.typ).

You will write the brains of the Ruse interpreter: a type checker and an evaluator.
The parser, the lexer and a REPL are provided.
You will also write a test harness that the course staff will run against several interpreters of our own, some correct and some faulty.

## Assignment Information

### Objectives

* Implement a type checker from typing rules.
* Implement an evaluator from an environment-based semantics, including closures.
* Write a test suite that detects faults in implementations other than your own.
* (CSE 505) Prove progress and preservation for a typed language.

### What we provide

The files you edit are marked.
Inside them, keep every block between `(* Do not edit: begin *)` and `(* Do not edit: end *)` as it is: the grader relies on those lines.

```
A5/
  Makefile                 build, test, and package your work
  dune-project
  bin/
    main.ml                the Ruse REPL
  lib/                     the library Ruse
    ast.ml                 the expr and typ datatypes, and printers
    lexer.mll, parser.mly  the lexer and parser
    parse.ml               functions that parse strings and files
    spec.ml                the interfaces and the specification
                           of your type checker and interpreter
    type_check.mli         says that Type_check meets Spec.TypeCheck
    type_check.ml          <-- EDIT: your type checker
    interp.mli             says that Interp meets Spec.Interp
    interp.ml              <-- EDIT: your interpreter
  test/
    test_student.ml        <-- EDIT: your test harness, the graded tests
    test_student.mli       says what your harness must export
    run_tests.ml           runs your harness on your own code.
  example/
    stdlib.ruse            a few definitions to :load in the REPL
  doc/
    A5.typ                 <-- EDIT (CSE 505 only): the writeup, where your proofs go
  README.md                this writeup
```

[`lib/type_check.ml`](lib/type_check.ml) and [`lib/interp.ml`](lib/interp.ml) are the only files in `lib/` that you submit: on Autolab every other file in `lib/` is ours, so do not change them.

The commands, run from the `A5` directory:

* `make build` compiles your code and your tests.
* `make test` runs your harness, [`test/test_student.ml`](test/test_student.ml), on your own type checker and interpreter.
* `make repl` starts the Ruse REPL on your type checker and interpreter. Type `:load "example/stdlib.ruse"` to load the example definitions.
* `make utop` opens a toplevel with your library loaded.
* `make fmt` formats your code.
* `make handin` produces `handin.tgz` for upload.

Two rules about [`test/test_student.ml`](test/test_student.ml) that the autograder depends on (Part 3 adds one more, about what your harness may use):

* it must define `TypeTester` and `InterpTester`, and those are the only things it exports; and
* it must not *run* the tests. [`test/run_tests.ml`](test/run_tests.ml) does that, and `make test` is how you invoke it. Our grader loads your file as a module, so a test runner at its top level would fire during grading.

### Grading issues

* **Late submissions:**
Carefully review the course policies on submission and late assignments.
Verify before the deadline on Piazza that you have submitted the correct version.
* **Environment, names, and types:** You are required to adhere to the names and types in [`lib/spec.ml`](lib/spec.ml).
Our test suites are compiled against your [`type_check.ml`](lib/type_check.ml) and [`interp.ml`](lib/interp.ml) with our `.mli` files, so a missing or retyped function in either of them is a compile error on Autolab and scores zero for Type Checker and Interpreter.
* **Code style:**
Refer to the CSE 3/505 style guide.
Ugly code that is functionally correct will nonetheless be penalized.

### Prohibited OCaml features

You may not use imperative data structures, including refs, arrays, mutable fields, and the Bytes, Hashtbl, Stack, Queue and Buffer modules.
Your solutions may not require linking any additional libraries/packages beyond those already listed in the release code's `dune` files.
To turn a formatter-based printer into a string, use `Format.asprintf "%a"` rather than a `Buffer`.

## Part 1: Read the Release Code and the Writeup

Start with [`lib/ast.ml`](lib/ast.ml).
It contains the `expr` datatype, representing expressions, and the `typ` datatype, representing types.
Your type checker and interpreter will use these types extensively.
Then read [`lib/spec.ml`](lib/spec.ml), which specifies each function you must write, and [`doc/A5.typ`](doc/A5.typ), which describes the Ruse language.

[`doc/A5.typ`](doc/A5.typ) gives the syntax of Ruse, its type system, and three semantics: small-step, big-step and environment-based.
The parser in [`lib/parser.mly`](lib/parser.mly) already implements the syntax.
Your job is to implement the type system and the environment-based semantics.

### Reading and writing Typst

[Typst](https://en.wikipedia.org/wiki/Typst) is a markup language for typesetting documents, like LaTeX but simpler and faster to compile.

1. In VS Code, install the [**Tinymist Typst** extension](https://marketplace.visualstudio.com/items?itemName=myriad-dreamin.tinymist) (`myriad-dreamin.tinymist`). It includes the Typst compiler, and gives syntax highlighting, completion, error messages as you type, and a live preview.
2. Open [`doc/A5.typ`](doc/A5.typ) and run **Typst Preview: Preview Opened File** from the command palette (or click the "preview opened file" icon at the top right of the editor). The preview updates as you type, and clicking in it jumps to the source.
3. To compile the document to PDF, run **Typst: Export the Opened File as PDF** (or click the "export as PDF" icon at the top right of the editor) from the command palette. It writes `doc/A5.pdf` next to the source.

If you write proofs (CSE 505), use the macros defined at the top of the file for the Ruse syntax and rules, so your proofs match the rest of the document.
For example, math goes between `$ ... $`, `#case[Case #sc[varT]:]` starts a proof case, and `$Gamma tack e : tau$` is a typing judgment.
Format your code with `Format Document` in VS Code if necessary.
Emacs/Vim users may follow the [instructions for setting up Tinymist](https://myriad-dreamin.github.io/tinymist/frontend/main.html).

## Part 2: Type Checker and Interpreter
> The [Type Checking](https://cs3110.github.io/textbook/chapters/interp/typecheck.html) and [Environment Model](https://cs3110.github.io/textbook/chapters/interp/environment.html) chapters, as well as the example code they contain provide good starting points for this assignment. You should still refer to [`doc/A5.typ`](doc/A5.typ) for the rules of Ruse.

Implement every function in [`lib/type_check.ml`](lib/type_check.ml) and [`lib/interp.ml`](lib/interp.ml), replacing the stubs.
Begin by choosing the type `tenv` in [`type_check.ml`](lib/type_check.ml), and the types `value` and `env` in [`interp.ml`](lib/interp.ml).

* `value` must represent every kind of value in the environment-based semantics, including closures.
* `env` and `tenv` map variables to values and to types. They should be immutable, and ideally pure.
* `typeof` and `typecheck` implement the typing rules of [`doc/A5.typ`](doc/A5.typ).
* `interpret` implements its environment-based semantics. It returns `None` when a term gets stuck, and it should always produce a value for a well-typed term.
* `string_of_value` prints values as code, as `Ast.string_of_expr` does, except that every closure prints as `#ABSTRACT`.

Try them in the REPL with `make repl`: it type-checks each program before it evaluates it.
`:typeof e` prints the type of `e`, and `:def x e` binds `x` for the rest of the session.

## Part 3: Test Harness

The course staff have written several faulty Ruse type checkers and interpreters.
Your task is to write a suite of test cases that finds all our faults.
They cause incorrect results to be returned, but they do not raise exceptions.

Your test harness is two functors in [`test/test_student.ml`](test/test_student.ml): `TypeTester`, for type checkers, and `InterpTester`, for interpreters.
The course staff will apply each to our correct implementation of its kind and to each faulty one.
Our correct implementations must pass all your test cases -- that is the **Positive Testing** score -- and each faulty one must fail at least one of the tests for its kind -- that is the **Negative Testing** score.

One more rule about [`test/test_student.ml`](test/test_student.ml), on top of the two under "What we provide": test the implementation the functor is given, `T` or `I`, through the functions of `Spec.TypeCheck` or `Spec.Interp` only.
`I.value` is abstract, so compare values through `I.string_of_value`.

For simplicity, `I.interpret` has no step limit, and it is possible to write some programs in Ruse that do not terminate:
```scheme
((fun (loop (x : int) : int) (loop x)) 0)
```
Feel free to try them in the REPL, but do not include them in your harness.

## Part 4: Metatheory (CSE 505 students only)

*This part is only for students enrolled in CSE 505.*

[`doc/A5.typ`](doc/A5.typ) also describes the metatheory of Ruse.
Complete it by proving **progress** and **preservation**, the two theorems stated at the end of the file.
You may use any other theorem proven in the file, and any lemma that the file says you may use without proof.
The other proofs in the file are there for your edification, and as examples of the sort of proof we are looking for.

Write your proofs in [`doc/A5.typ`](doc/A5.typ), and export it to `doc/A5.pdf` (see Part 1) before you run `make handin`, so the PDF is in your tarball.
Submit that same `handin.tgz` to the **A5-proof** assignment on Autolab as well as to **A5**.
It is graded by the course staff, not by the autograder.

## What to Turn In

Run `make handin` to create `handin.tgz` in the current directory, and submit it to **A5** on [Autolab](https://autolab.cse.buffalo.edu).
It contains your `lib/`, `test/` and `doc/`, and the autograder uses only [`lib/type_check.ml`](lib/type_check.ml), [`lib/interp.ml`](lib/interp.ml) and [`test/test_student.ml`](test/test_student.ml) from it.

CSE 505 students: export `doc/A5.pdf` from your proofs before `make handin`, so that it is included, then submit the same `handin.tgz` to **A5-proof** too.

REMINDER: make sure your code compiles with `make build` before you submit, or you will not get any credit.

## Assessment

The autograder assesses the following aspects of your solution, out of 100 points.

**Type Checker.** [30]
Do your `typeof` and `typecheck` pass the course staff's test cases?
They type well-typed and ill-typed programs: arithmetic, booleans, functions, lists, pairs and either values.

**Interpreter.** [30]
Do your `interpret` and `string_of_value` pass the course staff's test cases?
They evaluate the same programs, and check that each value prints as code that parses back.

**Positive Testing.** [5]
Do your harness's test cases pass when given our correct type checker and interpreter?
This is the share of them that passes, so a harness with one broken test does not lose everything.
It counts only if your harness detects at least one of our faulty implementations: a harness that is trivially right but couldn't detect any faults is not effective.

**Negative Testing.** [35]
Does at least one test case fail when given each of our faulty type checkers and interpreters?
This is the share of all our faulty implementations your harness detects, each counting the same.
A harness that fails on a correct implementation scores near zero here too: a test that was already failing cannot be the one that catches a fault.

**Metatheory (CSE 505 only).** [100, on A5-proof]
Are your proofs of progress and preservation correct and complete?
This is graded by the course staff on the separate A5-proof assignment.
