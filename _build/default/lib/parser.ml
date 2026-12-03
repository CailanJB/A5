
(* This generated code requires the following version of MenhirLib: *)

let () =
  MenhirLib.StaticVersion.require_20260209

module MenhirBasics = struct
  
  exception Error
  
  let _eRR =
    fun _s ->
      raise Error
  
  type token = 
    | VAR of 
# 2 "lib/parser.mly"
       (string)
# 20 "lib/parser.ml"
  
    | TYPEOF
    | TRUE
    | TIMES
    | TIC
    | STRING of 
# 40 "lib/parser.mly"
       (string)
# 29 "lib/parser.ml"
  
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
    | INTLIT of 
# 1 "lib/parser.mly"
       (int)
# 49 "lib/parser.ml"
  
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
  
end

include MenhirBasics

module Tables = struct
  
  include MenhirBasics
  
  let semantic_action =
    [|
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = _1;
          MenhirLib.EngineTypes.startp = _startpos__1_;
          MenhirLib.EngineTypes.endp = _endpos__1_;
          MenhirLib.EngineTypes.next = _menhir_stack;
        } = _menhir_stack in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__1_ in
        let _v : (Ast.bop) = 
# 93 "lib/parser.mly"
          ( Plus  )
# 98 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = _1;
          MenhirLib.EngineTypes.startp = _startpos__1_;
          MenhirLib.EngineTypes.endp = _endpos__1_;
          MenhirLib.EngineTypes.next = _menhir_stack;
        } = _menhir_stack in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__1_ in
        let _v : (Ast.bop) = 
# 94 "lib/parser.mly"
          ( Minus )
# 123 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = _1;
          MenhirLib.EngineTypes.startp = _startpos__1_;
          MenhirLib.EngineTypes.endp = _endpos__1_;
          MenhirLib.EngineTypes.next = _menhir_stack;
        } = _menhir_stack in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__1_ in
        let _v : (Ast.bop) = 
# 95 "lib/parser.mly"
          ( Times )
# 148 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = _1;
          MenhirLib.EngineTypes.startp = _startpos__1_;
          MenhirLib.EngineTypes.endp = _endpos__1_;
          MenhirLib.EngineTypes.next = _menhir_stack;
        } = _menhir_stack in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__1_ in
        let _v : (Ast.bop) = 
# 96 "lib/parser.mly"
          ( Lt    )
# 173 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = _1;
          MenhirLib.EngineTypes.startp = _startpos__1_;
          MenhirLib.EngineTypes.endp = _endpos__1_;
          MenhirLib.EngineTypes.next = _menhir_stack;
        } = _menhir_stack in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__1_ in
        let _v : (Ast.bop) = 
# 97 "lib/parser.mly"
          ( Eql   )
# 198 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = _1;
          MenhirLib.EngineTypes.startp = _startpos__1_;
          MenhirLib.EngineTypes.endp = _endpos__1_;
          MenhirLib.EngineTypes.next = _menhir_stack;
        } = _menhir_stack in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__1_ in
        let _v : (Ast.bop) = 
# 98 "lib/parser.mly"
          ( Eq    )
# 223 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = e;
          MenhirLib.EngineTypes.startp = _startpos_e_;
          MenhirLib.EngineTypes.endp = _endpos_e_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _menhir_s;
            MenhirLib.EngineTypes.semv = _1;
            MenhirLib.EngineTypes.startp = _startpos__1_;
            MenhirLib.EngineTypes.endp = _endpos__1_;
            MenhirLib.EngineTypes.next = _menhir_stack;
          };
        } = _menhir_stack in
        let e : (Ast.expr) = Obj.magic e in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos_e_ in
        let _v : (Ast.command) = 
# 101 "lib/parser.mly"
                           ( Ast.Typeof e   )
# 255 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = e;
          MenhirLib.EngineTypes.startp = _startpos_e_;
          MenhirLib.EngineTypes.endp = _endpos_e_;
          MenhirLib.EngineTypes.next = _menhir_stack;
        } = _menhir_stack in
        let e : (Ast.expr) = Obj.magic e in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos_e_ in
        let _endpos = _endpos_e_ in
        let _v : (Ast.command) = 
# 102 "lib/parser.mly"
                           ( Ast.Eval e     )
# 280 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = e;
          MenhirLib.EngineTypes.startp = _startpos_e_;
          MenhirLib.EngineTypes.endp = _endpos_e_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _menhir_s;
            MenhirLib.EngineTypes.semv = _1;
            MenhirLib.EngineTypes.startp = _startpos__1_;
            MenhirLib.EngineTypes.endp = _endpos__1_;
            MenhirLib.EngineTypes.next = _menhir_stack;
          };
        } = _menhir_stack in
        let e : (Ast.expr) = Obj.magic e in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos_e_ in
        let _v : (Ast.command) = 
# 103 "lib/parser.mly"
                           ( Ast.Eval e     )
# 312 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = e;
          MenhirLib.EngineTypes.startp = _startpos_e_;
          MenhirLib.EngineTypes.endp = _endpos_e_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _;
            MenhirLib.EngineTypes.semv = x;
            MenhirLib.EngineTypes.startp = _startpos_x_;
            MenhirLib.EngineTypes.endp = _endpos_x_;
            MenhirLib.EngineTypes.next = {
              MenhirLib.EngineTypes.state = _menhir_s;
              MenhirLib.EngineTypes.semv = _1;
              MenhirLib.EngineTypes.startp = _startpos__1_;
              MenhirLib.EngineTypes.endp = _endpos__1_;
              MenhirLib.EngineTypes.next = _menhir_stack;
            };
          };
        } = _menhir_stack in
        let e : (Ast.expr) = Obj.magic e in
        let x : 
# 2 "lib/parser.mly"
       (string)
# 346 "lib/parser.ml"
         = Obj.magic x in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos_e_ in
        let _v : (Ast.command) = 
# 104 "lib/parser.mly"
                           ( Ast.Def (x, e) )
# 355 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = e;
          MenhirLib.EngineTypes.startp = _startpos_e_;
          MenhirLib.EngineTypes.endp = _endpos_e_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _menhir_s;
            MenhirLib.EngineTypes.semv = _1;
            MenhirLib.EngineTypes.startp = _startpos__1_;
            MenhirLib.EngineTypes.endp = _endpos__1_;
            MenhirLib.EngineTypes.next = _menhir_stack;
          };
        } = _menhir_stack in
        let e : (Ast.expr) = Obj.magic e in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos_e_ in
        let _v : (Ast.command) = 
# 105 "lib/parser.mly"
                           ( Ast.PrintAST e )
# 387 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = s;
          MenhirLib.EngineTypes.startp = _startpos_s_;
          MenhirLib.EngineTypes.endp = _endpos_s_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _menhir_s;
            MenhirLib.EngineTypes.semv = _1;
            MenhirLib.EngineTypes.startp = _startpos__1_;
            MenhirLib.EngineTypes.endp = _endpos__1_;
            MenhirLib.EngineTypes.next = _menhir_stack;
          };
        } = _menhir_stack in
        let s : 
# 40 "lib/parser.mly"
       (string)
# 414 "lib/parser.ml"
         = Obj.magic s in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos_s_ in
        let _v : (Ast.command) = 
# 106 "lib/parser.mly"
                           ( Ast.Load s     )
# 423 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = _1;
          MenhirLib.EngineTypes.startp = _startpos__1_;
          MenhirLib.EngineTypes.endp = _endpos__1_;
          MenhirLib.EngineTypes.next = _menhir_stack;
        } = _menhir_stack in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__1_ in
        let _v : (Ast.command) = 
# 107 "lib/parser.mly"
                           ( Ast.QuitRepl   )
# 448 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = _5;
          MenhirLib.EngineTypes.startp = _startpos__5_;
          MenhirLib.EngineTypes.endp = _endpos__5_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _;
            MenhirLib.EngineTypes.semv = e2;
            MenhirLib.EngineTypes.startp = _startpos_e2_;
            MenhirLib.EngineTypes.endp = _endpos_e2_;
            MenhirLib.EngineTypes.next = {
              MenhirLib.EngineTypes.state = _;
              MenhirLib.EngineTypes.semv = e1;
              MenhirLib.EngineTypes.startp = _startpos_e1_;
              MenhirLib.EngineTypes.endp = _endpos_e1_;
              MenhirLib.EngineTypes.next = {
                MenhirLib.EngineTypes.state = _;
                MenhirLib.EngineTypes.semv = b;
                MenhirLib.EngineTypes.startp = _startpos_b_;
                MenhirLib.EngineTypes.endp = _endpos_b_;
                MenhirLib.EngineTypes.next = {
                  MenhirLib.EngineTypes.state = _menhir_s;
                  MenhirLib.EngineTypes.semv = _1;
                  MenhirLib.EngineTypes.startp = _startpos__1_;
                  MenhirLib.EngineTypes.endp = _endpos__1_;
                  MenhirLib.EngineTypes.next = _menhir_stack;
                };
              };
            };
          };
        } = _menhir_stack in
        let _5 : unit = Obj.magic _5 in
        let e2 : (Ast.expr) = Obj.magic e2 in
        let e1 : (Ast.expr) = Obj.magic e1 in
        let b : (Ast.bop) = Obj.magic b in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__5_ in
        let _v : (Ast.expr) = 
# 52 "lib/parser.mly"
                                                                                                                                             ( Binop (b, e1, e2)              )
# 501 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = _1;
          MenhirLib.EngineTypes.startp = _startpos__1_;
          MenhirLib.EngineTypes.endp = _endpos__1_;
          MenhirLib.EngineTypes.next = _menhir_stack;
        } = _menhir_stack in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__1_ in
        let _v : (Ast.expr) = 
# 53 "lib/parser.mly"
                                                                                                                                             ( True                           )
# 526 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = _1;
          MenhirLib.EngineTypes.startp = _startpos__1_;
          MenhirLib.EngineTypes.endp = _endpos__1_;
          MenhirLib.EngineTypes.next = _menhir_stack;
        } = _menhir_stack in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__1_ in
        let _v : (Ast.expr) = 
# 54 "lib/parser.mly"
                                                                                                                                             ( False                          )
# 551 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = n;
          MenhirLib.EngineTypes.startp = _startpos_n_;
          MenhirLib.EngineTypes.endp = _endpos_n_;
          MenhirLib.EngineTypes.next = _menhir_stack;
        } = _menhir_stack in
        let n : 
# 1 "lib/parser.mly"
       (int)
# 572 "lib/parser.ml"
         = Obj.magic n in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos_n_ in
        let _endpos = _endpos_n_ in
        let _v : (Ast.expr) = 
# 55 "lib/parser.mly"
                                                                                                                                             ( Lit n                          )
