#import "@preview/curryst:0.6.0": prooftree, rule, rule-set
#import "@preview/simplebnf:0.2.0": *
#import "@preview/theorion:0.6.0": *
#import cosmos.simple: *
#import cosmos.default: proof, set-qed-symbol

// ---------------------------------------------------------------------------
// Course / homework metadata
// ---------------------------------------------------------------------------
#let course-number = "CSE 505"
#let course-name = "Fundamentals of Programming Languages"
#let hw-number = "A5"
#let hw-title = "Interpreters"

#set document(title: "Homework " + hw-number + ": " + hw-title)
#set page(numbering: "1")
#set text(font: "New Computer Modern")
#set par(justify: true)
#set heading(numbering: "1.1")
#show heading: set block(above: 1.4em, below: 0.8em)
#show link: set text(fill: blue)

// ---------------------------------------------------------------------------
// Title block
// ---------------------------------------------------------------------------
#let maketitle() = block(
    width: 100%,
    stroke: 1pt,
    inset: (x: 1em, y: 1.2em),
    align(center, {
        text(font: "Libertinus Serif", size: 15pt, weight: "bold")[#course-number: #course-name]
        v(0.8em)
        text(font: "Libertinus Serif", size: 20pt, weight: "bold")[Homework #hw-number: #hw-title]
    }),
)

// ---------------------------------------------------------------------------
// Theorem / lemma / proof environments (theorion)
// ---------------------------------------------------------------------------
#show: show-theorion
#set-inherited-levels(0)
#set-qed-symbol[#sym.square.stroked]
// Lemmas get their own counter instead of sharing the theorem counter.
#let (lemma-counter, lemma-box, lemma, show-lemma) = make-frame(
    "lemma",
    theorion-i18n-map.at("lemma"),
    inherited-levels: 0,
    render: cosmos.simple.render-fn,
)
#show: show-lemma

// Case headers inside proofs, e.g. #case[Case #sc[varT]:]
#let sc(x) = smallcaps(x)
#let case(body) = {
    v(0.5em)
    parbreak()
    strong(body)
    [ ]
}

// ---------------------------------------------------------------------------
// Math macros: operators and relations
// ---------------------------------------------------------------------------

#let nrel(op) = $cancel(#op)$
#let Bin(op, a, b) = $(#op thin #a thin #b)$

// small-step reduction
#let step = $arrow.r$
// reflexive-transitive closure
#let steps = $scripts(arrow.r)^ast$
// big-step / environment evaluation
#let STEP = $arrow.r.double$

// ---------------------------------------------------------------------------
// Math macros: types
// ---------------------------------------------------------------------------

#let Int = math.sans("int")
#let Bool = math.sans("bool")
#let Atom = math.sans("atom")
#let List(t) = $(sans("list") thin #t)$
#let TProd(a, b) = $Bin(ast, #a, #b)$
#let Either(a, b) = $(sans("either") thin #a thin #b)$
// function type
#let Arr(a, b) = $#a arrow.r #b$

// ---------------------------------------------------------------------------
// Math macros: expressions
// ---------------------------------------------------------------------------

#let ident = $"id"$
#let env = $"env"$
#let True = math.sans("true")
#let False = math.sans("false")
#let Eq = math.sans("eq")
#let tick = text("'")
#let Atomic(x) = $#tick#x$
#let App(a, b) = $(#a thin #b)$
#let If(a, b, c) = $(sans("if") thin #a thin #b thin #c)$
#let Fun(f, x, t, s, e) = $(sans("fun") thin (#f thin (#x : #t) : #s) thin #e)$
#let Lst(t, ..es) = $#tick#box($[#t] (#es.pos().join(h(0.25em)))$)$
#let Cons(a, b) = $(sans("cons") thin #a thin #b)$
#let MatchLst(e1, e2, x, y, e3) = $(sans("match") thin #e1 thin (#e2) thin ((#x thin #y) thin #e3))$
#let Pr(a, b) = $#tick#box($(#a thin "." thin #b)$)$
#let Fst(e) = $(sans("fst") thin #e)$
#let Snd(e) = $(sans("snd") thin #e)$
#let Inl(e, ..t) = if t.pos().len() == 0 { $(sans("left") thin #e)$ } else {
    $(sans("left") thin #e thin #t.pos().first())$
}
#let Inr(e, ..t) = if t.pos().len() == 0 { $(sans("right") thin #e)$ } else {
    $(sans("right") thin #t.pos().first() thin #e)$
}
#let MatchSum(e1, x, e2, y, e3) = $(sans("case") thin #e1 thin ((#x) thin #e2) thin ((#y) thin #e3))$
#let Clo(en, f, x, e) = $chevron.l #en, #f, #x, #e chevron.r$

// ---------------------------------------------------------------------------
// Inference rules (curryst)
// ---------------------------------------------------------------------------

// R(name, conclusion, premise, ...): a single inference rule with its name to
// the left of the bar.
#let R(name, concl, ..prems) = prooftree(rule(
    label: text(size: 0.85em, sc(name)),
    ..prems.pos(),
    concl,
))

// rules(...): lay rules out (curryst's rule-set)
// the string "br" starts a new group on a new line.
#let rules(..items) = {
    let groups = ((),)
    for it in items.pos() {
        if it == "br" { groups.push(()) } else { groups.last().push(it) }
    }
    align(center, block(width: 100%, {
        set par(justify: false)
        for g in groups {
            block(rule-set(column-gutter: 2em, row-gutter: 1.6em, ..g))
        }
    }))
}

// ---------------------------------------------------------------------------
// Document
// ---------------------------------------------------------------------------
#maketitle()

In this homework, you are acting as a language designer and implementer for a language called Ruse.
Your job is to put the finishing touches on both the metatheory of Ruse (that is, theorems about Ruse itself, rather than any particular Ruse program) along with implementing the core functionality of a Ruse interpreter.
This document contains the theoretical details of Ruse; you should start by reading it.
You will also be modifying the file in order to add proofs of progress and preservation; these are the last remaining parts of the metatheory of Ruse to be done.

