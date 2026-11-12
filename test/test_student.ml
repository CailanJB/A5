(**************************************************************************)
(*                                                                        *)
(*                         CSE 505 - A5: Interpreter                      *)
(*                                                                        *)
(*                      Your test harness: the graded tests               *)
(*                                                                        *)
(*  TypeTester is applied to a type checker [T], and InterpTester to an   *)
(*  interpreter [I]; each returns your tests for it. On Autolab they are  *)
(*  applied to our correct implementations and to faulty ones.            *)
(*  DO NOT OPEN ANYTHING ELSE IN THIS FILE.                               *)
(*                                                                        *)
(**************************************************************************)

(* Do not edit: begin *)
open OUnit2
open Ruse
open Ast

module type Tests = sig
  val tests : OUnit2.test list
end

module TypeTester (T : Spec.TypeCheck) : Tests = struct
  (* Do not edit: end *)

  (* [type_of p] is the type of the program [p] under [T], or [None] if [p]
     does not parse or is ill-typed. *)
  let type_of p =
    match Parse.expr_of_string_err p with
    | None -> None
    | Some e -> T.typeof T.empty_tenv e

  let tests = []
end

(* Do not edit: begin *)
module InterpTester (I : Spec.Interp) : Tests = struct
  (* Do not edit: end *)

  (* [eval p] is the printed value of the program [p] under [I], or [None]
     if [p] does not parse or gets stuck. Compare values through
     [I.string_of_value] since [I.value] is abstract. *)
  let eval p =
    match Parse.expr_of_string_err p with
    | None -> None
    | Some e -> Option.map I.string_of_value (I.interpret I.empty_env e)

  let tests = []
end