# 580 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = _6;
          MenhirLib.EngineTypes.startp = _startpos__6_;
          MenhirLib.EngineTypes.endp = _endpos__6_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _;
            MenhirLib.EngineTypes.semv = e3;
            MenhirLib.EngineTypes.startp = _startpos_e3_;
            MenhirLib.EngineTypes.endp = _endpos_e3_;
            MenhirLib.EngineTypes.next = {
              MenhirLib.EngineTypes.state = _;
              MenhirLib.EngineTypes.semv = e2;
              MenhirLib.EngineTypes.startp = _startpos_e2_;
              MenhirLib.EngineTypes.endp = _endpos_e2_;
              MenhirLib.EngineTypes.next = {
                MenhirLib.EngineTypes.state = _;
                MenhirLib.EngineTypes.semv = e1;
                MenhirLib.EngineTypes.startp = _startpos_e1_;
                MenhirLib.EngineTypes.endp = _endpos_e1_;
                MenhirLib.EngineTypes.next = {
                  MenhirLib.EngineTypes.state = _;
                  MenhirLib.EngineTypes.semv = _2;
                  MenhirLib.EngineTypes.startp = _startpos__2_;
                  MenhirLib.EngineTypes.endp = _endpos__2_;
                  MenhirLib.EngineTypes.next = {
                    MenhirLib.EngineTypes.state = _menhir_s;
                    MenhirLib.EngineTypes.semv = _1;
                    MenhirLib.EngineTypes.startp = _startpos__1_;
                    MenhirLib.EngineTypes.endp = _endpos__1_;
                    MenhirLib.EngineTypes.next = _menhir_stack;
                  };
                };
              };
            };
          };
        } = _menhir_stack in
        let _6 : unit = Obj.magic _6 in
        let e3 : (Ast.expr) = Obj.magic e3 in
        let e2 : (Ast.expr) = Obj.magic e2 in
        let e1 : (Ast.expr) = Obj.magic e1 in
        let _2 : unit = Obj.magic _2 in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__6_ in
        let _v : (Ast.expr) = 
# 56 "lib/parser.mly"
                                                                                                                                             ( If (e1, e2, e3)                )
# 640 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = _3;
          MenhirLib.EngineTypes.startp = _startpos__3_;
          MenhirLib.EngineTypes.endp = _endpos__3_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _;
            MenhirLib.EngineTypes.semv = es;
            MenhirLib.EngineTypes.startp = _startpos_es_;
            MenhirLib.EngineTypes.endp = _endpos_es_;
            MenhirLib.EngineTypes.next = {
              MenhirLib.EngineTypes.state = _menhir_s;
              MenhirLib.EngineTypes.semv = _1;
              MenhirLib.EngineTypes.startp = _startpos__1_;
              MenhirLib.EngineTypes.endp = _endpos__1_;
              MenhirLib.EngineTypes.next = _menhir_stack;
            };
          };
        } = _menhir_stack in
        let _3 : unit = Obj.magic _3 in
        let es : (Ast.expr list) = Obj.magic es in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__3_ in
        let _v : (Ast.expr) = 
# 57 "lib/parser.mly"
                                                                                                                                             ( Ast.smart_app es               )
# 679 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = _12;
          MenhirLib.EngineTypes.startp = _startpos__12_;
          MenhirLib.EngineTypes.endp = _endpos__12_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _;
            MenhirLib.EngineTypes.semv = e;
            MenhirLib.EngineTypes.startp = _startpos_e_;
            MenhirLib.EngineTypes.endp = _endpos_e_;
            MenhirLib.EngineTypes.next = {
              MenhirLib.EngineTypes.state = _;
              MenhirLib.EngineTypes.semv = _10;
              MenhirLib.EngineTypes.startp = _startpos__10_;
              MenhirLib.EngineTypes.endp = _endpos__10_;
              MenhirLib.EngineTypes.next = {
                MenhirLib.EngineTypes.state = _;
                MenhirLib.EngineTypes.semv = s;
                MenhirLib.EngineTypes.startp = _startpos_s_;
                MenhirLib.EngineTypes.endp = _endpos_s_;
                MenhirLib.EngineTypes.next = {
                  MenhirLib.EngineTypes.state = _;
                  MenhirLib.EngineTypes.semv = _8;
                  MenhirLib.EngineTypes.startp = _startpos__8_;
                  MenhirLib.EngineTypes.endp = _endpos__8_;
                  MenhirLib.EngineTypes.next = {
                    MenhirLib.EngineTypes.state = _;
                    MenhirLib.EngineTypes.semv = _7;
                    MenhirLib.EngineTypes.startp = _startpos__7_;
                    MenhirLib.EngineTypes.endp = _endpos__7_;
                    MenhirLib.EngineTypes.next = {
                      MenhirLib.EngineTypes.state = _;
                      MenhirLib.EngineTypes.semv = ps;
                      MenhirLib.EngineTypes.startp = _startpos_ps_;
                      MenhirLib.EngineTypes.endp = _endpos_ps_;
                      MenhirLib.EngineTypes.next = {
                        MenhirLib.EngineTypes.state = _;
                        MenhirLib.EngineTypes.semv = _5;
                        MenhirLib.EngineTypes.startp = _startpos__5_;
                        MenhirLib.EngineTypes.endp = _endpos__5_;
                        MenhirLib.EngineTypes.next = {
                          MenhirLib.EngineTypes.state = _;
                          MenhirLib.EngineTypes.semv = f;
                          MenhirLib.EngineTypes.startp = _startpos_f_;
                          MenhirLib.EngineTypes.endp = _endpos_f_;
                          MenhirLib.EngineTypes.next = {
                            MenhirLib.EngineTypes.state = _;
                            MenhirLib.EngineTypes.semv = _3;
                            MenhirLib.EngineTypes.startp = _startpos__3_;
                            MenhirLib.EngineTypes.endp = _endpos__3_;
                            MenhirLib.EngineTypes.next = {
                              MenhirLib.EngineTypes.state = _;
                              MenhirLib.EngineTypes.semv = _2;
                              MenhirLib.EngineTypes.startp = _startpos__2_;
                              MenhirLib.EngineTypes.endp = _endpos__2_;
                              MenhirLib.EngineTypes.next = {
                                MenhirLib.EngineTypes.state = _menhir_s;
                                MenhirLib.EngineTypes.semv = _1;
                                MenhirLib.EngineTypes.startp = _startpos__1_;
                                MenhirLib.EngineTypes.endp = _endpos__1_;
                                MenhirLib.EngineTypes.next = _menhir_stack;
                              };
                            };
                          };
                        };
                      };
                    };
                  };
                };
              };
            };
          };
        } = _menhir_stack in
        let _12 : unit = Obj.magic _12 in
        let e : (Ast.expr) = Obj.magic e in
        let _10 : unit = Obj.magic _10 in
        let s : (Ast.typ) = Obj.magic s in
        let _8 : unit = Obj.magic _8 in
        let _7 : unit = Obj.magic _7 in
        let ps : ((string * Ast.typ) list) = Obj.magic ps in
        let _5 : unit = Obj.magic _5 in
        let f : 
# 2 "lib/parser.mly"
       (string)
# 774 "lib/parser.ml"
         = Obj.magic f in
        let _3 : unit = Obj.magic _3 in
        let _2 : unit = Obj.magic _2 in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__12_ in
        let _v : (Ast.expr) = 
# 58 "lib/parser.mly"
                                                                                                                                             ( Ast.smart_fun f ps s e         )
# 785 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = _11;
          MenhirLib.EngineTypes.startp = _startpos__11_;
          MenhirLib.EngineTypes.endp = _endpos__11_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _;
            MenhirLib.EngineTypes.semv = e;
            MenhirLib.EngineTypes.startp = _startpos_e_;
            MenhirLib.EngineTypes.endp = _endpos_e_;
            MenhirLib.EngineTypes.next = {
              MenhirLib.EngineTypes.state = _;
              MenhirLib.EngineTypes.semv = _9;
              MenhirLib.EngineTypes.startp = _startpos__9_;
              MenhirLib.EngineTypes.endp = _endpos__9_;
              MenhirLib.EngineTypes.next = {
                MenhirLib.EngineTypes.state = _;
                MenhirLib.EngineTypes.semv = s;
                MenhirLib.EngineTypes.startp = _startpos_s_;
                MenhirLib.EngineTypes.endp = _endpos_s_;
                MenhirLib.EngineTypes.next = {
                  MenhirLib.EngineTypes.state = _;
                  MenhirLib.EngineTypes.semv = _7;
                  MenhirLib.EngineTypes.startp = _startpos__7_;
                  MenhirLib.EngineTypes.endp = _endpos__7_;
                  MenhirLib.EngineTypes.next = {
                    MenhirLib.EngineTypes.state = _;
                    MenhirLib.EngineTypes.semv = _6;
                    MenhirLib.EngineTypes.startp = _startpos__6_;
                    MenhirLib.EngineTypes.endp = _endpos__6_;
                    MenhirLib.EngineTypes.next = {
                      MenhirLib.EngineTypes.state = _;
                      MenhirLib.EngineTypes.semv = ps;
                      MenhirLib.EngineTypes.startp = _startpos_ps_;
                      MenhirLib.EngineTypes.endp = _endpos_ps_;
                      MenhirLib.EngineTypes.next = {
                        MenhirLib.EngineTypes.state = _;
                        MenhirLib.EngineTypes.semv = _4;
                        MenhirLib.EngineTypes.startp = _startpos__4_;
                        MenhirLib.EngineTypes.endp = _endpos__4_;
                        MenhirLib.EngineTypes.next = {
                          MenhirLib.EngineTypes.state = _;
                          MenhirLib.EngineTypes.semv = _3;
                          MenhirLib.EngineTypes.startp = _startpos__3_;
                          MenhirLib.EngineTypes.endp = _endpos__3_;
                          MenhirLib.EngineTypes.next = {
                            MenhirLib.EngineTypes.state = _;
                            MenhirLib.EngineTypes.semv = _2;
                            MenhirLib.EngineTypes.startp = _startpos__2_;
                            MenhirLib.EngineTypes.endp = _endpos__2_;
                            MenhirLib.EngineTypes.next = {
                              MenhirLib.EngineTypes.state = _menhir_s;
                              MenhirLib.EngineTypes.semv = _1;
                              MenhirLib.EngineTypes.startp = _startpos__1_;
                              MenhirLib.EngineTypes.endp = _endpos__1_;
                              MenhirLib.EngineTypes.next = _menhir_stack;
                            };
                          };
                        };
                      };
                    };
                  };
                };
              };
            };
          };
        } = _menhir_stack in
        let _11 : unit = Obj.magic _11 in
        let e : (Ast.expr) = Obj.magic e in
        let _9 : unit = Obj.magic _9 in
        let s : (Ast.typ) = Obj.magic s in
        let _7 : unit = Obj.magic _7 in
        let _6 : unit = Obj.magic _6 in
        let ps : ((string * Ast.typ) list) = Obj.magic ps in
        let _4 : unit = Obj.magic _4 in
        let _3 : unit = Obj.magic _3 in
        let _2 : unit = Obj.magic _2 in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__11_ in
        let _v : (Ast.expr) = 
# 59 "lib/parser.mly"
                                                                                                                                             ( Ast.smart_fun "_" ps s e       )
# 880 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = _7;
          MenhirLib.EngineTypes.startp = _startpos__7_;
          MenhirLib.EngineTypes.endp = _endpos__7_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _;
            MenhirLib.EngineTypes.semv = es;
            MenhirLib.EngineTypes.startp = _startpos_es_;
            MenhirLib.EngineTypes.endp = _endpos_es_;
            MenhirLib.EngineTypes.next = {
              MenhirLib.EngineTypes.state = _;
              MenhirLib.EngineTypes.semv = _5;
              MenhirLib.EngineTypes.startp = _startpos__5_;
              MenhirLib.EngineTypes.endp = _endpos__5_;
              MenhirLib.EngineTypes.next = {
                MenhirLib.EngineTypes.state = _;
                MenhirLib.EngineTypes.semv = _4;
                MenhirLib.EngineTypes.startp = _startpos__4_;
                MenhirLib.EngineTypes.endp = _endpos__4_;
                MenhirLib.EngineTypes.next = {
                  MenhirLib.EngineTypes.state = _;
                  MenhirLib.EngineTypes.semv = t;
                  MenhirLib.EngineTypes.startp = _startpos_t_;
                  MenhirLib.EngineTypes.endp = _endpos_t_;
                  MenhirLib.EngineTypes.next = {
                    MenhirLib.EngineTypes.state = _;
                    MenhirLib.EngineTypes.semv = _2;
                    MenhirLib.EngineTypes.startp = _startpos__2_;
                    MenhirLib.EngineTypes.endp = _endpos__2_;
                    MenhirLib.EngineTypes.next = {
                      MenhirLib.EngineTypes.state = _menhir_s;
                      MenhirLib.EngineTypes.semv = _1;
                      MenhirLib.EngineTypes.startp = _startpos__1_;
                      MenhirLib.EngineTypes.endp = _endpos__1_;
                      MenhirLib.EngineTypes.next = _menhir_stack;
                    };
                  };
                };
              };
            };
          };
        } = _menhir_stack in
        let _7 : unit = Obj.magic _7 in
        let es : (Ast.expr list) = Obj.magic es in
        let _5 : unit = Obj.magic _5 in
        let _4 : unit = Obj.magic _4 in
        let t : (Ast.typ) = Obj.magic t in
        let _2 : unit = Obj.magic _2 in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__7_ in
        let _v : (Ast.expr) = 
