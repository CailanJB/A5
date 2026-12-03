open Ruse.Ast
open Ruse.Parse
open Ruse.Type_check
open Ruse.Interp

let vnum = "v. 1.0.0"
let ( let* ) = Result.bind
let ( let+ ) r f = Result.map f r

type state = {
  env : env;
  gamma : tenv;
}

type response =
  | Output of string list
  | Quit

type error =
  | Ill_typed
  | Stuck
  | Cannot_open of string
  | Syntax_error of string
  | Quit_in_file
  | Raised of string

let message = function
  | Ill_typed -> "Type checking failed"
  | Stuck -> "Impossible: type checking succeeded, but evaluation failed"
  | Cannot_open why -> "Error: cannot open file: " ^ why
  | Syntax_error why -> "Error: " ^ why
  | Quit_in_file -> "Error: quit inside of file"
  | Raised why -> "Error: your code raised " ^ why

let typed st e = Option.to_result ~none:Ill_typed (typeof st.gamma e)
let interp st e = Option.to_result ~none:Stuck (interpret st.env e)

let run st e =
  let* t = typed st e in
  let* v = interp st e in
  Ok (t, v)

let read_file f =
  match
    In_channel.with_open_text f (fun ic ->
        let lexbuf = Lexing.from_channel ic in
        Lexing.set_filename lexbuf f;
        parse_file_with_error Format.str_formatter lexbuf)
  with
  | exception Sys_error why -> Error (Cannot_open why)
  | Some cmds -> Ok cmds
  | None -> Error (Syntax_error (String.trim (Format.flush_str_formatter ())))

let show pp x = Format.asprintf "@[%a@]" pp x

(* [process_command st c] runs the command [c] in current state [st],
   and catches exceptions from [process_aux]
   (for example, if student did not implement the required function). *)
let rec process_command st c =
  match process_aux st c with
  | result -> result
  | exception exn -> Error (Raised (Printexc.to_string exn))

(* [process_aux st c] run command [c] in current state [st]. *)
and process_aux st = function
  | Typeof e ->
      let+ t = typed st e in
      (Output [ show pretty_typ' t ], st)
  | Eval e ->
      let+ _, v = run st e in
      (Output [ show pretty_value' v ], st)
  | Def (name, e) ->
      let+ t, v = run st e in
      let v_str = show pretty_value' v in
      let t_str = show pretty_typ' t in
      ( Output [ name ^ " = " ^ v_str ^ " : " ^ t_str ],
        {
          env = add_binding name v st.env;
          gamma = add_type_binding name t st.gamma;
        } )
  | PrintAST e -> Ok (Output [ string_of_expr' e ], st)
  | Load f ->
      let+ cmds = read_file f in
      load st cmds
  | QuitRepl -> Ok (Quit, st)

(* [load st cmds] runs a file's commands in order. A command that fails adds
   its message to the output and leaves the state as it was. A quit stops the
   file. *)
and load st cmds =
  let rec go st out = function
    | [] -> (Output (List.rev out), st)
    | c :: rest ->
        begin match process_command st c with
        | Ok (Output lines, st') -> go st' (List.rev_append lines out) rest
        | Ok (Quit, _) -> (Output (List.rev (message Quit_in_file :: out)), st)
        | Error err -> go st (message err :: out) rest
        end
  in
  go st [] cmds

let say fmt lines = List.iter (Format.fprintf fmt "%s@.") lines

let rec repl fmt st =
  Format.fprintf fmt "> %!";
  match read_line () with
  | exception End_of_file -> say fmt [ "Goodbye!" ]
  | line when String.trim line = "" -> repl fmt st
  | line ->
      begin match parse_command_with_error fmt (Lexing.from_string line) with
      | None ->
          say fmt [ "Bad command" ];
          repl fmt st
      | Some c ->
          begin match process_command st c with
          | Ok (Output lines, st') ->
              say fmt lines;
              repl fmt st'
          | Ok (Quit, _) -> say fmt [ "Goodbye!" ]
          | Error err ->
              say fmt [ message err ];
              repl fmt st
          end
      end

let banner =
  [
    "Welcome to Ruse (" ^ vnum ^ ")";
    "Commands:";
    "  `:eval e` or just `e`: evaluate e and print the value to the screen";
    "  `:typeof e`: print the type of e to the screen";
    "  `:def x e`: evaluate e, and bind the result to x for the rest of the \
     session";
    "  `:print e`: print the AST corresponding to e";
    "  `:load \"filename\"`: load the file, evaluating all of the commands \
     inside";
    "  `:quit` or `:q`: quit Ruse, ending the session";
  ]

let () =
  let fmt = Format.std_formatter in
  say fmt banner;
  repl fmt { env = empty_env; gamma = empty_tenv }