= Ruse Syntax <sec:syntax>

The abstract syntax of Ruse is given below.

Ruse is based on the Scheme language (which itself is based on LISP), but there are several significant differences between Ruse and Scheme.
First, Ruse is typed, whereas Scheme is untyped.
In particular, this means that we require typing annotation in several places.
Second, Ruse has been simplified in several ways.
For instance, note that we require binary operations to be fully applied---for instance, $(+ thin 3)$ is not a program, whereas it would be a perfectly good Scheme program.
(Those of you who are familiar with Scheme---and LISPs more broadly---may expect Ruse to have a macro system.
However, another simplification is the lack of a macro system.
We encourage you to try and implement a macro system on top of your Ruse implementation, however!)

The syntax of Ruse programs and types can be found below:

#bnf(
    Prod(
        $tau, sigma$,
        annot: [*Types*],
        {
            Or(
                $Int$,
                $Bool$,
                $Atom$,
                $TProd(tau_1, tau_2)$,
                $Either(tau_1, tau_2)$,
                $Arr(tau_1, tau_2)$,
                $List(tau)$,
                [],
            )
        },
    ),
    Prod(
        $ident, x, y, dots$,
        annot: [*Identifier*],
        delim: [],
        { Or([], []) },
    ),
    Prod(
        $e$,
        annot: [*Expressions*],
        {
            Or($n$, $x$, $Atomic(ident)$, [])
            Or($Bin(+, e_1, e_2)$, $Bin(-, e_1, e_2)$, $Bin(ast, e_1, e_2)$, [])
            Or($Bin(<, e_1, e_2)$, $Bin(=, e_1, e_2)$, $Bin(Eq, e_1, e_2)$, [])
            Or($True$, $False$, $If(e_1, e_2, e_3)$, [])
            Or($App(e_1, e_2)$, $Fun(f, x, tau, sigma, e)$, [])
            Or($Lst(tau, e_1 dots e_n)$, $Cons(e_1, e_2)$, $MatchLst(e_1, e_2, x, y, e_3)$, [])
            Or($Pr(e_1, e_2)$, $Fst(e)$, $Snd(e)$, [])
            Or($Inl(e, tau)$, $Inr(e, tau)$, $MatchSum(e_1, x, e_2, y, e_3)$, [])
        },
    ),
    Prod(
        $v$,
        annot: [*Values*],
        {
            Or($n$, $Atomic(ident)$, $True$, $False$, $Fun(f, x, tau, sigma, e)$, [])
            Or($Lst(tau, v_1 dots v_n)$, $Pr(v_1, v_2)$, $Inl(v, tau)$, $Inr(v, tau)$, [])
        },
    ),
)

The basic Ruse types are $Int$, $Bool$, and $Atom$.
The $Int$ and $Bool$ types are similar to OCaml's versions of the same.
The $Int$ type has been somewhat simplified: the only possible operations are plus, minus, times, less-than, and equals.
However, the $Atom$ type is likely less familiar.
For any identifier (i.e., valid variable) $ident$, $Atomic(ident)$ is a value of type $Atom$.
The idea is that this represents some unstructured piece of data.
The only operation available on atoms is $Eq$, which checks for equality.

Functions are always recursive by default, unlike OCaml.
A function value has the form $Fun(f, x, tau, sigma, e)$.
This is a function that calls itself recursively using the name $f$, with an argument $x$ of type $tau$, and which returns a value of type $sigma$.
Function application is written $App(e_1, e_2)$.
Note that functions always take exactly one argument.

Ruse has pair types, not unlike OCaml's pair types.
Note that we do not have e.g., triple types; those must be built from repeated pair types.
We also do not have full variants; instead we only have $sans("either")$ types.
These have two constructors, $sans("left")$ and $sans("right")$.
While these might feel quite restrictive, any non-recursive variant can be built from these types.

Finally, we have lists.
In Ruse, a list of $n$ elements has the form $Lst(tau, e_1 dots e_n)$.
If $n = 0$, then we get the empty list (called "nil"), written $Lst(tau)$.
While we do have $sans("cons")$, unlike in OCaml, $Cons(v_1, v_2)$ is _not_ a value.
Instead, $sans("cons")$ is given semantics in terms of lists, as you will see in the semantics below.

== Substitution <sec:substitution>

A _substitution_ $gamma$ (the lower case Greek letter "gamma") is a partial function from variables to expressions.
We write $[x mapsto e_1, y mapsto e_2, dots]$ for the substitution that maps $x$ to $e_1$, $y$ to $e_2$, and so on.
We write $gamma[gamma']$ to mean the substitution that acts like $gamma$ on any variable $x in.not "dom"(gamma')$, but on $gamma'$ on any $x in "dom"(gamma')$.
The operation of substitution takes an expression and a substitution and returns an expression.
It is defined as follows:
$
    e[gamma] = cases(
        delim: "{",
        e quad & "if" e = n\, Atomic(ident)\, True\, "or" False,
        gamma(x) quad & "if" e = x "and" x in "dom"(gamma),
        x quad & "if" e = x "and" x in.not "dom"(gamma),
        Bin(dot.o, e_1[gamma], e_2[gamma]) quad & "if" e = Bin(dot.o, e_1, e_2),
        If(e_1[gamma], e_2[gamma], e_3[gamma]) quad & "if" e = If(e_1, e_2, e_3),
        App(e_1[gamma], e_2[gamma]) quad & "if" e = App(e_1, e_2),
        Fun(g, y, tau, sigma, e'[gamma[f mapsto g, x mapsto y]]) quad &"if" e = Fun(f, x, tau, sigma, e') "where" g "and" y "are fresh",
        Lst(tau, e_1[gamma] dots e_n zws [gamma]) quad & "if" e = Lst(tau, e_1 dots e_n),
        Cons(e_1[gamma], e_2[gamma]) quad & "if" e = Cons(e_1, e_2),
        MatchLst(e_1[gamma], e_2[gamma], w, z, e_3[gamma[x mapsto w, y mapsto z]]) quad &"if" e = MatchLst(e_1, e_2, x, y, e_3) "where" w\, z "are fresh",
        Pr(e_1[gamma], e_2[gamma]) quad & "if" e = Pr(e_1, e_2),
        Fst(e[gamma]) quad & "if" e = Fst(e),
        Snd(e[gamma]) quad & "if" e = Snd(e),
        Inl(e[gamma], tau) quad & "if" e = Inl(e, tau),
        Inr(e[gamma], tau) quad & "if" e = Inr(e, tau),
        MatchSum(e_1[gamma], w, e_2[gamma[x mapsto w]], z, e_3[gamma[y mapsto z]]) quad &"if" e = MatchSum(e_1, x, e_2, y, e_3) "where" w\, z "are fresh",
    )
