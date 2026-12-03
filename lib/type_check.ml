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
(* Type env mapping: a dicitonary/association list will be used. where variable names get mapped to types
(x:int) would say x is mapped o an int*)
type tenv = (string * typ) list

let empty_tenv = []
let add_type_binding x t gamma = (x,t) :: gamma
(*We use the list.assoc_opt which looks up the type associated with the key x. gamma is the assoc list)
returns none if the variable does not exist*)
let lookup_type_binding x gamma = List.assoc_opt x gamma
let rec typeof gamma e = match e with
| Lit _ -> Some Int
| True -> Some Bool
| False -> Some Bool
| Atomic _ -> Some Atom
| Id x -> lookup_type_binding x gamma
| Binop(op,e1,e2) ->
  (match op, typeof gamma e1, typeof gamma e2 with
  | (Plus | Minus | Times), Some Int, Some Int -> Some Int
  | (Lt | Eql), Some Int, Some Int -> Some Bool
  | Eq, Some Atom, Some Atom -> Some Bool
  | _ -> None)

| If (cond,e1,e2) ->
  (match typeof gamma cond, typeof gamma e1, typeof gamma e2 with 
  | Some Bool, Some t1, Some t2 when t1 = t2 -> Some t1
  | _ -> None
  )
| _ -> None

let typecheck gamma e t = failwith "Unimplemented: typecheck"
