{
    open Lexing
    open Parser

    exception SyntaxError of string

    let char_for_backslash = function
    | 'n' -> '\010'
    | 'r' -> '\013'
    | 'b' -> '\008'
    | 't' -> '\009'
    |  c  -> c

    let string_buff = Buffer.create 256
}

let digit = ['0'-'9']
let int = '-'? digit+
let white = [' ' '\t']+
let newline = '\r' | '\n' | "\r\n"
let id = ['a'-'z' 'A'-'Z'] ['a'-'z' 'A'-'Z' '0'-'9' '_' '-']*
let backslash_escapes = ['\\' '\'' '"' 'n' 't' 'b' 'r' ' ']

rule read =
    parse
    | white     { read lexbuf                                                                   }
    | newline   { new_line lexbuf; read lexbuf                                                  }
    | int       { INTLIT (int_of_string (Lexing.lexeme lexbuf))                                 }
    | "true"    { TRUE                                                                          }
    | "false"   { FALSE                                                                         }
    | '('       { OPAREN                                                                        }
    | ')'       { CPAREN                                                                        }
    | '['       { OSQ                                                                           }
    | ']'       { CSQ                                                                           }
    | ":typeof" { TYPEOF                                                                        }
    | ":t"      { TYPEOF                                                                        }
    | ":def"    { DEF                                                                           }
    | ":eval"   { EVAL                                                                          }
    | ":print"  { PRINTAST                                                                      }
    | ":load"   { LOAD                                                                          }
    | ":q"      { QUIT                                                                          }
    | ":exit"   { QUIT                                                                          }
    | ":quit"   { QUIT                                                                          }
    | ':'       { COLON                                                                         }
    | ','       { COMMA                                                                         }
    | '\''      { TIC                                                                           } 
    | '`'       { TIC                                                                           }
    | '+'       { PLUS                                                                          }
    | '-'       { MIN                                                                           }
    | '*'       { TIMES                                                                         }
    | '<'       { LT                                                                            }
    | '='       { EQL                                                                           }
    | "eq"      { EQ                                                                            }
    | "if"      { IF                                                                            }
    | "fun"     { FUN                                                                           }
    | "cons"    { CONS                                                                          }
    | "match"   { MATCH                                                                         }
    | '.'       { DOT                                                                           }
    | "fst"     { FST                                                                           }
    | "snd"     { SND                                                                           }
    | "left"    { LEFT                                                                          }
    | "right"   { RIGHT                                                                         }
    | "case"    { CASE                                                                          }
    | "lambda"  { LAMBDA                                                                        }
    | "int"     { INTTY                                                                         }
    | "bool"    { BOOL                                                                          }
    | "atom"    { ATOM                                                                          }
    | "either"  { EITHER                                                                        }
    | "->"      { ARROW                                                                         }
    | "list"    { LIST                                                                          }
    | id        { VAR (Lexing.lexeme lexbuf)                                                    }
    | '"'       { Buffer.clear string_buff; string lexbuf; STRING (Buffer.contents string_buff) }
    | eof       { EOF                                                                           }
    | _         {     raise (SyntaxError ("Unexpected Character: " ^ Lexing.lexeme lexbuf))     }
and string = parse
| '"'                           { ()                                                                }
| '\\' (backslash_escapes as c) { Buffer.add_char string_buff (char_for_backslash c); string lexbuf }
| _ as c                        { Buffer.add_char string_buff c; string lexbuf                      }