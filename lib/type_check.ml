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

  |Pair (e1,e2) ->
    (match typeof gamma e1, typeof gamma e2 with
    | Some t1, Some t2 -> Some (Prod (t1,t2))
    | _ -> None)
    
  | Fst e ->
    (match typeof gamma e with
    | Some (Prod(t1,_)) -> Some t1
    | _ -> None)  
  
  | Snd e -> 
    (match typeof gamma e with
    | Some (Prod(_,t2)) -> Some t2
    | _ -> None)
  
  | List (t,es) -> if List.for_all (fun e -> typeof gamma e = Some t) es then Some (Lst t) else None
  | Cons (e1,e2) -> 
    (match typeof gamma e1, typeof gamma e2 with
    | Some t1, Some(Lst t2) when t1 = t2 -> Some (Lst t2)
    | _ -> None)
  
  | MatchList (e1, e2, x,y,e3) ->
    (match typeof gamma e1 with
    | Some (Lst t) -> 
      let new_gamma = add_type_binding x t gamma in
      let new_gamma = add_type_binding y (Lst t) new_gamma in
      (match typeof gamma e2, typeof new_gamma e3 with
      | Some t1, Some t2 when t1 = t2 -> Some t1
      | _ -> None)
    | _ -> None)
  
  | Left (e, t2) ->
    (match typeof gamma e with
    | Some t1 -> Some (Either (t1,t2))
    | None -> None)
  
  | Right (e,t1) ->
    (match typeof gamma e with
    |Some t2 -> Some (Either (t1,t2))
    | None -> None)
  
  | MatchEither (e1,x,e2,y,e3) ->
    (match typeof gamma e1 with
    | Some (Either (t1,t2)) -> 
      let left_gamma = add_type_binding x t1 gamma in
      let right_gamma = add_type_binding y t2 gamma in
      (match typeof left_gamma e2, typeof right_gamma e3 with
      | Some s1, Some s2 when s1 = s2 -> Some s1
      | _ -> None)
    | _ -> None)
  
  
  | Fun (f,x,t,s,e) ->
    let new_gamma = add_type_binding f (Arrow (t,s)) gamma in
    let new_gamma = add_type_binding x t new_gamma in
    if typeof new_gamma e = Some s then Some (Arrow(t,s)) else None

  | App (e1,e2) ->
    (match typeof gamma e1, typeof gamma e2 with
    | Some (Arrow (t,s)), Some t2 when t = t2 -> Some s
    |_ -> None)
  



(*Logic is alreayd built in typeof so all we have to do is call type of*)
let typecheck gamma e t = typeof gamma e = Some t
