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

let rec string_of_value v = 
  match v with
  | Value_Int n -> string_of_int n
  | Value_Bool b -> string_of_bool b
  | Value_Atom x -> "`" ^ x
  | Value_Pair (v1,v2) -> "`(" ^ string_of_value v1 ^ " . " ^ string_of_value v2 ^ ")"
  | Value_List (t,vs) -> 
    let type_string = Format.asprintf "%a" pretty_typ' t in
    "`[" ^ type_string ^ "](" ^ String.concat " " (List.map string_of_value vs) ^ ")"
  | Value_Left (v,t) -> 
    let type_string = Format.asprintf "%a" pretty_typ' t in
    "(left " ^ string_of_value v ^ " " ^ type_string ^ ")"
  | Value_Right (v,t) -> 
    let type_string = Format.asprintf "%a" pretty_typ' t in
    "(right " ^ type_string ^ " " ^ string_of_value v ^ ")"
  | Value_Closure _ -> "Abstracted"


let pretty_value' fmt v = Format.pp_print_string fmt (string_of_value v)
let pretty_value v = pretty_value' Format.std_formatter v
let empty_env = []
let add_binding x v e = (x,v) :: e
let lookup_binding x e = List.assoc_opt x e
let rec interpret env e = match e with
| Lit n -> Some (Value_Int n)
| True -> Some (Value_Bool true)
| False -> Some (Value_Bool false)
| Atomic x -> Some (Value_Atom x)
| Id x -> lookup_binding x env
| Binop (op,e1,e2) ->
  (match op, interpret env e1, interpret env e2 with
  | Plus, Some(Value_Int a), Some (Value_Int b) -> Some (Value_Int (a + b))
  | Minus, Some(Value_Int a), Some (Value_Int b) -> Some (Value_Int (a-b))
  | Times, Some(Value_Int a), Some (Value_Int b) -> Some (Value_Int (a*b))
  | Lt, Some(Value_Int a), Some (Value_Int b) -> Some (Value_Bool (a < b))
  | Eql, Some (Value_Int a), Some (Value_Int b) -> Some (Value_Bool (a=b))
  | Eq, Some (Value_Atom a), Some (Value_Atom b) -> Some (Value_Bool (a = b))
  | _ -> None)
| If (cond,e1,e2) ->
    (match interpret env cond with
    | Some (Value_Bool true) -> interpret env e1
    | Some (Value_Bool false) -> interpret env e2
    | _ -> None)
| Pair (e1,e2) -> 
  (match interpret env e1, interpret env e2 with
  | Some v1, Some v2 -> Some (Value_Pair (v1,v2))
  | _ -> None)
| Fst e ->
  (match interpret env e with
  | Some (Value_Pair (v1,_)) -> Some v1
  | _ -> None)
| Snd e -> 
  (match interpret env e with
  | Some (Value_Pair (_,v2)) -> Some v2
  | _ -> None)
| List (t, es) ->
  let rec eval_list es = 
    match es with
    | [] -> Some []
    | e :: rest -> 
      (match interpret env e with
      | None -> None
      | Some v ->
        (match eval_list rest with
        | Some vs -> Some (v :: vs)
        | None -> None)) 
    in
    (match eval_list es with
    | Some vs -> Some (Value_List (t,vs))
    | None -> None)
  
  | Cons (e1,e2) -> 
    (match interpret env e1, interpret env e2 with
    | Some v, Some (Value_List (t,vs)) ->
        Some (Value_List (t,v :: vs))
    | _ -> None)
  
  | MatchList (e1,e2,x,y,e3) ->
    (match interpret env e1 with
    | Some (Value_List (_,[])) -> interpret env e2
    | Some (Value_List (t, h :: tail)) -> 
      let new_env = add_binding x h env in
      let new_env = add_binding y (Value_List (t,tail)) new_env in

    interpret new_env e3
    | _ -> None)
    
    
| _ -> None