$
This is a very complicated definition.
You don't have to understand it fully!
However, try to understand intuitively what it's doing; if you feel up to it, try to match the details to your intuition.

= Type System <sec:type-system>

We present the type system for Ruse in terms of rules below.
Remember that everything above the line is a premise, while the thing below the line is a conclusion.
We call type environments $Gamma$ (the Greek capital letter gamma).
This is not only traditional, it allows us to separate them from environments in the environment-based semantics below.

#rules(
    R("varT", $Gamma tack x : tau$, $Gamma(x) = tau$),
    R("intT", $Gamma tack n : Int$),
    R("atomT", $Gamma tack Atomic(ident) : Atom$),
    R("trueT", $Gamma tack True : Bool$),
    R("falseT", $Gamma tack False : Bool$),
    "br",
    R(
        "binopT",
        $Gamma tack Bin(dot.o, e_1, e_2) : Int$,
        $Gamma tack e_1 : Int$,
        $Gamma tack e_2 : Int$,
        $dot.o in {+, -, ast}$,
    ),
    R(
        "intRelT",
        $Gamma tack Bin(dot.o, e_1, e_2) : Bool$,
        $Gamma tack e_1 : Int$,
        $Gamma tack e_2 : Int$,
        $dot.o in {<, =}$,
    ),
    R(
        "eqT",
        $Gamma tack Bin(Eq, e_1, e_2) : Bool$,
        $Gamma tack e_1 : Atom$,
        $Gamma tack e_2 : Atom$,
    ),
    "br",
    R(
        "ifT",
        $Gamma tack If(e_1, e_2, e_3) : tau$,
        $Gamma tack e_1 : Bool$,
        $Gamma tack e_2 : tau$,
        $Gamma tack e_3 : tau$,
    ),
    "br",
    R("appT", $Gamma tack App(e_1, e_2) : sigma$, $Gamma tack e_1 : Arr(tau, sigma)$, $Gamma tack e_2 : tau$),
    R(
        "funT",
        $Gamma tack Fun(f, x, tau, sigma, e) : Arr(tau, sigma)$,
        $Gamma[f mapsto Arr(tau, sigma), x mapsto tau] tack e : sigma$,
    ),
    "br",
    R(
        "lstT",
        $Gamma tack Lst(tau, e_1 dots e_n) : List(tau)$,
        $Gamma tack e_1 : tau$,
        $dots$,
        $Gamma tack e_n : tau$,
    ),
    R("consT", $Gamma tack Cons(e_1, e_2) : List(tau)$, $Gamma tack e_1 : tau$, $Gamma tack e_2 : List(tau)$),
    R(
        "matchListT",
        $Gamma tack MatchLst(e_1, e_2, x, y, e_3) : sigma$,
        $Gamma tack e_1 : List(tau)$,
        $Gamma tack e_2 : sigma$,
        $Gamma[x mapsto tau, y mapsto List(tau)] tack e_3 : sigma$,
    ),
    "br",
    R("pairT", $Gamma tack Pr(e_1, e_2) : TProd(tau, sigma)$, $Gamma tack e_1 : tau$, $Gamma tack e_2 : sigma$),
    R("fstT", $Gamma tack Fst(e) : tau_1$, $Gamma tack e : TProd(tau_1, tau_2)$),
    R("sndT", $Gamma tack Snd(e) : tau_2$, $Gamma tack e : TProd(tau_1, tau_2)$),
    "br",
    R("leftT", $Gamma tack Inl(e, sigma) : Either(tau, sigma)$, $Gamma tack e : tau$),
    R("rightT", $Gamma tack Inr(e, tau) : Either(tau, sigma)$, $Gamma tack e : sigma$),
    R(
        "matchEitherT",
        $Gamma tack MatchSum(e_1, x, e_2, y, e_3) : rho$,
        $Gamma tack e_1 : Either(tau, sigma)$,
        $Gamma[x mapsto tau] tack e_2 : rho$,
        $Gamma[y mapsto sigma] tack e_3 : rho$,
    ),
)

= Small-Step Semantics <sec:small-step-semantics>

We present the semantics of Ruse in three different, but equivalent, ways.
The first is the small-step semantics.
This is what you will be using in the proofs you must do below.

#let bops = ${+, -, ast, <, =, Eq, sans("cons")}$
#let rels = ${<, =, Eq}$