# 60 "lib/parser.mly"
                                                                                                                                             ( List (t, es)                   )
# 947 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = _5;
          MenhirLib.EngineTypes.startp = _startpos__5_;
          MenhirLib.EngineTypes.endp = _endpos__5_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _;
            MenhirLib.EngineTypes.semv = e2;
            MenhirLib.EngineTypes.startp = _startpos_e2_;
            MenhirLib.EngineTypes.endp = _endpos_e2_;
            MenhirLib.EngineTypes.next = {
              MenhirLib.EngineTypes.state = _;
              MenhirLib.EngineTypes.semv = e1;
              MenhirLib.EngineTypes.startp = _startpos_e1_;
              MenhirLib.EngineTypes.endp = _endpos_e1_;
              MenhirLib.EngineTypes.next = {
                MenhirLib.EngineTypes.state = _;
                MenhirLib.EngineTypes.semv = _2;
                MenhirLib.EngineTypes.startp = _startpos__2_;
                MenhirLib.EngineTypes.endp = _endpos__2_;
                MenhirLib.EngineTypes.next = {
                  MenhirLib.EngineTypes.state = _menhir_s;
                  MenhirLib.EngineTypes.semv = _1;
                  MenhirLib.EngineTypes.startp = _startpos__1_;
                  MenhirLib.EngineTypes.endp = _endpos__1_;
                  MenhirLib.EngineTypes.next = _menhir_stack;
                };
              };
            };
          };
        } = _menhir_stack in
        let _5 : unit = Obj.magic _5 in
        let e2 : (Ast.expr) = Obj.magic e2 in
        let e1 : (Ast.expr) = Obj.magic e1 in
        let _2 : unit = Obj.magic _2 in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__5_ in
        let _v : (Ast.expr) = 
# 61 "lib/parser.mly"
                                                                                                                                             ( Cons (e1, e2)                  )
# 1000 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = _14;
          MenhirLib.EngineTypes.startp = _startpos__14_;
          MenhirLib.EngineTypes.endp = _endpos__14_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _;
            MenhirLib.EngineTypes.semv = _13;
            MenhirLib.EngineTypes.startp = _startpos__13_;
            MenhirLib.EngineTypes.endp = _endpos__13_;
            MenhirLib.EngineTypes.next = {
              MenhirLib.EngineTypes.state = _;
              MenhirLib.EngineTypes.semv = e3;
              MenhirLib.EngineTypes.startp = _startpos_e3_;
              MenhirLib.EngineTypes.endp = _endpos_e3_;
              MenhirLib.EngineTypes.next = {
                MenhirLib.EngineTypes.state = _;
                MenhirLib.EngineTypes.semv = _11;
                MenhirLib.EngineTypes.startp = _startpos__11_;
                MenhirLib.EngineTypes.endp = _endpos__11_;
                MenhirLib.EngineTypes.next = {
                  MenhirLib.EngineTypes.state = _;
                  MenhirLib.EngineTypes.semv = y;
                  MenhirLib.EngineTypes.startp = _startpos_y_;
                  MenhirLib.EngineTypes.endp = _endpos_y_;
                  MenhirLib.EngineTypes.next = {
                    MenhirLib.EngineTypes.state = _;
                    MenhirLib.EngineTypes.semv = x;
                    MenhirLib.EngineTypes.startp = _startpos_x_;
                    MenhirLib.EngineTypes.endp = _endpos_x_;
                    MenhirLib.EngineTypes.next = {
                      MenhirLib.EngineTypes.state = _;
                      MenhirLib.EngineTypes.semv = _8;
                      MenhirLib.EngineTypes.startp = _startpos__8_;
                      MenhirLib.EngineTypes.endp = _endpos__8_;
                      MenhirLib.EngineTypes.next = {
                        MenhirLib.EngineTypes.state = _;
                        MenhirLib.EngineTypes.semv = _7;
                        MenhirLib.EngineTypes.startp = _startpos__7_;
                        MenhirLib.EngineTypes.endp = _endpos__7_;
                        MenhirLib.EngineTypes.next = {
                          MenhirLib.EngineTypes.state = _;
                          MenhirLib.EngineTypes.semv = _6;
                          MenhirLib.EngineTypes.startp = _startpos__6_;
                          MenhirLib.EngineTypes.endp = _endpos__6_;
                          MenhirLib.EngineTypes.next = {
                            MenhirLib.EngineTypes.state = _;
                            MenhirLib.EngineTypes.semv = e2;
                            MenhirLib.EngineTypes.startp = _startpos_e2_;
                            MenhirLib.EngineTypes.endp = _endpos_e2_;
                            MenhirLib.EngineTypes.next = {
                              MenhirLib.EngineTypes.state = _;
                              MenhirLib.EngineTypes.semv = _4;
                              MenhirLib.EngineTypes.startp = _startpos__4_;
                              MenhirLib.EngineTypes.endp = _endpos__4_;
                              MenhirLib.EngineTypes.next = {
                                MenhirLib.EngineTypes.state = _;
                                MenhirLib.EngineTypes.semv = e1;
                                MenhirLib.EngineTypes.startp = _startpos_e1_;
                                MenhirLib.EngineTypes.endp = _endpos_e1_;
                                MenhirLib.EngineTypes.next = {
                                  MenhirLib.EngineTypes.state = _;
                                  MenhirLib.EngineTypes.semv = _2;
                                  MenhirLib.EngineTypes.startp = _startpos__2_;
                                  MenhirLib.EngineTypes.endp = _endpos__2_;
                                  MenhirLib.EngineTypes.next = {
                                    MenhirLib.EngineTypes.state = _menhir_s;
                                    MenhirLib.EngineTypes.semv = _1;
                                    MenhirLib.EngineTypes.startp = _startpos__1_;
                                    MenhirLib.EngineTypes.endp = _endpos__1_;
                                    MenhirLib.EngineTypes.next = _menhir_stack;
                                  };
                                };
                              };
                            };
                          };
                        };
                      };
                    };
                  };
                };
              };
            };
          };
        } = _menhir_stack in
        let _14 : unit = Obj.magic _14 in
        let _13 : unit = Obj.magic _13 in
        let e3 : (Ast.expr) = Obj.magic e3 in
        let _11 : unit = Obj.magic _11 in
        let y : 
# 2 "lib/parser.mly"
       (string)
# 1103 "lib/parser.ml"
         = Obj.magic y in
        let x : 
# 2 "lib/parser.mly"
       (string)
# 1108 "lib/parser.ml"
         = Obj.magic x in
        let _8 : unit = Obj.magic _8 in
        let _7 : unit = Obj.magic _7 in
        let _6 : unit = Obj.magic _6 in
        let e2 : (Ast.expr) = Obj.magic e2 in
        let _4 : unit = Obj.magic _4 in
        let e1 : (Ast.expr) = Obj.magic e1 in
        let _2 : unit = Obj.magic _2 in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__14_ in
        let _v : (Ast.expr) = 
# 62 "lib/parser.mly"
                                                                                                                                             ( MatchList (e1, e2, x, y, e3)   )
# 1124 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = _6;
          MenhirLib.EngineTypes.startp = _startpos__6_;
          MenhirLib.EngineTypes.endp = _endpos__6_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _;
            MenhirLib.EngineTypes.semv = e2;
            MenhirLib.EngineTypes.startp = _startpos_e2_;
            MenhirLib.EngineTypes.endp = _endpos_e2_;
            MenhirLib.EngineTypes.next = {
              MenhirLib.EngineTypes.state = _;
              MenhirLib.EngineTypes.semv = _4;
              MenhirLib.EngineTypes.startp = _startpos__4_;
              MenhirLib.EngineTypes.endp = _endpos__4_;
              MenhirLib.EngineTypes.next = {
                MenhirLib.EngineTypes.state = _;
                MenhirLib.EngineTypes.semv = e1;
                MenhirLib.EngineTypes.startp = _startpos_e1_;
                MenhirLib.EngineTypes.endp = _endpos_e1_;
                MenhirLib.EngineTypes.next = {
                  MenhirLib.EngineTypes.state = _;
                  MenhirLib.EngineTypes.semv = _2;
                  MenhirLib.EngineTypes.startp = _startpos__2_;
                  MenhirLib.EngineTypes.endp = _endpos__2_;
                  MenhirLib.EngineTypes.next = {
                    MenhirLib.EngineTypes.state = _menhir_s;
                    MenhirLib.EngineTypes.semv = _1;
                    MenhirLib.EngineTypes.startp = _startpos__1_;
                    MenhirLib.EngineTypes.endp = _endpos__1_;
                    MenhirLib.EngineTypes.next = _menhir_stack;
                  };
                };
              };
            };
          };
        } = _menhir_stack in
        let _6 : unit = Obj.magic _6 in
        let e2 : (Ast.expr) = Obj.magic e2 in
        let _4 : unit = Obj.magic _4 in
        let e1 : (Ast.expr) = Obj.magic e1 in
        let _2 : unit = Obj.magic _2 in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__6_ in
        let _v : (Ast.expr) = 
# 63 "lib/parser.mly"
                                                                                                                                             ( Pair(e1, e2)                   )
# 1184 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = _4;
          MenhirLib.EngineTypes.startp = _startpos__4_;
          MenhirLib.EngineTypes.endp = _endpos__4_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _;
            MenhirLib.EngineTypes.semv = e;
            MenhirLib.EngineTypes.startp = _startpos_e_;
            MenhirLib.EngineTypes.endp = _endpos_e_;
            MenhirLib.EngineTypes.next = {
              MenhirLib.EngineTypes.state = _;
              MenhirLib.EngineTypes.semv = _2;
              MenhirLib.EngineTypes.startp = _startpos__2_;
              MenhirLib.EngineTypes.endp = _endpos__2_;
              MenhirLib.EngineTypes.next = {
                MenhirLib.EngineTypes.state = _menhir_s;
                MenhirLib.EngineTypes.semv = _1;
                MenhirLib.EngineTypes.startp = _startpos__1_;
                MenhirLib.EngineTypes.endp = _endpos__1_;
                MenhirLib.EngineTypes.next = _menhir_stack;
              };
            };
          };
        } = _menhir_stack in
        let _4 : unit = Obj.magic _4 in
        let e : (Ast.expr) = Obj.magic e in
        let _2 : unit = Obj.magic _2 in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__4_ in
        let _v : (Ast.expr) = 
# 64 "lib/parser.mly"
                                                                                                                                             ( Fst e                          )
