(**************************************************************************)
(*                                                                        *)
(*                         CSE 505 - A5: Interpreter                      *)
(*                                                                        *)
(*                            Your type checker                           *)
(*                                                                        *)
(*  Replace every stub below. The specifications are in lib/spec.ml.      *)
(*                                                                        *)
(**************************************************************************)

open Ast

(* TODO: replace this type with your own. *)
type tenv = unit

let empty_tenv = ()
let add_type_binding x t gamma = failwith "Unimplemented: add_type_binding"
let lookup_type_binding x gamma = failwith "Unimplemented: lookup_type_binding"
let typeof gamma e = failwith "Unimplemented: typeof"
let typecheck gamma e t = failwith "Unimplemented: typecheck"