#rules(
    R("binSmall1", $Bin(dot.o, e_11, e_2) step Bin(dot.o, e_12, e_2)$, $dot.o in #bops$, $e_11 step e_12$),
    R("binSmall2", $Bin(dot.o, v_1, e_21) step Bin(dot.o, v_1, e_22)$, $dot.o in #bops$, $e_21 step e_22$),
    "br",
    R("binopSmall", $Bin(dot.o, n, m) step k$, $dot.o in {+, -, ast}$, $n dot.o m = k$),
    R("binrelSmall", $Bin(dot.o, n, m) step True$, $dot.o in #rels$, $n dot.o m$),
    R("nBinrelSmall", $Bin(dot.o, n, m) step False$, $dot.o in #rels$, $n nrel(dot.o) m$),
    "br",
    R("appSmall1", $App(e_11, e_2) step App(e_12, e_2)$, $e_11 step e_12$),
    R("appSmall2", $App(v_1, e_21) step App(v_1, e_22)$, $e_21 step e_22$),
    R(
        "funSmall",
        $App(Fun(f, x, tau, sigma, e), v) step e[f mapsto Fun(f, x, tau, sigma, e), x mapsto v]$,
    ),
    "br",
    R("ifSmall", $If(e_11, e_2, e_3) step If(e_12, e_2, e_3)$, $e_11 step e_12$),
    R("trueSmall", $If(True, e_2, e_3) step e_2$),
    R("falseSmall", $If(False, e_2, e_3) step e_3$),
    "br",
    R(
        "lstSmall",
        $Lst(tau, v_1 dots v_i thin e_((i+1)1) thin e_(i+2) dots e_n) step Lst(tau, v_1 dots v_i thin e_((i+1)2) thin e_(i+2) dots e_n)$,
        $e_((i+1)1) step e_((i+1)2)$,
    ),
    "br",
    R("consSmall", $Cons(v_0, Lst(tau, v_1 dots v_n)) step Lst(tau, v_0 thin v_1 dots v_n)$),
    R(
        "matchListSmall",
        $MatchLst(e_11, e_2, x, y, e_3) step MatchLst(e_12, e_2, x, y, e_3)$,
        $e_11 step e_12$,
    ),
    R("nilSmall", $MatchLst(Lst(tau), e_2, x, y, e_3) step e_2$),
    R(
        "nemptySmall",
        $MatchLst(Lst(tau, v_1 thin v_2 dots v_n), e_2, x, y, e_3) step e_3[x mapsto v_1, y mapsto Lst(tau, v_2 dots v_n)]$,
    ),
    "br",
    R("pairSmall1", $Pr(e_11, e_2) step Pr(e_12, e_2)$, $e_11 step e_12$),
    R("pairSmall2", $Pr(v_1, e_21) step Pr(v_1, e_22)$, $e_21 step e_22$),
    R("fstSmall1", $Fst(e_1) step Fst(e_2)$, $e_1 step e_2$),
    R("sndSmall1", $Snd(e_1) step Snd(e_2)$, $e_1 step e_2$),
    R("fstSmall2", $Fst(Pr(v_1, v_2)) step v_1$),
    R("sndSmall2", $Snd(Pr(v_1, v_2)) step v_2$),
    "br",
    R("leftSmall1", $Inl(e_1, tau) step Inl(e_2, tau)$, $e_1 step e_2$),
    R("rightSmall1", $Inr(e_1, tau) step Inr(e_2, tau)$, $e_1 step e_2$),
    R(
        "matchEitherSmall",
        $MatchSum(e_11, x, e_2, y, e_3) step MatchSum(e_12, x, e_2, y, e_3)$,
        $e_11 step e_12$,
    ),
    R("leftSmall2", $MatchSum(Inl(v, tau), x, e_2, y, e_3) step e_2[x mapsto v]$),
    R("rightSmall2", $MatchSum(Inr(v, tau), x, e_2, y, e_3) step e_3[y mapsto v]$),
)

= Big-Step Semantics <sec:big-step-semantics>

The second of our semantics is the big-step semantics.
You do not need to use these semantics in your work.
However, they form a useful bridge between the small-step semantics (above), which you will use in proofs, and the environment-based semantics (below), which you will implement.

#rules(
    R("valBig", $v STEP v$),
    R(
        "binopBig",
        $Bin(dot.o, e_1, e_2) STEP k$,
        $e_1 STEP n$,
        $e_2 STEP m$,
        $n dot.o m = k$,
        $dot.o in {+, -, ast}$,
    ),
    R(
        "binrelBig",
        $Bin(dot.o, e_1, e_2) STEP True$,
        $e_1 STEP n$,
        $e_2 STEP m$,
        $n dot.o m$,
        $dot.o in {<, =, Eq}$,
    ),
    R(
        "nBinrelBig",
        $Bin(dot.o, e_1, e_2) STEP False$,
        $e_1 STEP n$,
        $e_2 STEP m$,
        $n nrel(dot.o) m$,
        $dot.o in {<, =, Eq}$,
    ),
    "br",
    R(
        "funBig",
        $App(e_1, e_2) STEP v_2$,
        $e_1 STEP Fun(f, x, tau, sigma, e)$,
        $e_2 STEP v_1$,
        $e[f mapsto Fun(f, x, tau, sigma, e), x mapsto v_1] STEP v_2$,
    ),
    "br",
    R("trueBig", $If(e_1, e_2, e_3) STEP v$, $e_1 STEP True$, $e_2 STEP v$),
    R("falseBig", $If(e_1, e_2, e_3) STEP v$, $e_1 STEP False$, $e_3 STEP v$),
    "br",
    R(
        "lstBig",
        $Lst(tau, e_1 dots e_n) STEP Lst(tau, v_1 dots v_n)$,
        $e_1 STEP v_1$,
        $dots.c$,
        $e_n STEP v_n$,
    ),
    R(
        "consBig",
        $Cons(e_1, e_2) STEP Lst(tau, v_0 thin v_1 dots v_n)$,
        $e_1 STEP v_0$,
        $e_2 STEP Lst(tau, v_1 dots v_n)$,
    ),
    R("nilBig", $MatchLst(e_1, e_2, x, y, e_3) STEP v$, $e_1 STEP Lst(tau)$, $e_2 STEP v$),
    R(
        "nemptyBig",
        $MatchLst(e_1, e_2, x, y, e_3) STEP v$,
        $e_1 STEP Lst(tau, v_1 thin v_2 dots v_n)$,
        $e_3[x mapsto v_1, y mapsto Lst(tau, v_2 dots v_n)] STEP v$,
    ),
    "br",
    R("pairBig", $Pr(e_1, e_2) STEP Pr(v_1, v_2)$, $e_1 STEP v_1$, $e_2 STEP v_2$),
    R("fstBig", $Fst(e) STEP v_1$, $e STEP Pr(v_1, v_2)$),
    R("sndBig", $Snd(e) STEP v_2$, $e STEP Pr(v_1, v_2)$),
    "br",
    R("leftBig1", $Inl(e, tau) STEP Inl(v, tau)$, $e STEP v$),
    R("rightBig1", $Inr(e, tau) STEP Inr(v, tau)$, $e STEP v$),
    R(
        "leftBig2",
        $MatchSum(e_1, x, e_2, y, e_3) STEP v_2$,
        $e_1 STEP Inl(v_1, tau)$,
        $e_2[x mapsto v_1] STEP v_2$,
    ),
    R(
        "rightBig2",
        $MatchSum(e_1, x, e_2, y, e_3) STEP v_2$,
        $e_1 STEP Inr(v_1, tau)$,
        $e_3[y mapsto v_1] STEP v_2$,
    ),
)

= Environment-Based Semantics

The environment-based semantics, below, provide a more performant basis for implementing Ruse.
These are what you will be implementing.
However, unlike in the previous semantics, we need to change the values to include _closures_, which represent a function with a captured environment.
The closure $Clo(env, f, x, e)$ represents a closure with captured environment $env$, which calls itself via $f$, with argument $x$, and body $e$.

#bnf(
    Prod(
        $v$,
        annot: [*Values*],
        {
            Or($n$, $Atomic(ident)$, $True$, $False$, [])
            Or($Clo(env, f, x, e)$, $Lst(tau, v_1 dots v_n)$, $Pr(v_1, v_2)$, $Inl(v, tau)$, $Inr(v, tau)$, [])
        },
    ),
)

#rules(
    R("varEnv", $env, x STEP env(x)$),
    R("valEnv", $env, v STEP v$),
    R("funEnv", $env, Fun(f, x, tau, sigma, e) STEP Clo(env, f, x, e)$),
    R(
        "binopEnv",
        $env, Bin(dot.o, e_1, e_2) STEP k$,
        $env, e_1 STEP n$,
        $env, e_2 STEP m$,
        $n dot.o m = k$,
        $dot.o in {+, -, ast}$,
    ),
    R(
        "binrelEnv",
        $env, Bin(dot.o, e_1, e_2) STEP True$,
        $env, e_1 STEP n$,
        $env, e_2 STEP m$,
        $n dot.o m$,
        $dot.o in {<, =, Eq}$,
    ),
    R(
        "nBinrelEnv",
        $env, Bin(dot.o, e_1, e_2) STEP False$,
        $env, e_1 STEP n$,
        $env, e_2 STEP m$,
        $n nrel(dot.o) m$,
        $dot.o in {<, =, Eq}$,
    ),
    "br",
    R(
        "cloEnv",
        $env_1, App(e_1, e_2) STEP v_2$,
        $env_1, e_1 STEP Clo(env_2, f, x, e)$,
        $env_1, e_2 STEP v_1$,
        $env_2[f mapsto Clo(env_2, f, x, e), x mapsto v_1], e STEP v_2$,
    ),
    "br",
    R("trueEnv", $env, If(e_1, e_2, e_3) STEP v$, $env, e_1 STEP True$, $env, e_2 STEP v$),
    R("falseEnv", $env, If(e_1, e_2, e_3) STEP v$, $env, e_1 STEP False$, $env, e_3 STEP v$),
    R(
        "lstEnv",
        $env, Lst(tau, e_1 dots e_n) STEP Lst(tau, v_1 dots v_n)$,
        $env, e_1 STEP v_1$,
        $dots.c$,
        $env, e_n STEP v_n$,
    ),
    R(
        "consEnv",
        $env, Cons(e_1, e_2) STEP Lst(tau, v_0 thin v_1 dots v_n)$,
        $env, e_1 STEP v_0$,
        $env, e_2 STEP Lst(tau, v_1 dots v_n)$,
    ),
    R(
        "nilEnv",
        $env, MatchLst(e_1, e_2, x, y, e_3) STEP v$,
        $env, e_1 STEP Lst(tau)$,
        $env, e_2 STEP v$,
    ),
    R(
        "nemptyEnv",
        $env, MatchLst(e_1, e_2, x, y, e_3) STEP v$,
        $env, e_1 STEP Lst(tau, v_1 thin v_2 dots v_n)$,
        $env[x mapsto v_1, y mapsto Lst(tau, v_2 dots v_n)], e_3 STEP v$,
    ),
    "br",
    R("pairEnv", $env, Pr(e_1, e_2) STEP Pr(v_1, v_2)$, $env, e_1 STEP v_1$, $env, e_2 STEP v_2$),
    R("fstEnv", $env, Fst(e) STEP v_1$, $env, e STEP Pr(v_1, v_2)$),
    R("sndEnv", $env, Snd(e) STEP v_2$, $env, e STEP Pr(v_1, v_2)$),
    "br",
    R("leftEnv1", $env, Inl(e, tau) STEP Inl(v, tau)$, $env, e STEP v$),
    R("rightEnv1", $env, Inr(e, tau) STEP Inr(v, tau)$, $env, e STEP v$),
    R(
        "leftEnv2",
        $env, MatchSum(e_1, x, e_2, y, e_3) STEP v_2$,
        $env, e_1 STEP Inl(v_1, tau)$,
        $env[x mapsto v_1], e_2 STEP v_2$,
    ),
    R(
        "rightEnv2",
        $env, MatchSum(e_1, x, e_2, y, e_3) STEP v_2$,
        $env, e_1 STEP Inr(v_1, tau)$,
        $env[y mapsto v_1], e_3 STEP v_2$,
    ),
)