# 1230 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = _4;
          MenhirLib.EngineTypes.startp = _startpos__4_;
          MenhirLib.EngineTypes.endp = _endpos__4_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _;
            MenhirLib.EngineTypes.semv = e;
            MenhirLib.EngineTypes.startp = _startpos_e_;
            MenhirLib.EngineTypes.endp = _endpos_e_;
            MenhirLib.EngineTypes.next = {
              MenhirLib.EngineTypes.state = _;
              MenhirLib.EngineTypes.semv = _2;
              MenhirLib.EngineTypes.startp = _startpos__2_;
              MenhirLib.EngineTypes.endp = _endpos__2_;
              MenhirLib.EngineTypes.next = {
                MenhirLib.EngineTypes.state = _menhir_s;
                MenhirLib.EngineTypes.semv = _1;
                MenhirLib.EngineTypes.startp = _startpos__1_;
                MenhirLib.EngineTypes.endp = _endpos__1_;
                MenhirLib.EngineTypes.next = _menhir_stack;
              };
            };
          };
        } = _menhir_stack in
        let _4 : unit = Obj.magic _4 in
        let e : (Ast.expr) = Obj.magic e in
        let _2 : unit = Obj.magic _2 in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__4_ in
        let _v : (Ast.expr) = 
# 65 "lib/parser.mly"
                                                                                                                                             ( Snd e                          )
# 1276 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = _5;
          MenhirLib.EngineTypes.startp = _startpos__5_;
          MenhirLib.EngineTypes.endp = _endpos__5_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _;
            MenhirLib.EngineTypes.semv = t;
            MenhirLib.EngineTypes.startp = _startpos_t_;
            MenhirLib.EngineTypes.endp = _endpos_t_;
            MenhirLib.EngineTypes.next = {
              MenhirLib.EngineTypes.state = _;
              MenhirLib.EngineTypes.semv = e;
              MenhirLib.EngineTypes.startp = _startpos_e_;
              MenhirLib.EngineTypes.endp = _endpos_e_;
              MenhirLib.EngineTypes.next = {
                MenhirLib.EngineTypes.state = _;
                MenhirLib.EngineTypes.semv = _2;
                MenhirLib.EngineTypes.startp = _startpos__2_;
                MenhirLib.EngineTypes.endp = _endpos__2_;
                MenhirLib.EngineTypes.next = {
                  MenhirLib.EngineTypes.state = _menhir_s;
                  MenhirLib.EngineTypes.semv = _1;
                  MenhirLib.EngineTypes.startp = _startpos__1_;
                  MenhirLib.EngineTypes.endp = _endpos__1_;
                  MenhirLib.EngineTypes.next = _menhir_stack;
                };
              };
            };
          };
        } = _menhir_stack in
        let _5 : unit = Obj.magic _5 in
        let t : (Ast.typ) = Obj.magic t in
        let e : (Ast.expr) = Obj.magic e in
        let _2 : unit = Obj.magic _2 in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__5_ in
        let _v : (Ast.expr) = 
# 66 "lib/parser.mly"
                                                                                                                                             ( Left (e, t)                    )
# 1329 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = _5;
          MenhirLib.EngineTypes.startp = _startpos__5_;
          MenhirLib.EngineTypes.endp = _endpos__5_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _;
            MenhirLib.EngineTypes.semv = e;
            MenhirLib.EngineTypes.startp = _startpos_e_;
            MenhirLib.EngineTypes.endp = _endpos_e_;
            MenhirLib.EngineTypes.next = {
              MenhirLib.EngineTypes.state = _;
              MenhirLib.EngineTypes.semv = t;
              MenhirLib.EngineTypes.startp = _startpos_t_;
              MenhirLib.EngineTypes.endp = _endpos_t_;
              MenhirLib.EngineTypes.next = {
                MenhirLib.EngineTypes.state = _;
                MenhirLib.EngineTypes.semv = _2;
                MenhirLib.EngineTypes.startp = _startpos__2_;
                MenhirLib.EngineTypes.endp = _endpos__2_;
                MenhirLib.EngineTypes.next = {
                  MenhirLib.EngineTypes.state = _menhir_s;
                  MenhirLib.EngineTypes.semv = _1;
                  MenhirLib.EngineTypes.startp = _startpos__1_;
                  MenhirLib.EngineTypes.endp = _endpos__1_;
                  MenhirLib.EngineTypes.next = _menhir_stack;
                };
              };
            };
          };
        } = _menhir_stack in
        let _5 : unit = Obj.magic _5 in
        let e : (Ast.expr) = Obj.magic e in
        let t : (Ast.typ) = Obj.magic t in
        let _2 : unit = Obj.magic _2 in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__5_ in
        let _v : (Ast.expr) = 
# 67 "lib/parser.mly"
                                                                                                                                             ( Right (e, t)                   )
# 1382 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = _16;
          MenhirLib.EngineTypes.startp = _startpos__16_;
          MenhirLib.EngineTypes.endp = _endpos__16_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _;
            MenhirLib.EngineTypes.semv = _15;
            MenhirLib.EngineTypes.startp = _startpos__15_;
            MenhirLib.EngineTypes.endp = _endpos__15_;
            MenhirLib.EngineTypes.next = {
              MenhirLib.EngineTypes.state = _;
              MenhirLib.EngineTypes.semv = e3;
              MenhirLib.EngineTypes.startp = _startpos_e3_;
              MenhirLib.EngineTypes.endp = _endpos_e3_;
              MenhirLib.EngineTypes.next = {
                MenhirLib.EngineTypes.state = _;
                MenhirLib.EngineTypes.semv = _13;
                MenhirLib.EngineTypes.startp = _startpos__13_;
                MenhirLib.EngineTypes.endp = _endpos__13_;
                MenhirLib.EngineTypes.next = {
                  MenhirLib.EngineTypes.state = _;
                  MenhirLib.EngineTypes.semv = y;
                  MenhirLib.EngineTypes.startp = _startpos_y_;
                  MenhirLib.EngineTypes.endp = _endpos_y_;
                  MenhirLib.EngineTypes.next = {
                    MenhirLib.EngineTypes.state = _;
                    MenhirLib.EngineTypes.semv = _11;
                    MenhirLib.EngineTypes.startp = _startpos__11_;
                    MenhirLib.EngineTypes.endp = _endpos__11_;
                    MenhirLib.EngineTypes.next = {
                      MenhirLib.EngineTypes.state = _;
                      MenhirLib.EngineTypes.semv = _10;
                      MenhirLib.EngineTypes.startp = _startpos__10_;
                      MenhirLib.EngineTypes.endp = _endpos__10_;
                      MenhirLib.EngineTypes.next = {
                        MenhirLib.EngineTypes.state = _;
                        MenhirLib.EngineTypes.semv = _9;
                        MenhirLib.EngineTypes.startp = _startpos__9_;
                        MenhirLib.EngineTypes.endp = _endpos__9_;
                        MenhirLib.EngineTypes.next = {
                          MenhirLib.EngineTypes.state = _;
                          MenhirLib.EngineTypes.semv = e2;
                          MenhirLib.EngineTypes.startp = _startpos_e2_;
                          MenhirLib.EngineTypes.endp = _endpos_e2_;
                          MenhirLib.EngineTypes.next = {
                            MenhirLib.EngineTypes.state = _;
                            MenhirLib.EngineTypes.semv = _7;
                            MenhirLib.EngineTypes.startp = _startpos__7_;
                            MenhirLib.EngineTypes.endp = _endpos__7_;
                            MenhirLib.EngineTypes.next = {
                              MenhirLib.EngineTypes.state = _;
                              MenhirLib.EngineTypes.semv = x;
                              MenhirLib.EngineTypes.startp = _startpos_x_;
                              MenhirLib.EngineTypes.endp = _endpos_x_;
                              MenhirLib.EngineTypes.next = {
                                MenhirLib.EngineTypes.state = _;
                                MenhirLib.EngineTypes.semv = _5;
                                MenhirLib.EngineTypes.startp = _startpos__5_;
                                MenhirLib.EngineTypes.endp = _endpos__5_;
                                MenhirLib.EngineTypes.next = {
                                  MenhirLib.EngineTypes.state = _;
                                  MenhirLib.EngineTypes.semv = _4;
                                  MenhirLib.EngineTypes.startp = _startpos__4_;
                                  MenhirLib.EngineTypes.endp = _endpos__4_;
                                  MenhirLib.EngineTypes.next = {
                                    MenhirLib.EngineTypes.state = _;
                                    MenhirLib.EngineTypes.semv = e1;
                                    MenhirLib.EngineTypes.startp = _startpos_e1_;
                                    MenhirLib.EngineTypes.endp = _endpos_e1_;
                                    MenhirLib.EngineTypes.next = {
                                      MenhirLib.EngineTypes.state = _;
                                      MenhirLib.EngineTypes.semv = _2;
                                      MenhirLib.EngineTypes.startp = _startpos__2_;
                                      MenhirLib.EngineTypes.endp = _endpos__2_;
                                      MenhirLib.EngineTypes.next = {
                                        MenhirLib.EngineTypes.state = _menhir_s;
                                        MenhirLib.EngineTypes.semv = _1;
                                        MenhirLib.EngineTypes.startp = _startpos__1_;
                                        MenhirLib.EngineTypes.endp = _endpos__1_;
                                        MenhirLib.EngineTypes.next = _menhir_stack;
                                      };
                                    };
                                  };
                                };
                              };
                            };
                          };
                        };
                      };
                    };
                  };
                };
              };
            };
          };
        } = _menhir_stack in
        let _16 : unit = Obj.magic _16 in
        let _15 : unit = Obj.magic _15 in
        let e3 : (Ast.expr) = Obj.magic e3 in
        let _13 : unit = Obj.magic _13 in
        let y : 
# 2 "lib/parser.mly"
       (string)
# 1497 "lib/parser.ml"
         = Obj.magic y in
        let _11 : unit = Obj.magic _11 in
        let _10 : unit = Obj.magic _10 in
        let _9 : unit = Obj.magic _9 in
        let e2 : (Ast.expr) = Obj.magic e2 in
        let _7 : unit = Obj.magic _7 in
        let x : 
# 2 "lib/parser.mly"
       (string)
# 1507 "lib/parser.ml"
         = Obj.magic x in
        let _5 : unit = Obj.magic _5 in
        let _4 : unit = Obj.magic _4 in
        let e1 : (Ast.expr) = Obj.magic e1 in
        let _2 : unit = Obj.magic _2 in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__16_ in
        let _v : (Ast.expr) = 
# 68 "lib/parser.mly"
                                                                                                                                             ( MatchEither (e1, x, e2, y, e3) )
# 1520 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = x;
          MenhirLib.EngineTypes.startp = _startpos_x_;
          MenhirLib.EngineTypes.endp = _endpos_x_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _menhir_s;
            MenhirLib.EngineTypes.semv = _1;
            MenhirLib.EngineTypes.startp = _startpos__1_;
            MenhirLib.EngineTypes.endp = _endpos__1_;
            MenhirLib.EngineTypes.next = _menhir_stack;
          };
        } = _menhir_stack in
        let x : 
# 2 "lib/parser.mly"
       (string)
# 1547 "lib/parser.ml"
         = Obj.magic x in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos_x_ in
        let _v : (Ast.expr) = 
# 69 "lib/parser.mly"
                                                                                                                                             ( Atomic x                       )
# 1556 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = x;
          MenhirLib.EngineTypes.startp = _startpos_x_;
          MenhirLib.EngineTypes.endp = _endpos_x_;
          MenhirLib.EngineTypes.next = _menhir_stack;
        } = _menhir_stack in
        let x : 
# 2 "lib/parser.mly"
       (string)
# 1577 "lib/parser.ml"
         = Obj.magic x in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos_x_ in
        let _endpos = _endpos_x_ in
        let _v : (Ast.expr) = 
