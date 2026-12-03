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
  let tests = tests1 @ type_check_tests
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
 
  let tests = [
    (* Testing Lookup in an empty env*)
    "empty env lookup" >:: (fun _ ->
      assert_equal None (I.lookup_binding "bhsbsbhs" I.empty_env));
    
    (* test lookup on multiple missing variabes*)
    "Missing env bindings" >:: (fun _ ->
      assert_equal None (I.lookup_binding "bhsbsbhs" I.empty_env);
      assert_equal None (I.lookup_binding "xyz" I.empty_env));
  ]

end