= Metatheory <sec:metatheory>

There are three parts to the metatheory of Ruse.
First, we show that substitution plays nicely with the type system.
Second, we show that the big-step semantics and the small-step semantics are equivalent.
We do not provide a similar proof for the environment-based semantics, but we hope that you agree that the equivalence of the big-step and environment-based semantics is clear.
Third, you will provide a proof of type soundness.

The purpose of providing the first two parts is threefold.
First, we want to convince you that all of the theorems we have proven are true.
Second, we want to give you access to these theorems for your proof of type soundness.
Finally, we want you to have an example of the type of writing we expect in this assignment.

You do not have to study or understand any of the proofs we have provided you in any detail.
However, by reading them, we hope you will find the task of crafting your own proofs much easier.

== Substitution

We write $Gamma tack gamma tack.l Delta$ if, for every $x : tau in Gamma$, $Delta tack gamma(x) : Gamma(x)$.
That is, if $gamma$ gives us replacement for everything in $Gamma$ that is well-typed under $Delta$.
The notation is supposed to evoke the idea that $gamma$ is somehow transforming $Gamma$ into $Delta$, which is substantiated via the theorem below:

#theorem[
    If $Gamma tack e : tau$ and $Gamma tack gamma tack.l Delta$, then $Delta tack e[gamma] : tau$.
] <thm:subst>
#proof[
    By induction on the derivation of $Gamma tack e : tau$.

    #case[Case #sc[varT]:]
    This comes directly from the definition of $Gamma tack gamma tack.l Delta$.

    #case[Cases #sc[intT], #sc[atomT], #sc[trueT], #sc[falseT]:]
    In these cases $e[gamma] = e$, but also $e$ is well-typed in _any_ context, including $Delta$.

    #case[Cases #sc[binopT], #sc[intRelT], and #sc[eqT]:]
    In these cases, $e = Bin(dot.o, e_1, e_2)$, where $Gamma tack e_1 : tau_1$ and $Gamma tack e_2 : tau_2$.
    No matter what $dot.o$ is, $e[gamma] = Bin(dot.o, e_1[gamma], e_2[gamma])$, and by the inductive hypothesis $Delta tack e_1 : tau_1$ and $Delta tack e_2 : tau_2$, so applying the relevant rule (#sc[binopT], #sc[intRelT], or #sc[eqT]) gives us the desired result.

    #case[Case #sc[ifT]:]
    By the inductive hypotheses, $Delta tack e_1[gamma] : Bool$, $Delta tack e_2[gamma] : tau$, and $Delta tack e_3[gamma] : tau$.
    Thus, we can immediately apply #sc[ifT] again to get $Delta tack If((e_1[gamma]), (e_2[gamma]), (e_3[gamma])) = If(e_1, e_2, e_3)[gamma] : tau$, as desired.

    #case[Cases #sc[lstT], #sc[consT], #sc[pairT], #sc[fstT], #sc[sndT], #sc[leftT], and #sc[rightT]:]
    Similarly to the case for #sc[ifT] above, these rules only rely on premises of the form $Gamma tack e_2 : sigma$.
    Thus, we can apply the inductive hypotheses before invoking the appropriate rule, just as we did in the #sc[ifT] case.

    #case[Case #sc[appT]:]
    Let $gamma' = gamma[f mapsto g, x mapsto y]$ and note that $Gamma[f mapsto Arr(tau, sigma), x mapsto tau] tack gamma' tack.l Delta[g mapsto Arr(tau, sigma), y mapsto tau]$.
    To see this, note that $gamma'(f) = g$ and so
    $
        Delta[g mapsto Arr(tau, sigma), y mapsto tau](gamma'(f)) = Delta[g mapsto Arr(tau, sigma), y mapsto tau](g) = Arr(tau, sigma)
    $
    with similar reasoning for $x$.
    Moreover, let $z$ be a variable other than $f$ and $x$.
    Then $gamma'(z) = gamma(z)$, and $Gamma[f mapsto Arr(tau, sigma), x mapsto tau](z) = Gamma(z)$.
    Since $g$ and $y$ are fresh,
    $
        Delta[g mapsto Arr(tau, sigma), y mapsto tau] tack gamma'(z) : Gamma[f mapsto Arr(tau, sigma), x mapsto tau](z) <==> Delta tack gamma(z) : Gamma(z)
    $
    which is true since $Gamma tack gamma tack.l Delta$.

    With this observation in hand, we can apply the inductive hypothesis on $Gamma[f mapsto Arr(tau, sigma), x mapsto tau] tack e : sigma$.
    This gives us that $Delta[g mapsto Arr(tau, sigma), y mapsto tau] tack e[gamma'] : sigma$.
    But then applying #sc[funT] to this gives us that
    $ Delta tack Fun(g, y, tau, sigma, e[gamma']) : Arr(tau, sigma) $
    which is exactly what we wanted.

    #case[Cases #sc[matchListT] and #sc[matchEitherT]:]
    Via a mixture of the reasoning in the #sc[ifT] and #sc[appT] cases above.
]

== The Big-Step and Small-Step Semantics are Equivalent

#theorem[
    If $e STEP v$, then $e steps v$.
]
#proof[
    We proceed by induction on the derivation of $e STEP v$.

    #case[Case #sc[valBig]:]
    Since $arrow.r^ast$ is reflexive, $v steps v$ for any $v$.

    #case[Case #sc[binopBig]:]
    We know that $e = Bin(dot.o, e_1, e_2)$.
    Since $e_1 STEP n$ and $e_2 STEP m$, we have $e_1 steps n$ and $e_2 steps m$ by inductive hypothesis.
    Thus, by #sc[binSmall1] and #sc[binSmall2], we get
    $ Bin(dot.o, e_1, e_2) steps Bin(dot.o, n, e_2) steps Bin(dot.o, n, m) $
    We also know that $n dot.o m = v$, so by #sc[binopSmall] we get $Bin(dot.o, n, m) step v$.
    Combining this with the above, we get $e steps v$, as desired.

    #case[Cases #sc[binrelBig] and #sc[nBinrelBig]:]
    We know that $e = Bin(dot.o, e_1, e_2)$.
    Since $e_1 STEP n$ and $e_2 STEP m$, we have $e_1 steps n$ and $e_2 steps m$ by inductive hypothesis.
    Thus, by #sc[binSmall1] and #sc[binSmall2], we get
    $ Bin(dot.o, e_1, e_2) steps Bin(dot.o, n, e_2) steps Bin(dot.o, n, m) $
    We also know that $n dot.o m$ (or $n nrel(dot.o) m$ in the case of #sc[nBinrelBig]), so applying #sc[binrelSmall] (respectively #sc[nBinrelSmall]), we get that $Bin(dot.o, n, m) step True$ (resp. $Bin(dot.o, n, m) step False$).
    Combining this with the above, we get the desired result.

    #case[Case #sc[funBig]:]
    Using reasoning similar to the last two cases, we get
    $ App(e_1, e_2) steps App(Fun(f, x, tau, sigma, e), e_2) steps App(Fun(f, x, tau, sigma, e), v_1) $
    We can then apply #sc[funSmall] to get $App(Fun(f, x, tau, sigma, e), v_1) step e[f mapsto Fun(f, x, tau, sigma, e), x mapsto v_1]$.
    But we know by inductive hypothesis that $e[f mapsto Fun(f, x, tau, sigma, e), x mapsto v_1] steps v_2$.
    Combining all of these together, we get $e steps v_2$ as desired.

    #case[Case #sc[lstBig]:]
    By the inductive hypothesis, $e_i STEP v_i$, and so repeated application of #sc[lstSmall] gives us
    $
        Lst(tau, e_1 dots e_n) steps Lst(tau, v_1 thin e_2 dots e_n) steps Lst(tau, v_1 thin v_2 thin e_3 dots e_n) steps dots.c steps Lst(tau, v_1 dots v_n)
    $
    as desired.

    #case[Case #sc[consBig]:]
    We know that $e = Cons(e_1, e_2)$ where $e_1 STEP v_0$ and $e_2 STEP Lst(tau, v_1 dots v_n)$.
    But then we have
    $ Cons(e_1, e_2) steps Cons(v_0, e_2) steps Cons(v_0, Lst(tau, v_1 dots v_n)) $
    Applying #sc[consSmall], we get $Cons(v_0, Lst(tau, v_1 dots v_n)) step Lst(tau, v_0 thin v_1 dots v_n)$.
    Putting it all together, we get $Cons(e_1, e_2) steps Lst(tau, v_0 thin v_1 dots v_n)$ as desired.

    #case[Case #sc[nilBig]:]
    By the inductive hypothesis, $e_1 STEP Lst(tau)$ and so $e_1 steps Lst(tau)$.
    Thus, by repeatedly applying #sc[matchListSmall], we get $MatchLst(e_1, e_2, x, y, e_3) steps MatchLst(Lst(tau), e_2, x, y, e_3)$.
    Applying #sc[nilSmall], we get $MatchLst(Lst(tau), e_2, x, y, e_3) step e_2$.
    Applying the other inductive hypothesis, $e_2 steps v$.
    Again, stitching everything together using the transitivity of $arrow.r^ast$, we get $MatchLst(e_1, e_2, x, y, e_3) steps v$ as desired.

    #case[Case #sc[nemptyBig]:]
    By similar reasoning to the above $MatchLst(e_1, e_2, x, y, e_3) steps MatchLst(Lst(tau, v_1 dots v_n), e_2, x, y, e_3)$.
    Applying #sc[nemptySmall], we get $MatchLst(Lst(tau, v_1 dots v_n), e_2, x, y, e_3) step e_3[x mapsto v_1, y mapsto Lst(tau, v_2 dots v_n)]$.
    Further applying the second IH, we get $e_3[x mapsto v_1, y mapsto Lst(tau, v_2 dots v_n)] steps v$, as desired.

    #case[Case #sc[pairBig]:]
    Applying the first inductive hypothesis and repeatedly using #sc[pairSmall1], then applying the second inductive hypothesis with #sc[pairSmall2], we get
    $ Pr(e_1, e_2) steps Pr(v_1, e_2) steps Pr(v_1, v_2) $
    exactly as desired.

    #case[Case #sc[fstBig]:]
    Applying the inductive hypothesis, repeatedly using #sc[fstSmall1], then using #sc[fstSmall2] give us
    $ Fst(e) steps Fst(Pr(v_1, v_2)) step v_1 $
    The case for #sc[sndBig] is similar, and so can be skipped.

    #case[Case #sc[leftBig1]:]
    Applying the inductive hypothesis and repeatedly using #sc[leftSmall1] immediately gives the result.
    The case for #sc[rightBig1] is similar, and can be skipped.

    #case[Case #sc[leftBig2]:]
    Applying the first inductive hypothesis, repeatedly using #sc[matchEitherSmall], and then using #sc[leftSmall2], and finally the second inductive hypothesis, gives the following:
    $ MatchSum(e_1, x, e_2, y, e_3) steps MatchSum(Inl(v_1, tau), x, e_2, y, e_3) step e_2[x mapsto v_1] steps v_2 $
    The case for #sc[rightBig2] is similar, and can be skipped.
]

#lemma[
    If $e_1 step e_2$ and $e_2 STEP v$, then $e_1 STEP v$.
] <lem:step_small_big>
#proof[
    By induction on the derivation of $e_1 step e_2$.

    #case[Case #sc[binSmall1]:]
    We know $e_1 = Bin(dot.o, e_11, e')$ and $e_2 = Bin(dot.o, e_12, e')$, where $e_11 step e_12$.
    Furthermore, the only possible derivations for $e_2 STEP v$ are via #sc[binopBig], #sc[binrelBig], or #sc[nBinrelBig].
    WLOG, assume that it is derived via #sc[binopBig]; the cases for #sc[binrelBig] and #sc[nBinrelBig] are similar.
    In this case, we know that there are $n$ and $m$ such that $e_12 STEP n$, $e' STEP m$, and $n dot.o m = v$.
    But then by the inductive hypothesis, $e_11 STEP n$, and so applying #sc[binopBig] gives us $e_1 STEP v$ as desired.

    #case[Cases #sc[binSmall2], #sc[appSmall1], and #sc[appSmall2]:]
    By almost the exact same reasoning as for the case #sc[binSmall1] above.

    #case[Cases #sc[binopSmall], #sc[binrelSmall], #sc[nBinrelSmall], and #sc[consSmall]:]
    Assume, WLOG, that we are in the #sc[binopSmall] case; the other three cases are similar.
    We know that $e_1 = Bin(dot.o, n, m)$ and $n dot.o m = v$.
    Furthermore, since $n$ and $m$ are values, $n STEP n$ and $m STEP m$ by #sc[valBig].
    But then applying #sc[binopBig] gives us $e_1 STEP v$ as desired.

    #case[Case #sc[funSmall]:]
    We know that $e_1 = App(Fun(f, x, tau, sigma, e), v_1)$ and $e_2 = e[f mapsto Fun(f, x, tau, sigma, e), x mapsto v_1]$.
    Since they are values, we know that $Fun(f, x, tau, sigma, e) STEP Fun(f, x, tau, sigma, e)$ and $v_1 STEP v_1$.
    Thus, we can combine these with the hypothesis that $e_2 STEP v$ via #sc[funBig] to get $e_1 STEP v$ as desired.

    #case[Cases #sc[lstSmall]:]
    The only possible way to evaluate a list in the big-step semantics is with #sc[lstBig].
    However, this evaluates every position, and we've taken a step in one position.
    Thus, we can use the inductive hypothesis and #sc[lstBig] to get what we want.
    This is very similar to the #sc[ifSmall], #sc[binSmall1], and #sc[binSmall2] cases above.

    #case[Case #sc[ifSmall], #sc[matchListSmall], #sc[fstSmall1], #sc[sndSmall1], #sc[matchEitherSmall], #sc[pairSmall1], #sc[pairSmall2], #sc[leftSmall1], and #sc[rightSmall1]:]
    In each of these cases, we take a step in some internal expression.
    Because the big-step semantics also steps this internal expression, we can recombine everything to get the desired result.
    This is very similar to the #sc[binSmall1] case above.

    #case[Cases #sc[trueSmall] and #sc[falseSmall]:]
    Assume, WLOG, that we are in the #sc[trueSmall] case; the #sc[falseSmall] case is extremely similar.
    By #sc[valBig], $True STEP True$, and by hypothesis $e_2 STEP v$.
    Thus, by #sc[trueBig], $If(True, e_2, e_3) STEP v$ as desired.

    #case[Cases #sc[nilSmall], #sc[nemptySmall], #sc[fstSmall2], #sc[sndSmall2], #sc[leftSmall2], and #sc[rightSmall2]:]
    By reasoning almost exactly like that in the case of #sc[trueSmall] above.
]

#theorem[
    If $e steps v$, then $e STEP v$.
]
#proof[
    By induction on the number of steps in the first derivation.

    #case[Case 0:]
    If there are zero steps, then $e = v$, and so $v STEP v$ by #sc[valBig].

    #case[Case $n + 1$:]
    $ e = e_1 step e_2 steps v $
    By the inductive hypothesis, $e_2 STEP v$.
    But then by @lem:step_small_big, $e_1 STEP v$.
]