# 70 "lib/parser.mly"
                                                                                                                                             ( Id x                           )
# 1585 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = es;
          MenhirLib.EngineTypes.startp = _startpos_es_;
          MenhirLib.EngineTypes.endp = _endpos_es_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _menhir_s;
            MenhirLib.EngineTypes.semv = e;
            MenhirLib.EngineTypes.startp = _startpos_e_;
            MenhirLib.EngineTypes.endp = _endpos_e_;
            MenhirLib.EngineTypes.next = _menhir_stack;
          };
        } = _menhir_stack in
        let es : (Ast.expr list) = Obj.magic es in
        let e : (Ast.expr) = Obj.magic e in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos_e_ in
        let _endpos = _endpos_es_ in
        let _v : (Ast.expr list) = 
# 78 "lib/parser.mly"
                            (e :: es)
# 1617 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let _menhir_s = _menhir_env.MenhirLib.EngineTypes.current in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _endpos = _startpos in
        let _v : (Ast.expr list) = 
# 79 "lib/parser.mly"
   ([])
# 1635 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = ps;
          MenhirLib.EngineTypes.startp = _startpos_ps_;
          MenhirLib.EngineTypes.endp = _endpos_ps_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _;
            MenhirLib.EngineTypes.semv = _4;
            MenhirLib.EngineTypes.startp = _startpos__4_;
            MenhirLib.EngineTypes.endp = _endpos__4_;
            MenhirLib.EngineTypes.next = {
              MenhirLib.EngineTypes.state = _;
              MenhirLib.EngineTypes.semv = t;
              MenhirLib.EngineTypes.startp = _startpos_t_;
              MenhirLib.EngineTypes.endp = _endpos_t_;
              MenhirLib.EngineTypes.next = {
                MenhirLib.EngineTypes.state = _;
                MenhirLib.EngineTypes.semv = _2;
                MenhirLib.EngineTypes.startp = _startpos__2_;
                MenhirLib.EngineTypes.endp = _endpos__2_;
                MenhirLib.EngineTypes.next = {
                  MenhirLib.EngineTypes.state = _menhir_s;
                  MenhirLib.EngineTypes.semv = x;
                  MenhirLib.EngineTypes.startp = _startpos_x_;
                  MenhirLib.EngineTypes.endp = _endpos_x_;
                  MenhirLib.EngineTypes.next = _menhir_stack;
                };
              };
            };
          };
        } = _menhir_stack in
        let ps : ((string * Ast.typ) list) = Obj.magic ps in
        let _4 : unit = Obj.magic _4 in
        let t : (Ast.typ) = Obj.magic t in
        let _2 : unit = Obj.magic _2 in
        let x : 
# 2 "lib/parser.mly"
       (string)
# 1684 "lib/parser.ml"
         = Obj.magic x in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos_x_ in
        let _endpos = _endpos_ps_ in
        let _v : ((string * Ast.typ) list) = 
# 73 "lib/parser.mly"
                                                  ((x,t) :: ps)
# 1692 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = t;
          MenhirLib.EngineTypes.startp = _startpos_t_;
          MenhirLib.EngineTypes.endp = _endpos_t_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _;
            MenhirLib.EngineTypes.semv = _2;
            MenhirLib.EngineTypes.startp = _startpos__2_;
            MenhirLib.EngineTypes.endp = _endpos__2_;
            MenhirLib.EngineTypes.next = {
              MenhirLib.EngineTypes.state = _menhir_s;
              MenhirLib.EngineTypes.semv = x;
              MenhirLib.EngineTypes.startp = _startpos_x_;
              MenhirLib.EngineTypes.endp = _endpos_x_;
              MenhirLib.EngineTypes.next = _menhir_stack;
            };
          };
        } = _menhir_stack in
        let t : (Ast.typ) = Obj.magic t in
        let _2 : unit = Obj.magic _2 in
        let x : 
# 2 "lib/parser.mly"
       (string)
# 1727 "lib/parser.ml"
         = Obj.magic x in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos_x_ in
        let _endpos = _endpos_t_ in
        let _v : ((string * Ast.typ) list) = 
# 74 "lib/parser.mly"
                          ([(x, t)])
# 1735 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let _menhir_s = _menhir_env.MenhirLib.EngineTypes.current in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _endpos = _startpos in
        let _v : ((string * Ast.typ) list) = 
# 75 "lib/parser.mly"
  ([])
# 1753 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = cs;
          MenhirLib.EngineTypes.startp = _startpos_cs_;
          MenhirLib.EngineTypes.endp = _endpos_cs_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _menhir_s;
            MenhirLib.EngineTypes.semv = c;
            MenhirLib.EngineTypes.startp = _startpos_c_;
            MenhirLib.EngineTypes.endp = _endpos_c_;
            MenhirLib.EngineTypes.next = _menhir_stack;
          };
        } = _menhir_stack in
        let cs : (Ast.command list) = Obj.magic cs in
        let c : (Ast.command) = Obj.magic c in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos_c_ in
        let _endpos = _endpos_cs_ in
        let _v : (Ast.command list) = 
# 110 "lib/parser.mly"
                       (c :: cs)
# 1785 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = _1;
          MenhirLib.EngineTypes.startp = _startpos__1_;
          MenhirLib.EngineTypes.endp = _endpos__1_;
          MenhirLib.EngineTypes.next = _menhir_stack;
        } = _menhir_stack in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__1_ in
        let _v : (Ast.command list) = 
# 111 "lib/parser.mly"
        ([])
# 1810 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = _1;
          MenhirLib.EngineTypes.startp = _startpos__1_;
          MenhirLib.EngineTypes.endp = _endpos__1_;
          MenhirLib.EngineTypes.next = _menhir_stack;
        } = _menhir_stack in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__1_ in
        let _v : (Ast.typ) = 
# 83 "lib/parser.mly"
                                                ( Int             )
# 1835 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = _1;
          MenhirLib.EngineTypes.startp = _startpos__1_;
          MenhirLib.EngineTypes.endp = _endpos__1_;
          MenhirLib.EngineTypes.next = _menhir_stack;
        } = _menhir_stack in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__1_ in
        let _v : (Ast.typ) = 
# 84 "lib/parser.mly"
                                                ( Bool            )
# 1860 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = _1;
          MenhirLib.EngineTypes.startp = _startpos__1_;
          MenhirLib.EngineTypes.endp = _endpos__1_;
          MenhirLib.EngineTypes.next = _menhir_stack;
        } = _menhir_stack in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__1_ in
        let _v : (Ast.typ) = 
# 85 "lib/parser.mly"
                                                ( Atom            )
# 1885 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = _5;
          MenhirLib.EngineTypes.startp = _startpos__5_;
          MenhirLib.EngineTypes.endp = _endpos__5_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _;
            MenhirLib.EngineTypes.semv = t2;
            MenhirLib.EngineTypes.startp = _startpos_t2_;
            MenhirLib.EngineTypes.endp = _endpos_t2_;
            MenhirLib.EngineTypes.next = {
              MenhirLib.EngineTypes.state = _;
              MenhirLib.EngineTypes.semv = t1;
              MenhirLib.EngineTypes.startp = _startpos_t1_;
              MenhirLib.EngineTypes.endp = _endpos_t1_;
              MenhirLib.EngineTypes.next = {
                MenhirLib.EngineTypes.state = _;
                MenhirLib.EngineTypes.semv = _2;
                MenhirLib.EngineTypes.startp = _startpos__2_;
                MenhirLib.EngineTypes.endp = _endpos__2_;
                MenhirLib.EngineTypes.next = {
                  MenhirLib.EngineTypes.state = _menhir_s;
                  MenhirLib.EngineTypes.semv = _1;
                  MenhirLib.EngineTypes.startp = _startpos__1_;
                  MenhirLib.EngineTypes.endp = _endpos__1_;
                  MenhirLib.EngineTypes.next = _menhir_stack;
                };
              };
            };
          };
        } = _menhir_stack in
        let _5 : unit = Obj.magic _5 in
        let t2 : (Ast.typ) = Obj.magic t2 in
        let t1 : (Ast.typ) = Obj.magic t1 in
        let _2 : unit = Obj.magic _2 in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__5_ in
        let _v : (Ast.typ) = 
# 86 "lib/parser.mly"
                                                ( Prod (t1, t2)   )
# 1938 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = _5;
          MenhirLib.EngineTypes.startp = _startpos__5_;
          MenhirLib.EngineTypes.endp = _endpos__5_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _;
            MenhirLib.EngineTypes.semv = t2;
            MenhirLib.EngineTypes.startp = _startpos_t2_;
            MenhirLib.EngineTypes.endp = _endpos_t2_;
            MenhirLib.EngineTypes.next = {
              MenhirLib.EngineTypes.state = _;
              MenhirLib.EngineTypes.semv = t1;
              MenhirLib.EngineTypes.startp = _startpos_t1_;
              MenhirLib.EngineTypes.endp = _endpos_t1_;
              MenhirLib.EngineTypes.next = {
                MenhirLib.EngineTypes.state = _;
                MenhirLib.EngineTypes.semv = _2;
                MenhirLib.EngineTypes.startp = _startpos__2_;
                MenhirLib.EngineTypes.endp = _endpos__2_;
                MenhirLib.EngineTypes.next = {
                  MenhirLib.EngineTypes.state = _menhir_s;
                  MenhirLib.EngineTypes.semv = _1;
                  MenhirLib.EngineTypes.startp = _startpos__1_;
                  MenhirLib.EngineTypes.endp = _endpos__1_;
                  MenhirLib.EngineTypes.next = _menhir_stack;
                };
              };
            };
          };
        } = _menhir_stack in
        let _5 : unit = Obj.magic _5 in
        let t2 : (Ast.typ) = Obj.magic t2 in
        let t1 : (Ast.typ) = Obj.magic t1 in
        let _2 : unit = Obj.magic _2 in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__5_ in
        let _v : (Ast.typ) = 
# 87 "lib/parser.mly"
                                                ( Either (t1, t2) )
# 1991 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = _5;
          MenhirLib.EngineTypes.startp = _startpos__5_;
          MenhirLib.EngineTypes.endp = _endpos__5_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _;
            MenhirLib.EngineTypes.semv = t2;
            MenhirLib.EngineTypes.startp = _startpos_t2_;
            MenhirLib.EngineTypes.endp = _endpos_t2_;
            MenhirLib.EngineTypes.next = {
              MenhirLib.EngineTypes.state = _;
              MenhirLib.EngineTypes.semv = t1;
              MenhirLib.EngineTypes.startp = _startpos_t1_;
              MenhirLib.EngineTypes.endp = _endpos_t1_;
              MenhirLib.EngineTypes.next = {
                MenhirLib.EngineTypes.state = _;
                MenhirLib.EngineTypes.semv = _2;
                MenhirLib.EngineTypes.startp = _startpos__2_;
                MenhirLib.EngineTypes.endp = _endpos__2_;
                MenhirLib.EngineTypes.next = {
                  MenhirLib.EngineTypes.state = _menhir_s;
                  MenhirLib.EngineTypes.semv = _1;
                  MenhirLib.EngineTypes.startp = _startpos__1_;
                  MenhirLib.EngineTypes.endp = _endpos__1_;
                  MenhirLib.EngineTypes.next = _menhir_stack;
                };
              };
            };
          };
        } = _menhir_stack in
        let _5 : unit = Obj.magic _5 in
        let t2 : (Ast.typ) = Obj.magic t2 in
        let t1 : (Ast.typ) = Obj.magic t1 in
        let _2 : unit = Obj.magic _2 in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__5_ in
        let _v : (Ast.typ) = 
