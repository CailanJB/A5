
(* The type of tokens. *)

type token = 
  | VAR of (string)
  | TYPEOF
  | TRUE
  | TIMES
  | TIC
  | STRING of (string)
  | SND
  | RIGHT
  | QUIT
  | PRINTAST
  | PLUS
  | OSQ
  | OPAREN
  | MIN
  | MATCH
  | LT
  | LOAD
  | LIST
  | LEFT
  | LAMBDA
  | INTTY
  | INTLIT of (int)
  | IF
  | FUN
  | FST
  | FALSE
  | EVAL
  | EQL
  | EQ
  | EOF
  | EITHER
  | DOT
  | DEF
  | CSQ
  | CPAREN
  | CONS
  | COMMA
  | COLON
  | CASE
  | BOOL
  | ATOM
  | ARROW

(* This exception is raised by the monolithic API functions. *)

exception Error

(* The monolithic API. *)

val typ: (Lexing.lexbuf -> token) -> Lexing.lexbuf -> (Ast.typ)

val prog: (Lexing.lexbuf -> token) -> Lexing.lexbuf -> (Ast.command list)

val expr: (Lexing.lexbuf -> token) -> Lexing.lexbuf -> (Ast.expr)

val com: (Lexing.lexbuf -> token) -> Lexing.lexbuf -> (Ast.command)

module MenhirInterpreter : sig
  
  (* The incremental API. *)
  
  include MenhirLib.IncrementalEngine.INCREMENTAL_ENGINE
    with type token = token
  
  (* The indexed type of terminal symbols. *)
  
  type _ terminal = 
    | T_error : unit terminal
    | T_VAR : (string) terminal
    | T_TYPEOF : unit terminal
    | T_TRUE : unit terminal
    | T_TIMES : unit terminal
    | T_TIC : unit terminal
    | T_STRING : (string) terminal
    | T_SND : unit terminal
    | T_RIGHT : unit terminal
    | T_QUIT : unit terminal
    | T_PRINTAST : unit terminal
    | T_PLUS : unit terminal
    | T_OSQ : unit terminal
    | T_OPAREN : unit terminal
    | T_MIN : unit terminal
    | T_MATCH : unit terminal
    | T_LT : unit terminal
    | T_LOAD : unit terminal
    | T_LIST : unit terminal
    | T_LEFT : unit terminal
    | T_LAMBDA : unit terminal
    | T_INTTY : unit terminal
    | T_INTLIT : (int) terminal
    | T_IF : unit terminal
    | T_FUN : unit terminal
    | T_FST : unit terminal
    | T_FALSE : unit terminal
    | T_EVAL : unit terminal
    | T_EQL : unit terminal
    | T_EQ : unit terminal
    | T_EOF : unit terminal
    | T_EITHER : unit terminal
    | T_DOT : unit terminal
    | T_DEF : unit terminal
    | T_CSQ : unit terminal
    | T_CPAREN : unit terminal
    | T_CONS : unit terminal
    | T_COMMA : unit terminal
    | T_COLON : unit terminal
    | T_CASE : unit terminal
    | T_BOOL : unit terminal
    | T_ATOM : unit terminal
    | T_ARROW : unit terminal
  
  (* The indexed type of nonterminal symbols. *)
  
  type _ nonterminal = 
    | N_typ : (Ast.typ) nonterminal
    | N_prog : (Ast.command list) nonterminal
    | N_param_list : ((string * Ast.typ) list) nonterminal
    | N_expr_list : (Ast.expr list) nonterminal
    | N_expr : (Ast.expr) nonterminal
    | N_com : (Ast.command) nonterminal
    | N_bop : (Ast.bop) nonterminal
  
  (* The inspection API. *)
  
  include MenhirLib.IncrementalEngine.INSPECTION
    with type 'a lr1state := 'a lr1state
    with type production := production
    with type 'a terminal := 'a terminal
    with type 'a nonterminal := 'a nonterminal
    with type 'a env := 'a env
  
end

(* The entry point(s) to the incremental API. *)

module Incremental : sig
  
  val typ: Lexing.position -> (Ast.typ) MenhirInterpreter.checkpoint
  
  val prog: Lexing.position -> (Ast.command list) MenhirInterpreter.checkpoint
  
  val expr: Lexing.position -> (Ast.expr) MenhirInterpreter.checkpoint
  
  val com: Lexing.position -> (Ast.command) MenhirInterpreter.checkpoint
  
end

(* The parse tables. *)

(* Warning: this submodule is undocumented. In the future,
   its type could change, or it could disappear altogether. *)

module Tables : MenhirLib.TableFormat.TABLES
  with type token = token
