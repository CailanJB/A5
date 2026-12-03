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
(* Vlaues will be a varaint that are the ype of the ruse expressions and env is an association list mapping variable namses to values
*)
type value = 
| Value_Int of int
| Value_Bool of bool
| Value_Atom of string
| Value_Pair of value * value
| Value_List of typ * value list
| Value_Left of value * typ
| Value_Right of value * typ
(*our closure relies on env so we use the and keyword since the two types depend on each other.*)
| Value_Closure of string * string * expr * env
and env =  (string * value) list

let string_of_value v = failwith "Unimplemented: string_of_value"
let pretty_value' fmt v = Format.pp_print_string fmt (string_of_value v)
let pretty_value v = pretty_value' Format.std_formatter v
let empty_env = []
let add_binding x v e = (x,v) :: e
let lookup_binding x e = List.assoc_opt x e
let interpret env e = failwith "Unimplemented: interpret"