# 88 "lib/parser.mly"
                                                ( Arrow (t1, t2)  )
# 2044 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = _4;
          MenhirLib.EngineTypes.startp = _startpos__4_;
          MenhirLib.EngineTypes.endp = _endpos__4_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _;
            MenhirLib.EngineTypes.semv = t;
            MenhirLib.EngineTypes.startp = _startpos_t_;
            MenhirLib.EngineTypes.endp = _endpos_t_;
            MenhirLib.EngineTypes.next = {
              MenhirLib.EngineTypes.state = _;
              MenhirLib.EngineTypes.semv = _2;
              MenhirLib.EngineTypes.startp = _startpos__2_;
              MenhirLib.EngineTypes.endp = _endpos__2_;
              MenhirLib.EngineTypes.next = {
                MenhirLib.EngineTypes.state = _menhir_s;
                MenhirLib.EngineTypes.semv = _1;
                MenhirLib.EngineTypes.startp = _startpos__1_;
                MenhirLib.EngineTypes.endp = _endpos__1_;
                MenhirLib.EngineTypes.next = _menhir_stack;
              };
            };
          };
        } = _menhir_stack in
        let _4 : unit = Obj.magic _4 in
        let t : (Ast.typ) = Obj.magic t in
        let _2 : unit = Obj.magic _2 in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__4_ in
        let _v : (Ast.typ) = 
# 89 "lib/parser.mly"
                                                ( Ast.Lst t       )
