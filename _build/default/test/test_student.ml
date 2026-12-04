(**************************************************************************)
(*                                                                        *)
(*                         CSE 505 - A5: Interpreter                      *)
(*                                                                        *)
(*                      Your test harness: the graded tests               *)
(*                                                                        *)
(*  TypeTester is applied to a type checker [T], and InterpTester to an   *)
(*  interpreter [I]; each returns your tests for it. On Autolab they are  *)
(*  applied to our correct implementations and to faulty ones.            *)
(*  DO NOT OPEN ANYTHING ELSE IN THIS FILE.                               *)
(*                                                                        *)
(**************************************************************************)

(* Do not edit: begin *)
open OUnit2
open Ruse
open Ast

module type Tests = sig
  val tests : OUnit2.test list
end

module TypeTester (T : Spec.TypeCheck) : Tests = struct
  (* Do not edit: end *)

  (* [type_of p] is the type of the program [p] under [T], or [None] if [p]
     does not parse or is ill-typed. *)
  let type_of p =
    match Parse.expr_of_string_err p with
    | None -> None
    | Some e -> T.typeof T.empty_tenv e
  
  let tests1 =
  [
    (*Test looking up empty environemnt*)
    "empty env" >:: (fun _ -> 
      assert_equal None (T.lookup_type_binding "x" T.empty_tenv));
    
    (*Simple test single lookup*)
    "Single binding" >:: (fun _ -> 
      let gamma = T.add_type_binding "x" Int T.empty_tenv in
      assert_equal (Some Int) (T.lookup_type_binding "x" gamma));
    
    (*Looking up non-existent variable*)
    "Key does not exist" >:: (fun _ -> 
      let gamma = T.add_type_binding "x" Int T.empty_tenv in
      assert_equal None (T.lookup_type_binding "zy" gamma));
    
    (*Stress test mutliple storing multiple bindings*)
    "Storing multiple bindings" >:: (fun _ -> 
      let gamma = T.add_type_binding "x" Int T.empty_tenv in
      let gamma = T.add_type_binding "y" Bool gamma in
      let gamma = T.add_type_binding "zxy" Atom gamma in
      
      assert_equal (Some Int) (T.lookup_type_binding "x" gamma);
      assert_equal (Some Bool) (T.lookup_type_binding "y" gamma);
      assert_equal (Some Atom) (T.lookup_type_binding "zxy" gamma));
    
    (*Testig adding new environemnts take precedence over the old. *)
    "Shadowing" >:: (fun _ -> 
      let gamma = T.add_type_binding "x" Int T.empty_tenv in
      let gamma = T.add_type_binding "x" Atom gamma in
      
      assert_equal (Some Atom) (T.lookup_type_binding "x" gamma));
    
    (*Testing immutability *)
    "immutable environement" >:: (fun _ -> 
      let gamma = T.add_type_binding "x" Int T.empty_tenv in
      let new_gamma = T.add_type_binding "x" Bool gamma in
      let new_gamma = T.add_type_binding "y" Atom new_gamma in
      
      assert_equal (Some Int) (T.lookup_type_binding "x" gamma);
      assert_equal None (T.lookup_type_binding "y" gamma);
      assert_equal (Some Bool) (T.lookup_type_binding "x" new_gamma);
      assert_equal (Some Atom) (T.lookup_type_binding "y" new_gamma);
      assert_equal None (T.lookup_type_binding "x" T.empty_tenv));
    
    (*Test storing compound types: Arrow, Either etc*)
    "compound types" >:: (fun _ -> 
      let gamma = T.add_type_binding "x" (Prod (Int, Bool)) T.empty_tenv in
      let gamma = T.add_type_binding "y" (Lst Int) gamma in
      let gamma = T.add_type_binding "f" (Arrow (Int,Bool)) gamma in
      let gamma = T.add_type_binding "g" (Either (Int,Atom)) gamma in
      
      assert_equal (Some (Prod (Int,Bool))) (T.lookup_type_binding "x" gamma);
      assert_equal (Some (Lst Int)) (T.lookup_type_binding "y" gamma);
      assert_equal (Some (Arrow (Int,Bool))) (T.lookup_type_binding "f" gamma);
      assert_equal (Some (Either (Int,Atom))) (T.lookup_type_binding "g" gamma));
    
    (*Shadowing does not effect other bindings*)
    "Shadowing other bindings" >:: (fun _ -> 
      let gamma = T.add_type_binding "x" Int T.empty_tenv in
      let gamma = T.add_type_binding "z" Atom gamma in
      let gamma = T.add_type_binding "x" Bool gamma in
      
      assert_equal (Some Bool) (T.lookup_type_binding "x" gamma);
      assert_equal (Some Atom) (T.lookup_type_binding "z" gamma));

  ]
  let type_check_tests = [
    (* Testing simple biunded variable type*)
    "bounded_variable" >:: (fun _ ->
      let gamma = T.add_type_binding "x" Int T.empty_tenv in
      assert_equal (Some Int) (T.typeof gamma (Id "x")));
    
    (* Testing unbounded varibale variable type*)
    "unbounded_variable in empty env" >:: (fun _ ->
      assert_equal None (T.typeof T.empty_tenv (Id "x")));
    
    (* Testing unbounded varibale variable type in non empty env*)
    "unbounded_variable in empty env" >:: (fun _ ->
      let gamma = T.add_type_binding "x" Int T.empty_tenv in
      assert_equal None (T.typeof gamma (Id "z")));
    
    (* Testing variable shadowing. Ensuring new env extended when updating a variable binding*)
    "Variable shadowing" >:: (fun _ ->
      let gamma = T.add_type_binding "x" Bool T.empty_tenv in
      let new_gamma = T.add_type_binding "x" Atom gamma in
      assert_equal (Some Bool) (T.typeof gamma (Id "x"));
      assert_equal (Some Atom) (T.typeof new_gamma (Id "x")));

    (*Compund type test*)
    "compound type testing" >:: (fun _ ->
      let gamma = T.add_type_binding "x" (Prod(Int,Bool)) T.empty_tenv in
      let gamma = T.add_type_binding "y" (Lst Int) gamma in
      let gamma = T.add_type_binding "z" (Either (Int,Atom)) gamma in

      let gamma = T.add_type_binding "xyz" (Arrow (Int,Bool)) gamma in

      assert_equal (Some (Prod (Int,Bool))) (T.typeof gamma (Id "x"));
      assert_equal (Some (Lst Int)) (T.typeof gamma (Id "y"));
      assert_equal (Some (Either (Int,Atom))) (T.typeof gamma (Id "z"));
      assert_equal (Some (Arrow (Int,Bool))) (T.typeof gamma (Id "xyz"));
      );

      (*Ensuring that identifiers and atoms are not treated the same in code*)
      "Identifier v Atom test" >:: (fun _ ->
        let gamma = T.add_type_binding "x" Int T.empty_tenv in
        assert_equal (Some Int) (T.typeof gamma (Id "x"));
        assert_equal (Some Atom) (T.typeof gamma (Atomic "x")));
      ]

    let bop_tests = [
      "Arithmetic_operations test" >:: (fun _ ->
        assert_equal (Some Int) (type_of "(+ 88 23322)");
        assert_equal (Some Int) (type_of "(- 88 23322)");
        assert_equal (Some Int) (type_of "(* 88 -23322)");
        assert_equal (Some Bool) (type_of "(< 88 23322)");
        assert_equal (Some Bool) (type_of "(= 88 -23322)");
        assert_equal (Some Bool) (type_of "(eq `GREETINGS `hello)");
        assert_equal (Some Bool) (type_of "(eq `CSE305 `Yes)"));

      "Edge cases with large nagtive integrs and 0" >:: (fun _ ->
        assert_equal (Some Int) (type_of "(+ -882772 0)");
        assert_equal (Some Int) (type_of "(- 0 -345)");
        assert_equal (Some Int) (type_of "(* 0 23322)"));

      "Test invalid combination of bop operators" >:: (fun _ ->
        assert_equal None (type_of "(+ -882772 true)");
        assert_equal None (type_of "(- 0 false)");
        assert_equal None (type_of "(* `cse305 23322)");
        assert_equal None (type_of "(+ false true)");
        assert_equal None (type_of "(- 3 false)");
        assert_equal None (type_of "(* `string false)");
        assert_equal None (type_of "(eq `string false)");
        assert_equal None (type_of "(eq 55 55)");
        assert_equal None (type_of "(eq true false)");
        assert_equal None (type_of "(eq 55 `string)"));
        
      "Testing nested operations" >:: (fun _ ->
        assert_equal (Some Int) (type_of "(+ -882772 (* 0 3))");
        assert_equal (Some Int) (type_of "(- (+ 0 5) (* -345 838))");
        assert_equal (Some Bool) (type_of "(< (+ 4 5) (* 23322 1))");
        assert_equal (Some Bool) (type_of "(= (+ 2 3) 5)"));
      
      "Testing Invalid nested operations" >:: (fun _ ->
        assert_equal None (type_of "(+ -882772 (* true 3))");
        assert_equal None (type_of "(- (< 0 5) (< -345 838))");
        assert_equal None (type_of "(+ (= 4 5) (* 23322 1))");
        assert_equal None (type_of "(< (+ true 3) false)"));

      "Test with bounded variables" >:: (fun _ ->
        let gamma = T.add_type_binding "x" Int T.empty_tenv in
        let gamma = T.add_type_binding "y" Int gamma in
        let gamma = T.add_type_binding "z" Bool gamma in
       
        assert_equal (Some Int) (T.typeof gamma (Binop (Plus, Id "x", Id "y")));
        assert_equal (Some Bool) (T.typeof gamma (Binop(Lt, Id "x",Id "y" )));
        assert_equal None (T.typeof gamma (Binop (Plus, Id "x", Id "z"))));

        "Binary operations with unbounded variables" >:: (fun _ ->
          
          assert_equal None (type_of "(+ x 5)");
          assert_equal None (type_of "(+ 2012 x)");
          assert_equal None (type_of "(eq x `hello world enf of semester christmas)"));

      ]
    
  let conditionals_test = [
    "conditional_integers" >:: (fun _ ->
      assert_equal (Some Int) (type_of "(if true 20 10)");
      assert_equal (Some Int) (type_of "(if false 0 10)");
      assert_equal (Some Atom) (type_of "(if true `hello `world)"));
      
     "conditional_integers returning booleans and non-bool conditions" >:: (fun _ ->
      assert_equal (Some Bool) (type_of "(if true true false)");
      assert_equal (Some Bool) (type_of "(if false false true)");
      assert_equal None (type_of "(if x 10 20)");
      assert_equal None (type_of "(if `hello 10 30");
      assert_equal None (type_of "(if (+ 5 10) 10 20)"));

      
      "TestingInvalid branches" >:: (fun _ ->
        assert_equal None (type_of "(if true 5 (+ false 3))");
        assert_equal None (type_of "(if true x 5)");
        assert_equal None (type_of "(if false 20 x)"));
      
      "Test expressions as conditions and nested conditionals" >::(fun _ ->
        assert_equal (Some Int) (type_of "(if (< 3 5) 10 20)");
        assert_equal (Some Int) (type_of "(if (= 3 5) 10 20)");
        assert_equal None (type_of "(if (< true 5) 383838 20)");
        assert_equal (Some Int) (type_of "(if true (if true 23 432) 9)");
        assert_equal None (type_of "(if true (if false 1 true) 3)"));

      "Conditionals with variable bindings" >:: (fun _ ->
        let gamma = T.add_type_binding "x" Bool T.empty_tenv in
        let gamma = T.add_type_binding "y" Int gamma in
        let gamma = T.add_type_binding "z" Int gamma in
        assert_equal (Some Int) (T.typeof gamma (If (Id "x", Id "y", Id "z")));
        assert_equal None (T.typeof gamma (If (Id "y", Id "y", Id "z")));
        assert_equal None (T.typeof gamma (If (Id "x", Id "x", Id "z"))));
        
      "Conditionals with compound types returned" >:: (fun _ ->
        let gamma = T.add_type_binding "x" (Lst Int) T.empty_tenv in
        let gamma = T.add_type_binding "y" (Lst Int) gamma in
        let gamma = T.add_type_binding "z" (Lst Bool) gamma in

        assert_equal (Some (Lst Int)) (T.typeof gamma (If (True, Id "x", Id "y")));
        assert_equal None (T.typeof gamma (If (True, Id "x", Id "z")));
        
        )
  ]
  
  let type_check_full_tests = [
    "typecheck_primative types" >:: (fun _ ->
      assert_equal true (T.typecheck T.empty_tenv (Lit 5) Int);
      assert_equal true (T.typecheck T.empty_tenv True Bool);
      assert_equal true (T.typecheck T.empty_tenv False Bool);
      assert_equal true (T.typecheck T.empty_tenv (Atomic "hello") Atom);
      
      (*Testing incorrect expected types*)
      assert_equal false (T.typecheck T.empty_tenv (Lit 5) Bool);
      assert_equal false (T.typecheck T.empty_tenv True Int);
      assert_equal false (T.typecheck T.empty_tenv (Atomic "hello") Int);
      
      
      (*Testing expressions with no valid type*)
      assert_equal false (T.typecheck T.empty_tenv (Binop(Plus, True, Lit 1)) Int);
      assert_equal false (T.typecheck T.empty_tenv (Id "x" ) Int);
      assert_equal false (T.typecheck T.empty_tenv (If (True, Lit 1, False)) Int);
      
      
      (*Testing type checking with env bindings*)
      let gamma = T.add_type_binding "x" Int T.empty_tenv in
      assert_equal true (T.typecheck gamma (Id "x") Int);
      assert_equal false (T.typecheck gamma (Id "x") Bool);
      assert_equal false (T.typecheck gamma (Id "y") Int));

      (*Testing compound types interactions*)
      "Typechecker compoud types" >:: (fun _ ->
        assert_equal true (T.typecheck T.empty_tenv (Pair (Lit 1, True)) (Prod (Int,Bool)));
        assert_equal false (T.typecheck T.empty_tenv (Pair (Lit 1, True)) (Prod (Bool,Int)));
        assert_equal true (T.typecheck T.empty_tenv (List (Int,[])) (Lst Int));
        assert_equal false (T.typecheck T.empty_tenv (List (Int,[])) (Lst Bool));

        assert_equal true (T.typecheck T.empty_tenv (Left (Lit 1,Bool)) (Either(Int,Bool))));

        
      (* Function type equality *)
      "Function type equality" >:: (fun _ ->
        let f = Fun ("f", "x", Int, Bool, True) in
        assert_equal true (T.typecheck T.empty_tenv f (Arrow(Int,Bool)));
        assert_equal false (T.typecheck T.empty_tenv f (Arrow(Bool,Bool)));
        assert_equal false (T.typecheck T.empty_tenv f (Arrow(Int,Int)));
        
        let g = Fun ("g", "x", Int, Int, Id "x") in
        assert_equal true(T.typecheck T.empty_tenv (App (g,Lit 5)) Int);
        assert_equal false (T.typecheck T.empty_tenv (App (g, True)) Int);
        assert_equal false (T.typecheck T.empty_tenv (App (g, Lit 5)) Bool);

        (*type checking nested types*)
        let e = List (Prod (Int,Bool), [Pair (Lit 1, True)]) in
        assert_equal true (T.typecheck T.empty_tenv e (Lst (Prod (Int, Bool))));
        assert_equal false (T.typecheck T.empty_tenv e (Lst (Prod (Int,Int)))));

  ]
  
        
        
        

        
        
         
      


    
  let tests = tests1 @ type_check_tests @ bop_tests @ conditionals_test @ type_check_full_tests