== Inversion Lemmas

In order to complete the homework problems, you may use any of these lemmas without proof.

#lemma(title: "Bool Inversion")[
    If $Gamma tack v : Bool$ is a value, then either $v = True$ or $v = False$.
] <lem:bool-inv>
#lemma(title: "Int Inversion")[
    If $Gamma tack v : Int$ is a value, then $v$ is an integer literal.
] <lem:int-inv>
#lemma(title: "Atomic Inversion")[
    If $Gamma tack v : Atom$ is a value, then $v = Atomic(ident)$ for some identifier $ident$.
] <lem:atomic-inv>
#lemma(title: "Function Inversion")[
    If $Gamma tack v : Arr(tau_1, tau_2)$ is a value, then $v = Fun(f, x, tau_1, tau_2, e)$ for some $f$, $x$, and $e$.
] <lem:fun-inv>
#lemma(title: "List Inversion")[
    If $Gamma tack v : List(tau)$ is a value, then $v = Lst(tau, v_1\, dots\, v_n)$ with $n >= 0$, where all of the $v_i$ are values.
    If $n = 0$, then the list is empty.
] <lem:list-inv>
#lemma(title: "Times Inversion")[
    If $Gamma tack v : TProd(tau_1, tau_2)$, then there exist $v_1$ and $v_2$ such that $v = Pr(v_1, v_2)$, $Gamma tack v_1 : tau_1$, and $Gamma tack v_2 : tau_2$.
] <lem:times-inv>
#lemma(title: "Either Inversion")[
    If $Gamma tack v : Either(tau_1, tau_2)$, then there exist $v_2$ such that either $v = Inl(v_2, tau_2)$ and $Gamma tack v_2 : tau_1$, or $v = Inr(v_2, tau_1)$ and $Gamma tack v_2 : tau_2$.
] <lem:either-inv>

== Homework Problems

Prove the following two theorems below.
You may use any of the results above.

*Hint:* Use induction on the typing derivation.
See @thm:subst for an example.

#theorem(title: "Progress")[
    If $tack e : tau$ then either $e$ is a value, or there is an $e'$ such that $e step e'$.
]
#proof[
    // Your proof here.
]

#theorem(title: "Preservation")[
    If $Gamma tack e_1 : tau$ and $e_1 step e_2$, then $Gamma tack e_2 : tau$.
]
#proof[
    // Your proof here.
]