# 2090 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
      (fun _menhir_env ->
        let _menhir_stack = _menhir_env.MenhirLib.EngineTypes.stack in
        let {
          MenhirLib.EngineTypes.state = _;
          MenhirLib.EngineTypes.semv = _3;
          MenhirLib.EngineTypes.startp = _startpos__3_;
          MenhirLib.EngineTypes.endp = _endpos__3_;
          MenhirLib.EngineTypes.next = {
            MenhirLib.EngineTypes.state = _;
            MenhirLib.EngineTypes.semv = t;
            MenhirLib.EngineTypes.startp = _startpos_t_;
            MenhirLib.EngineTypes.endp = _endpos_t_;
            MenhirLib.EngineTypes.next = {
              MenhirLib.EngineTypes.state = _menhir_s;
              MenhirLib.EngineTypes.semv = _1;
              MenhirLib.EngineTypes.startp = _startpos__1_;
              MenhirLib.EngineTypes.endp = _endpos__1_;
              MenhirLib.EngineTypes.next = _menhir_stack;
            };
          };
        } = _menhir_stack in
        let _3 : unit = Obj.magic _3 in
        let t : (Ast.typ) = Obj.magic t in
        let _1 : unit = Obj.magic _1 in
        let _endpos__0_ = _menhir_stack.MenhirLib.EngineTypes.endp in
        let _startpos = _startpos__1_ in
        let _endpos = _endpos__3_ in
        let _v : (Ast.typ) = 
# 90 "lib/parser.mly"
                                                ( t               )
# 2129 "lib/parser.ml"
         in
        {
          MenhirLib.EngineTypes.state = _menhir_s;
          MenhirLib.EngineTypes.semv = Obj.repr _v;
          MenhirLib.EngineTypes.startp = _startpos;
          MenhirLib.EngineTypes.endp = _endpos;
          MenhirLib.EngineTypes.next = _menhir_stack;
        });
    |]
  
  let terminal_count =
    43
  
  let token2terminal : token -> int =
    fun _tok ->
      match _tok with
      | VAR _ ->
          1
      | TYPEOF ->
          2
      | TRUE ->
          3
      | TIMES ->
          4
      | TIC ->
          5
      | STRING _ ->
          6
      | SND ->
          7
      | RIGHT ->
          8
      | QUIT ->
          9
      | PRINTAST ->
          10
      | PLUS ->
          11
      | OSQ ->
          12
      | OPAREN ->
          13
      | MIN ->
          14
      | MATCH ->
          15
      | LT ->
          16
      | LOAD ->
          17
      | LIST ->
          18
      | LEFT ->
          19
      | LAMBDA ->
          20
      | INTTY ->
          21
      | INTLIT _ ->
          22
      | IF ->
          23
      | FUN ->
          24
      | FST ->
          25
      | FALSE ->
          26
      | EVAL ->
          27
      | EQL ->
          28
      | EQ ->
          29
      | EOF ->
          30
      | EITHER ->
          31
      | DOT ->
          32
      | DEF ->
          33
      | CSQ ->
          34
      | CPAREN ->
          35
      | CONS ->
          36
      | COMMA ->
          37
      | COLON ->
          38
      | CASE ->
          39
      | BOOL ->
          40
      | ATOM ->
          41
      | ARROW ->
          42
  
  let error_terminal =
    0
  
  let token2value : token -> Obj.t =
    fun _tok ->
      match _tok with
      | VAR _v ->
          Obj.repr (_v : 
# 2 "lib/parser.mly"
       (string)
# 2241 "lib/parser.ml"
          )
      | TYPEOF ->
          Obj.repr ()
      | TRUE ->
          Obj.repr ()
      | TIMES ->
          Obj.repr ()
      | TIC ->
          Obj.repr ()
      | STRING _v ->
          Obj.repr (_v : 
# 40 "lib/parser.mly"
       (string)
# 2255 "lib/parser.ml"
          )
      | SND ->
          Obj.repr ()
      | RIGHT ->
          Obj.repr ()
      | QUIT ->
          Obj.repr ()
      | PRINTAST ->
          Obj.repr ()
      | PLUS ->
          Obj.repr ()
      | OSQ ->
          Obj.repr ()
      | OPAREN ->
          Obj.repr ()
      | MIN ->
          Obj.repr ()
      | MATCH ->
          Obj.repr ()
      | LT ->
          Obj.repr ()
      | LOAD ->
          Obj.repr ()
      | LIST ->
          Obj.repr ()
      | LEFT ->
          Obj.repr ()
      | LAMBDA ->
          Obj.repr ()
      | INTTY ->
          Obj.repr ()
      | INTLIT _v ->
          Obj.repr (_v : 
# 1 "lib/parser.mly"
       (int)
# 2291 "lib/parser.ml"
          )
      | IF ->
          Obj.repr ()
      | FUN ->
          Obj.repr ()
      | FST ->
          Obj.repr ()
      | FALSE ->
          Obj.repr ()
      | EVAL ->
          Obj.repr ()
      | EQL ->
          Obj.repr ()
      | EQ ->
          Obj.repr ()
      | EOF ->
          Obj.repr ()
      | EITHER ->
          Obj.repr ()
      | DOT ->
          Obj.repr ()
      | DEF ->
          Obj.repr ()
      | CSQ ->
          Obj.repr ()
      | CPAREN ->
          Obj.repr ()
      | CONS ->
          Obj.repr ()
      | COMMA ->
          Obj.repr ()
      | COLON ->
          Obj.repr ()
      | CASE ->
          Obj.repr ()
      | BOOL ->
          Obj.repr ()
      | ATOM ->
          Obj.repr ()
      | ARROW ->
          Obj.repr ()
  
  let default_reduction =
    "\000$\000\019\000#\000\000\000,-.\000\000/\000\0002\000\000\0000\000\000\0001\0003\000\000\000$\019\000#\000\000\000\000\000\007\000\021\020\000\031\000\000\000!\005\006\000\000\000\000\000\000\000\000\000\000\000\000\028\b\000\000\000 \000\000\000\000\000\000\000'\000\000\000\000\000\000\025\000\000\000\000\022\000\000\000\000\000\000\000\000\000\000\024\000\000\030\t\n\000\000\000\027\000\000\000\000\000\000\000\000\000\000\000\000\000\000\"\000\023\000%\000\000\000\018\000\026\000\000\000\000\029\000\026\000\000\000\000\029\000\000\000\031\000\000\000!\000\000\000\000\000\000\000\000\000\000\000\000\028\000\000\000 \000\000\000\000\000\000\000\000\000\025\000\000\000\000\022\000\000\000\000\000\000\000\000\000\000\024\000\000\030\000\000\000\027\000\000\000\000\000\000\000\000\000\000\000\000\000\000\"\000\023\000\000\000\018\021\020\011\017\000\015\000\016\000\r\000\000\014\012\001\000\002\000\000\011\017\000\015\000\016\000\r+\000\000\014\003\012\000*\000\000\000\000\000/\000\0002\000\000\0000\000\000\0001\0003,-.\004"
  
  let[@inline] default_reduction =
    fun i ->
      MenhirLib.PackedIntArray.get8 default_reduction i
  
  let error =
    "tdB0@\000\000\000\000\000\001P\016\b\128\000\000\000\000\000\000\004\000\192\000\000\000\000\000\000\000\000\000\001\001\000\0000@! \b\007\000\004\004\000\000\192\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000@@\000\012\000\000\000\000 \000\000\000\000\000\000\000  \000\006\000\000\000\000\016\000\000\000\000\000\000\000\016\016\000\003\000\002\002\000\000`\000\000\000\001\000\000\000\000\000\000\000\001\001\000\0000\000  \000\006\000\000\000\000\016\000\000\000\000\000\000\000\000\000\000@\000\000\000\000\000\000\000\000\000\002\000\000\b\000\000\000\021\001\000\136\004\000\000\000\000\000\000\000\000\000\000\000\b\001\128\000\000\000\000\000\000\000\000\000\002\002\000\000`\000\000\000\002\000\000\b\000\000\000\021\001\000\136\004\002\236\188\223`\200\000\000\000\000\000\n\128\128D\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\001\000\000\000\000\000\000\000\001\001\000\0002\160 \017\000\000\000\000\000\000\016\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\005@@\"\000\000\000\b\000\000\000\021\001\000\136\000\000\000\000\000\000\128\000\004\000\000\000\000\000\128\000\000\001\000\000\000\000\000 \000\000\000\000\000\000\000\000\001\000\168\b\004@\000\000\000\000\000\004\000\000\000\000\000\128\000\000\000\000\000\000\000\000\000\000\001P\016\b\128\000\000\002\002\000\000`\000\000\000\001\000\000\000\000\000\000\000\001\000\000\000\000\000 \000\000\000@\000\000\000\016\000\000\000\000\000@\000\016\016\000\003\000\000\000\000\n\004\000\000\000\001\000\000\000\000\000\000\000\000\000\000\004\000\000\000\000\000\016\000\004\004\000\000\192\000\000\000\002\001P\016\b\128\000\000\000\000\000\b\000\000\000\000\000\000\168\b\004@\000\021\001\000\136\000\002\160 \017\000\000\000\000\000\000\016\000\000\000\000\000\000\000\016\000\000\000 \000\000\000\000\000\000@\000\000\000\128\000\000\000 \000\000\000\000\004\000\000\000\000\000\016\000\004\004\000\000\192\000\000\000\002\001P\016\b\128\000\000\000\000\000\b\000\000\000\000\000\000\168\b\004@\000\000\000\000\000\004\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\001P\016\b\128\000*\002\001\016\000\000\000\000\000\001\000\000\000\000\000\000\021\001\000\136\000\000\000 \000\000\000\000\004\000\000\000\b\000\000\000\000\000\000\000\000\000@*\002\001\016\000\000\000\000\000\001\000\000\b\000\000\000\000\001\000\000\000\002\000\000\000\000\000\000\000\000\000\016\n\128\128D\000\000\000\000\000\000@\000\000\000\000\b\000\000\000\000\000\000\000\000\000\000 \000\000\000\000\000\002\160 \017\000\128\000\000\000\000\000\n\128\128D\000\001P\016\b\128\000\000\000\000\000\b\000\000\000\000\000\000\000\000\000\000 \000\000\000\000\000\002\160 \017\000\000\000\000\000\000\128\n\128\128D\000\000\000\000\000\000@\000\000\000\000\000\000\000\000\000\001\000\000\000\000\000\000\021\001\000\136\000\000\000\000\000\004\000T\004\002 \000\000\000\000\000\002\000\000\000\000\000\000.\203\205\246\012\133@@\"\000\000\000\000\000\000 \000\000\000\000\000\000\000  \000\006T\004\002 \000\000\000\000\000\002\000\000\000\000\000\000*\002\001\016\000\000\000@\000\000\000\168\b\004@\000\000\000\000\000\004\000\000 \000\000\000\000\004\000\000\000\b\000\000\000\000\001\000\000\000\000\000\000\000\000\000\b\005@@\"\000\000\000\000\000\000 \000\000\000\000\004\000\000\000\000\000\000T\004\002 \000\000\000\128\128\000\024\000\000\000\000@\000\000\000\000\000\000\000@\000\000\000\000\b\000\000\000\016\000\000\000\004\000\000\000\000\000\128\000\000\000\000\002\000\000\128\128\000\024\000\000\000\000@*\002\001\016\000\000\000\000\000\001\000\000\000\000\000\000\021\001\000\136\000\002\160 \017\000\000T\004\002 \000\000\000\000\000\002\000\000\000\000\000\000\000\002\000\000\000\004\000\000\000\000\000\000\b\000\000\000\016\000\000\000\004\000\000\000\000\000\128\000\000\000\000\002\000\000\128\128\000\024\000\000\000\000@*\002\001\016\000\000\000\000\000\001\000\000\000\000\000\000\021\001\000\136\000\000\000\000\000\000\128\000\000\000\000\000\n\128\128D\000\001P\016\b\128\000\000\000\000\000\b\000\000\000\000\000\000\168\b\004@\000\000\001\000\000\000\000\000 \000\000\000@\000\000\000\000\000\000\000\000\002\001P\016\b\128\000\000\000\000\000\b\000\000@\000\000\000\000\b\000\000\000\016\000\000\000\000\000\000\000\000\000\128T\004\002 \000\000\000\000\000\002\000\000\000\000\000@\000\000\000\000\000\000\000\000\000\001\000\000\000\000\000\000\021\001\000\136\000\002\160 \017\000\000\000\000\000\000\016\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\021\001\000\136\000\000\000\000\000\000\000\002\000\000\000\000\000\000\000\000\000\001P\016\b\128\000\000\000\000\000\000\004\000\000\000\000\000\168\b\004@\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\n\128\128D\000\000\000\000\000\000\000:2!\025 \005@@\"\000\000\000\000\000\000\000\000\000\000\000\000\002\160 \017\000\000\000\000\000\000\000\000@\000\000\000\000\000\000\000\000\000*\002\001\016\000\000\000\000\000\000\000\000\000\000\000\000\016\000\000\000\000\002\160 \017\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000:2!\025 \000\000\000\000\000\000\000\b\b\000\001\130\001\t\000@8\000  \000\006\000\004\004\000\000\192\000\000\000\002\000\000\000\000\000\000\000\002\002\000\000`\000\000\000\001\000\000\000\000\000\000\000\001\001\000\0000\000  \000\006\000\000\000\000\016\000\000\000\000\000\000\000\016\016\000\003\000\002\002\000\000`\000\000\000\001\000\000\000\000\000\000\000\000\000\000\004\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
  
  let[@inline] error =
    fun i ->
      MenhirLib.PackedIntArray.get1 error i
  
  let[@inline] error =
    fun i j ->
      error (43 * i + j)
  
  let start =
    4
  
  let action_displacement =
    "\000\150\000\000\000\150\000\000\000R\000\000\000\170\000\170\000\170\000\000\000\000\000\000\000\170\000=\000\000\000\170\000\176\000\000\000\170\000\170\000\232\000\000\000\170\000\170\001\n\000\000\001\018\000\000\000\244\001H\000\003\000\000\000\000\000p\000\000\000\170\001F\001r\000\003\000\003\000\000\000\003\000\000\000\000\000`\000\000\000\170\000\003\000\164\000\000\000\000\000\000\000\003\000\248\000\003\000\216\000\234\001\b\001\"\001(\000\230\000\003\000\236\000\238\000\000\000\000\000\003\000\170\000\250\000\000\001.\0012\000\020\001\024\000\170\000\t\000\020\000\000\001\024\001\020\000\170\001\016\000\003\000\170\000\000\000\003\000\003\000\003\000\192\000\000\000\198\001d\000l\000\020\000\022\001,\000\170\0016\000\003\001:\000\000\000\003\001<\000\000\000\000\000\000\000\003\000\003\001B\000\000\000\003\001`\001t\001p\001*\000\003\001J\001T\001x\001j\001$\000\003\000%\000\031\000\000\000\002\000\000\000\003\000\000\000\003\000\003\0008\000\000\000X\000\000\000\003\000l\000\003\000p\000\000\000\144\000\000\000\003\000\162\000\003\000\158\000\000\000H\000\003\000\172\000\000\000\170\000\003\000\178\000\000\000\003\000\240\000\003\000\198\000\244\000\250\001\020\001\022\000\212\000\003\000\202\000\214\000\000\000\003\000\170\000\218\000\000\000\232\000\230\000\020\000\224\000\220\000\170\000\168\000\003\000\166\000\000\000\003\000\003\000\003\000\234\000\000\000\184\000\206\000\172\000\020\000z\000r\000\170\000\240\000\003\000\244\000\000\000\003\000\246\000\000\000\003\000\003\000\248\000\000\000\003\001(\001*\001D\001>\000\003\001\004\001d\001\\\001r\001@\000\003\001\b\001\"\000\000\001\012\000\000\000\003\000\003\001\014\000\000\000\000\000\000\000\000\000\000\000\150\000\000\001P\000\000\000\150\000\000\001X\000\150\000\000\000\000\000\000\000\150\000\000\000\003\000\003\000\000\000\000\000\003\000\000\0000\000\000\000\003\000\000\000\000\000^\000\003\000\000\000\000\000\000\000\003\000\000\000j\000\138\000\170\000\170\000\194\000\000\000\170\000\174\000\000\000\170\000\170\000\160\000\000\000\170\000\170\000\\\000\000\000F\000\000\000\000\000\000\000\000\000\000"
  
  let[@inline] action_displacement =
    fun i ->
      MenhirLib.PackedIntArray.get16 action_displacement i
  
  let action_data =
    "\000~\003\210\000\130\000\162\000\134\000:\000\166\000\186\003\218\003\222\000\202\001&\000\158\000\206\000\210\001\006\003\230\001\238\001\n\001\026\001\242\000\170\001V\001j\001\150\000\174\003\238\001\162\001\166\003\247\003\234\000\157\003\250\0012\000\149\001\170\001\250\000~\001\186\000\130\000\162\000\134\000\023\002R\002^\000\161\001~\000\202\003\254\000\158\000\206\002n\001\006\000\026\002:\002\162\002\178\000\138\000\170\002\218\002\238\003\026\000\174\002\018\001\162\001\166\004\026\001v\000\142\002\030\004_\000\149\003&\004\030\004c\0036\000\007\000\n\000\015\002\026\000\018\004W\000\030\000\182\003\151\003\154\002&\004.\002N\000\"\000&\002.\003\162\004g\004k\003\006\003\002\003\139\000\030\002\250\004:\003\143\003\170\000>\002\246\002\242\000&\0027\003\178\000*\000.\004J\001n\002B\002K\004G\000J\000\198\002\215\002\206\001R\002[\0047\000F\002k\000*\000.\000Z\002\186\002\182\000\230\001f\004+\002v\002~\002\130\002\154\000\218\002\134\002\138\002\142\002\146\002\159\000\226\002\175\000\234\000\238\002\194\002\198\000\242\000\246\000V\002\235\000\254\001\002\003\014\000v\003\023\003#\0033\001\022\003>\003B\003F\001\030\003R\001\"\003j\000f\003w\003\135\001J\000n\003\182\003\167\001>\001B\000z\001*\001r\003o\001\230\001\226\001\218\001\206\001\202\003^\003Z\001\130\001\194\001\138\003V\001\146\001\158\003J\003b\001\182\000\150\000\154\001\198\001\214\001\222"
  
  let[@inline] action_data =
    fun i ->
      MenhirLib.PackedIntArray.get16 action_data i
  
  let[@inline] action =
    fun i j ->
      let k = MenhirLib.RowDisplacementDecode.decode (action_displacement i) in
      action_data (k + j)
  
  let lhs =
    "2\016\170\170\170\153\153\153\152\136\136\136\136\136\136\136\136\136wfeTDDD@"
  
  let[@inline] lhs =
    fun i ->
      MenhirLib.PackedIntArray.get4 lhs i
  
  let goto_displacement =
    "\016\000v\000\000\000j\184@\000\000\000\150\000\000\132\000\000\144f\000\000x\176\000\000\000\000\000\000\026\000\000\000\000\156\000\000\022\004\000\"\000\000\000\000\136\162\000\000\000\000N\000l\000\000\000\000\000\000j\000\000\000\000,v\000\000\000\000H\000J\000J\000\000\000>\0002\000\000\182R*\000\000\000\000\000\014\000\000\192\000\146\000\000\190\000\000\000\000\144\186\000\000\188\000\000\000\000\150\000\000\000\000\000\003\000\000\000\000\000\r\000$>\000\000\000\000<\0000\000\000\000\000z\000\164\000\000\005\130\000\000|\166\000\000J\000\134\000\000\000\000\000\000V\000\000\000\\p\000\000\000\000\174\000\000\146\000f\000\000\174`\140\000\000\000\000\000^\000\000\186\000T\000\000\172\000\000Xd\000\000P\000\000\000\000H\000\000\000\000\000r\000\000\000\000\000L\132\000\000\000\000\000\000\030\000\000\000:\000\000\180\000\000\000x\000\0114\000\000&\000\000\000\160\000\000\000~\000\000\000\012\000H\166\164$\000\0000\000\0006(\000\000\162\160\000\000\000\000\000\000\000\000"
  
  let[@inline] goto_displacement =
    fun i ->
      MenhirLib.PackedIntArray.get8 goto_displacement i
  
  let goto_data =
    "\001\002\000\129\000\128\001\003\001\004\000\221\000\128\000{\000\223\000~\000\128\001\005\000\130\000_\001\003\001\004\000\240\000\241\000\134\000\128\000\141\000\128\001\n\000\232\001\017\000-\000\131\000\249\001\r\000Y\000D\001\016\000\139\000T\000\246\000R\000\r\000\236\000\137\000\132\001\028\000L\000O\000N\000\212\000\157\000\224\0006\000\207\000X\000\197\000\166\000\203\000\192\000\170\000\021\000\185\000\029\000\204\000\181\000\171\000?\0008\000E\000\024\000\218\000\153\000\229\000\243\000\144\000\017\001\001\0000\000\150\000\225\000\159\000\020\000\179\000\186\000\014\000l\000d\000%\000u\001\021\001\020\001\t\001\023\000\253\0001\000\146\000\154\000\025\000\176\000\200\000\184\000\027\000\195\000\239\000W\000b\000m\000p\000g"
  
  let[@inline] goto_data =
    fun i ->
      MenhirLib.PackedIntArray.get16 goto_data i
  
  let[@inline] goto =
    fun i j ->
      let k = MenhirLib.RowDisplacementDecode.decode (goto_displacement i) in
      goto_data (k + j)
  
  let trace =
    None
  
end