end

  
(* Do not edit: begin *)
module InterpTester (I : Spec.Interp) : Tests = struct
  (* Do not edit: end *)

  (* [eval p] is the printed value of the program [p] under [I], or [None]
     if [p] does not parse or gets stuck. Compare values through
     [I.string_of_value] since [I.value] is abstract. *)
  let eval p =
    match Parse.expr_of_string_err p with
    | None -> None
    | Some e -> Option.map I.string_of_value (I.interpret I.empty_env e)
 
  let test_basic = [
    (* Testing Lookup in an empty env*)
    "empty env lookup" >:: (fun _ ->
      assert_equal None (I.lookup_binding "bhsbsbhs" I.empty_env));
    
    (* test lookup on multiple missing variabes*)
    "Missing env bindings" >:: (fun _ ->
      assert_equal None (I.lookup_binding "bhsbsbhs" I.empty_env);
      assert_equal None (I.lookup_binding "xyz" I.empty_env));
  ]
  (*Heper fucntion to obtain the tuntime valu of a valid expression*)
  (**[get_value e] returns runtime value of e*)
  let get_value e = match
  I.interpret I.empty_env e with
  | Some v -> v
  | None -> assert_failure "Expected a runtime value"

  (** [eval_expr env e] evaluts ast expression e and converts it to a string*)
  let eval_expr env e = Option.map I.string_of_value (I.interpret env e)
    
  (** [assert_value env e expected] comapredes printyed runtime value e with expected ast] *)
  let assert_value env e expected = 
    match eval_expr env e with
    | Some printed -> 
      assert_equal (Some expected) (Parse.expr_of_string_err printed)
    | None -> assert_failure "Expected a runtime value"
  (* Test variable lookup during interpretation*)
  let variable_tests = [
    "bound variable" >:: (fun _ ->
      let env = I.add_binding "x" (get_value (Lit 20)) I.empty_env in
      assert_equal (Some "20") (Option.map I.string_of_value (I.interpret env (Id "x")));
      
      (*Testing unbounded variable*)
      assert_equal None (I.interpret I.empty_env (Id "y"));
      assert_equal None (I.interpret env (Id "y")));

      "multiple variables stress test" >:: (fun _ ->
        let env = I.add_binding "x" (get_value (Lit 20)) I.empty_env in
        let env = I.add_binding "y" (get_value True) env in

        assert_equal (Some "20") (Option.map I.string_of_value (I.interpret env (Id "x")));
        assert_equal (Some "true") (Option.map I.string_of_value (I.interpret env (Id "y")));
        
      );
      "testing variable shadowing: changing vlaue associated to bindi" >:: (fun _ ->
        let env = I.add_binding "x" (get_value (Lit 20)) I.empty_env in
        let env = I.add_binding "x" (get_value False) env in
        let env = I.add_binding "y" (get_value (Lit 50)) env in


        assert_equal (Some "false") (Option.map I.string_of_value (I.interpret env (Id "x")));
        assert_equal (Some "50") (Option.map I.string_of_value (I.interpret env (Id "y"))); 
        
        );
        "atom_variable" >:: (fun _ ->
      let env = I.add_binding "x" (get_value (Atomic ("hello world cse305"))) I.empty_env in
      assert_equal (Some "`hello world cse305") (Option.map I.string_of_value (I.interpret env (Id "x"))))
      
  ]
  (* Test binary operations *)
  let conditional_tests = [
    (*Each branch test*)
    "Conditional branches" >:: (fun _ ->
      assert_equal (Some "10") (eval_expr I.empty_env (If (True, Lit 10, Lit 20)));
      assert_equal (Some "20") (eval_expr I.empty_env (If (False, Lit 10, Lit 20)));
      
      (*Unslected braches not evaluted*)
      assert_equal (Some "30") (eval_expr I.empty_env (If (True, Lit 30, Id "x")));
      assert_equal (Some "190") (eval_expr I.empty_env (If (False, Id "x", Lit 190)));
    
    (*Testing invalid conditions and selected branches*)
    let cases = [
      If (Lit 1, Lit 10, Lit 20);
      If (Atomic "cailan", Lit 10, Lit 20);
      If (Id "x", Lit 10, Lit 20);
      If (True, Id "x", Lit 20);
      If (False, Lit 10, Id "x");
    ] in
    
    List.iter (fun e -> assert_equal None (I.interpret I.empty_env e)) cases);
    
  "Nested conditionals" >:: (fun _ ->
    let e = If (Binop (Lt, Lit 1, Lit 5), If (False, Lit 10, Lit 20), Lit 25) in
    let env = I.add_binding "x" (get_value True) I.empty_env in
    let env = I.add_binding "y" (get_value (Lit 5)) env in
    assert_equal (Some "20") (eval_expr I.empty_env e);
    assert_equal (Some "5") (eval_expr env (If (Id "x",Id "y", Lit 0))));
    
  ]
  let list_tests = [
  (* Test empty lists and their annotations *)
  "empty_lists" >:: (fun _ ->
    List.iter (fun t ->
      assert_value I.empty_env (List (t, [])) (List (t, []))
    ) [Int; Bool; Atom; Lst Int]);

  (* Test list element evaluation and ordering *)
  "nonempty_lists" >:: (fun _ ->
    assert_value I.empty_env
      (List (Int, [Lit 1; Binop (Plus, Lit 1, Lit 1); Lit 3]))
      (List (Int, [Lit 1; Lit 2; Lit 3]));

    assert_value I.empty_env
      (List (Bool, [True; False]))
      (List (Bool, [True; False])));

  (* Test nested lists *)
  "nested_lists" >:: (fun _ ->
    let e = List (Lst Int, [List (Int, [Lit 1]); List (Int, [])]) in
    assert_value I.empty_env e e);

  (* Test cons with empty and nonempty lists *)
  "valid_cons" >:: (fun _ ->
    assert_value I.empty_env
      (Cons (Lit 1, List (Int, [])))
      (List (Int, [Lit 1]));

    assert_value I.empty_env
      (Cons (Lit 1, List (Int, [Lit 2; Lit 3])))
      (List (Int, [Lit 1; Lit 2; Lit 3]));

    assert_value I.empty_env
      (Cons (Lit 1, Cons (Lit 2, List (Int, []))))
      (List (Int, [Lit 1; Lit 2])));

  (* Ensure the evaluator does not perform static type checking *)
  "list_runtime_semantics" >:: (fun _ ->
    assert_value I.empty_env
      (List (Int, [True; Lit 1]))
      (List (Int, [True; Lit 1]));

    assert_value I.empty_env
      (Cons (True, List (Int, [Lit 1])))
      (List (Int, [True; Lit 1])));

  (* Test failed list element evaluation and invalid cons *)
  "invalid_lists_and_cons" >:: (fun _ ->
    let cases = [
      List (Int, [Id "x"; Lit 1]);
      List (Int, [Lit 1; Id "x"; Lit 2]);
      List (Int, [Lit 1; Id "x"]);
      Cons (Lit 1, Lit 2);
      Cons (Id "x", List (Int, []));
      Cons (Lit 1, Id "x");
      Cons (Lit 1, List (Int, [Id "x"]));
    ] in
    List.iter (fun e ->
      assert_equal None (I.interpret I.empty_env e)
    ) cases);

  (* Test empty and nonempty match branches *)
  "list_match_branches" >:: (fun _ ->
    assert_equal (Some "0")
      (eval_expr I.empty_env
        (MatchList (List (Int, []), Lit 0, "h", "t", Id "h")));

    assert_equal (Some "5")
      (eval_expr I.empty_env
        (MatchList (List (Int, [Lit 5]), Lit 0, "h", "t", Id "h"))));

  (* Test tail bindings and annotation preservation *)
  "list_match_tail" >:: (fun _ ->
    assert_value I.empty_env
      (MatchList (List (Int, [Lit 1; Lit 2; Lit 3]),
        List (Int, []), "h", "t", Id "t"))
      (List (Int, [Lit 2; Lit 3]));

    assert_value I.empty_env
      (MatchList (List (Bool, [True]),
        List (Bool, []), "h", "t", Id "t"))
      (List (Bool, [])));

  (* Test that only the selected branch is evaluated *)
  "list_match_lazy_evaluation" >:: (fun _ ->
    assert_equal (Some "0")
      (eval_expr I.empty_env
        (MatchList (List (Int, []), Lit 0, "h", "t", Id "missing")));

    assert_equal (Some "5")
      (eval_expr I.empty_env
        (MatchList (List (Int, [Lit 5]), Id "missing", "h", "t", Id "h"))));

  (* Test invalid scrutinees, branch failures and scope *)
  "invalid_list_matches" >:: (fun _ ->
    let cases = [
      MatchList (Lit 1, Lit 0, "h", "t", Id "h");
      MatchList (Id "x", Lit 0, "h", "t", Id "h");
      MatchList (List (Int, []), Id "h", "h", "t", Lit 1);
      MatchList (List (Int, []), Id "t", "h", "t", Lit 1);
      MatchList (List (Int, [Lit 1]), Lit 0, "h", "t", Id "missing");
      MatchList (List (Int, []), Id "missing", "h", "t", Lit 1);
    ] in
    List.iter (fun e ->
      assert_equal None (I.interpret I.empty_env e)
    ) cases);

  (* Test shadowing and preservation of outer bindings *)
  "list_match_shadowing" >:: (fun _ ->
    let env = I.add_binding "h" (get_value (Lit 100)) I.empty_env in
    let env = I.add_binding "t" (get_value (Lit 200)) env in

    assert_equal (Some "5")
      (eval_expr env
        (MatchList (List (Int, [Lit 5]), Lit 0, "h", "t", Id "h")));

    assert_value env
      (MatchList (List (Int, [Lit 5; Lit 6]),
        List (Int, []), "h", "t", Id "t"))
      (List (Int, [Lit 6]));

    assert_equal (Some "100") (eval_expr env (Id "h"));
    assert_equal (Some "200") (eval_expr env (Id "t")));

  (* Test using both head and tail bindings *)
  "list_match_reconstruction" >:: (fun _ ->
    let e = List (Int, [Lit 1; Lit 2; Lit 3]) in
    assert_value I.empty_env
      (MatchList (e, List (Int, []), "h", "t",
        Cons (Id "h", Id "t")))
      e);
]
  (*Nested conditions testing*)
  
  (* Test variable lookup during interpretation *)

  let tests = test_basic @ variable_tests @ conditional_tests @ list_tests

end
