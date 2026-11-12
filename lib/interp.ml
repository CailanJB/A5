(**************************************************************************)
(*                                                                        *)
(*                         CSE 505 - A5: Interpreter                      *)
(*                                                                        *)
(*                            Your interpreter                            *)
(*                                                                        *)
(*  Replace every stub below. The specifications are in lib/spec.ml.      *)
(*                                                                        *)
(**************************************************************************)

open Ast

(* TODO: replace these two types with your own. *)
type value = unit
type env = unit

let string_of_value v = failwith "Unimplemented: string_of_value"
let pretty_value' fmt v = Format.pp_print_string fmt (string_of_value v)
let pretty_value v = pretty_value' Format.std_formatter v
let empty_env = ()
let add_binding x v e = failwith "Unimplemented: add_binding"
let lookup_binding x e = failwith "Unimplemented: lookup_binding"
let interpret env e = failwith "Unimplemented: interpret"