module MenhirInterpreter = struct
  
  module ET = MenhirLib.TableInterpreter.MakeEngineTable (Tables)
  
  module TI = MenhirLib.Engine.Make (ET)
  
  include TI
  
  module Symbols = struct
    
    type _ terminal = 
      | T_error : unit terminal
      | T_VAR : 
# 2 "lib/parser.mly"
       (string)
# 2420 "lib/parser.ml"
     terminal
      | T_TYPEOF : unit terminal
      | T_TRUE : unit terminal
      | T_TIMES : unit terminal
      | T_TIC : unit terminal
      | T_STRING : 
# 40 "lib/parser.mly"
       (string)
# 2429 "lib/parser.ml"
     terminal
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
      | T_INTLIT : 
# 1 "lib/parser.mly"
       (int)
# 2449 "lib/parser.ml"
     terminal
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
    
    type _ nonterminal = 
      | N_typ : (Ast.typ) nonterminal
      | N_prog : (Ast.command list) nonterminal
      | N_param_list : ((string * Ast.typ) list) nonterminal
      | N_expr_list : (Ast.expr list) nonterminal
      | N_expr : (Ast.expr) nonterminal
      | N_com : (Ast.command) nonterminal
      | N_bop : (Ast.bop) nonterminal
    
  end
  
  include Symbols
  
  include MenhirLib.InspectionTableInterpreter.Make (Tables) (struct
    
    include TI
    
    include Symbols
    
    include MenhirLib.InspectionTableInterpreter.Symbols (Symbols)
    
    let terminal =
      fun t ->
        match t with
        | 0 ->
            X (T T_error)
        | 1 ->
            X (T T_VAR)
        | 2 ->
            X (T T_TYPEOF)
        | 3 ->
            X (T T_TRUE)
        | 4 ->
            X (T T_TIMES)
        | 5 ->
            X (T T_TIC)
        | 6 ->
            X (T T_STRING)
        | 7 ->
            X (T T_SND)
        | 8 ->
            X (T T_RIGHT)
        | 9 ->
            X (T T_QUIT)
        | 10 ->
            X (T T_PRINTAST)
        | 11 ->
            X (T T_PLUS)
        | 12 ->
            X (T T_OSQ)
        | 13 ->
            X (T T_OPAREN)
        | 14 ->
            X (T T_MIN)
        | 15 ->
            X (T T_MATCH)
        | 16 ->
            X (T T_LT)
        | 17 ->
            X (T T_LOAD)
        | 18 ->
            X (T T_LIST)
        | 19 ->
            X (T T_LEFT)
        | 20 ->
            X (T T_LAMBDA)
        | 21 ->
            X (T T_INTTY)
        | 22 ->
            X (T T_INTLIT)
        | 23 ->
            X (T T_IF)
        | 24 ->
            X (T T_FUN)
        | 25 ->
            X (T T_FST)
        | 26 ->
            X (T T_FALSE)
        | 27 ->
            X (T T_EVAL)
        | 28 ->
            X (T T_EQL)
        | 29 ->
            X (T T_EQ)
        | 30 ->
            X (T T_EOF)
        | 31 ->
            X (T T_EITHER)
        | 32 ->
            X (T T_DOT)
        | 33 ->
            X (T T_DEF)
        | 34 ->
            X (T T_CSQ)
        | 35 ->
            X (T T_CPAREN)
        | 36 ->
            X (T T_CONS)
        | 37 ->
            X (T T_COMMA)
        | 38 ->
            X (T T_COLON)
        | 39 ->
            X (T T_CASE)
        | 40 ->
            X (T T_BOOL)
        | 41 ->
            X (T T_ATOM)
        | 42 ->
            X (T T_ARROW)
        | _ ->
            assert false
    
    let nonterminal =
      fun nt ->
        match nt with
        | 10 ->
            X (N N_bop)
        | 9 ->
            X (N N_com)
        | 8 ->
            X (N N_expr)
        | 7 ->
            X (N N_expr_list)
        | 6 ->
            X (N N_param_list)
        | 5 ->
            X (N N_prog)
        | 4 ->
            X (N N_typ)
        | _ ->
            assert false
    
    let lr0_incoming =
      "\000\004\006\b\012\004\026\028\n,RT\t\tH&\tH@\t\tHV\t\tH\tH\tF\028\028\n\016.6\017H\018\t\017H\024\030 \017\028\017H\028\028\004\004H\017HH\"(\017\tH*\028\028\004N\tL\r\rHN\tH\017H0\017\017\017H2\028\004\028\rHN\tH\017H4\017H:<J\017\017HP\017\028\028\004H\017H\028\028\004H\017HH\015H\017\015\021\017\017H\015H\028\017B\017H\017\020\022\017$\0148\017D\004\017\017\019\000\017\000>\011\019\011\000\t"
    
    let[@inline] lr0_incoming =
      fun i ->
        MenhirLib.PackedIntArray.get8 lr0_incoming i
    
    let rhs_data =
      "\019\017\011\t\024\030\n\":<\006\017\0178\017D\004\017\022\017$\014\020\028\021\017\017H\b6.\0280\017\017\017H\028\015H\0282\028\004\028\rHN\tH\017H\028*\028\028\rHN\tH\017H\012\026\tF\028\015H\028J\017\017H\028 \017\028\017H\028\028\004\004H\017HH\012\028\017B\017H\0284\017H\028\016\017H\028(\017\tH\028\018\t\017H\028P\017\028\028\004H\017H\028\028\004H\017HH\012\004\004\017\015\004N\tL\r\004N\t\019\011>,RT\028\n\t\tH\028@\t\tH\028V\t\tH\028&\tH\028\tH"
    
    let[@inline] rhs_data =
      fun i ->
        MenhirLib.PackedIntArray.get8 rhs_data i
    
    let rhs_entry =
      "\000\001\002\003\004\005\006\007\b\t\n\012\r\015\018\020\022\023\028\029\030\031%(4?FKY_cglq\129\131\132\134\134\139\142\142\144\145\146\147\148\153\158\163\167\170"
    
    let[@inline] rhs_entry =
      fun i ->
        MenhirLib.PackedIntArray.get8 rhs_entry i
    
    let[@inline] rhs =
      fun i ->
        MenhirLib.LinearizedArray.read_row_via rhs_data rhs_entry i
    
    let lr0_core =
      "\000\001\002\003\004\005\006\007\b\t\n\011\012\r\014\015\016\017\018\019\020\021\022\023\024\025\026\027\028\029\030\001\003\004\005\006\028\029\030\031 !\"#$%&'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~\127\128\129\130\131}~\127\128\129\130\131\031!$%&'(),-./012345678:;<=>?@FGHIJKLMNOPQRSTUVWXYZ[\\]^_bcdefghijklmnopqrstuvyz{|\"#\132\133\134\135\136\137\138\139\140\141\142\143\144\145\146\147\002\132\133\134\135\136\137\138\139\148\140\141\142\149\143\150\151\152\007\b\012\r\014\015\016\017\018\019\020\021\022\023\024\025\026\027\t\n\011\153"
    
    let[@inline] lr0_core =
      fun i ->
        MenhirLib.PackedIntArray.get8 lr0_core i
    
    let lr0_items_data =
      "\000\000\140\001(\001H\001\136\001p\001d\001\136\002d\002\200\001\196\001\192\001\188\001\184\001\184\002\172\001\176\001\180\001\184\003\184\004\184\005\196\002\196\003\196\004\188\002\188\003\188\004\188\005\192\002\192\003\192\004\192\005\200\002\200\003d\003d\004d\005\132\001\128\001|\001x\001t\001l\001h\001`\001\\\001X\001T\001D\001\024\001x\002P\001L\001x\003x\004\128\002\128\003\128\004\128\005\016\001\020\001l\002l\003l\004l\005l\006l\007l\bl\tl\nl\011l\012l\rl\014\028\001|\002|\003|\004|\005`\002`\003`\004\156\001\152\001\156\002\152\002\156\003\152\003\152\004\152\005`\005`\006`\007`\b`\t`\n`\011T\002T\003T\004T\005T\006\\\002\\\003\\\004\\\005\\\006\\\007\\\b\\\t\\\n\\\011\\\012t\002t\003t\004 \001$\001h\002h\003h\004h\005\132\002\132\003\132\004\132\005\132\006\132\007\132\b\132\t\132\n\132\011\132\012\132\r\132\014\132\015\132\016X\002X\003\144\001\144\002D\002D\003D\004D\005d\006d\007p\002p\003p\004p\005p\006(\002@\0018\0018\002<\001<\0020\0010\0024\0014\0024\003,\001\000\001\004\000\004\001\b\000\168\001\b\001\164\001\164\002\012\000\012\001"
    
    let[@inline] lr0_items_data =
      fun i ->
        MenhirLib.PackedIntArray.get16 lr0_items_data i
    
    let lr0_items_entry =
      "\000\001\002\003\004\007\b\t\014\015\016\017\018\019\020\021\022\023\024\025\026\027\028\029\030\031 !\"#$%123456789:;<=>?@ABCDEFGHIJKLMNOPQRTVXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~\127\128\129\130\131\132\133\134\135\136\137\138\139\140\141\142\143\144\145\146\147\148\149\150\151\152\153\154\155\156\157\158\159\160\161\162\163\164\165\166\167\168\169\170\171\172\173\174"
    
    let[@inline] lr0_items_entry =
      fun i ->
        MenhirLib.PackedIntArray.get8 lr0_items_entry i
    
    let[@inline] lr0_items =
      fun i ->
        MenhirLib.LinearizedArray.read_row_via lr0_items_data lr0_items_entry i
    
    let nullable =
      "\003\000"
    
    let[@inline] nullable =
      fun i ->
        MenhirLib.PackedIntArray.get1 nullable i
    
    let first =
      "\000\004\004\000\000\206\140\136FH\001P\016\b\128\000:2!\024 \000\000@@\000\012\232\200\132d\128\016\000\000\000\000\002\160 \017\000\000T\004\002 \000\014\140\136F\b\000 J\0000\000\000"
    
    let[@inline] first =
      fun i ->
        MenhirLib.PackedIntArray.get1 first i
    
    let[@inline] first =
      fun i j ->
        first (43 * i + j)
    
  end) (ET) (TI)
  
end

let typ =
  fun lexer lexbuf : ((Ast.typ)) ->
    Obj.magic (MenhirInterpreter.entry `Legacy 261 lexer lexbuf)

and prog =
  fun lexer lexbuf : ((Ast.command list)) ->
    Obj.magic (MenhirInterpreter.entry `Legacy 243 lexer lexbuf)

and expr =
  fun lexer lexbuf : ((Ast.expr)) ->
    Obj.magic (MenhirInterpreter.entry `Legacy 241 lexer lexbuf)

and com =
  fun lexer lexbuf : ((Ast.command)) ->
    Obj.magic (MenhirInterpreter.entry `Legacy 0 lexer lexbuf)

module Incremental = struct
  
  let typ =
    fun initial_position : ((Ast.typ) MenhirInterpreter.checkpoint) ->
      Obj.magic (MenhirInterpreter.start 261 initial_position)
  
  and prog =
    fun initial_position : ((Ast.command list) MenhirInterpreter.checkpoint) ->
      Obj.magic (MenhirInterpreter.start 243 initial_position)
  
  and expr =
    fun initial_position : ((Ast.expr) MenhirInterpreter.checkpoint) ->
      Obj.magic (MenhirInterpreter.start 241 initial_position)
  
  and com =
    fun initial_position : ((Ast.command) MenhirInterpreter.checkpoint) ->
      Obj.magic (MenhirInterpreter.start 0 initial_position)
  
end
