(* ====================================================================== *)
(* MINI-PROJET : MODÉLISATION DES NOMBRES NATURELS                        *)
(* Paradigme Fonctionnel - M1 / GL / S1 / 2025-2026                       *)
(* mekiri  sid ahmed                                                      *)
(* ====================================================================== *)

(* ---------------------------------------------------------------------- *)
(* QUESTION 1 :                                                           *)
(* ---------------------------------------------------------------------- *)

(* Type inductif des naturels *)
type nat =
  | Z
  | S of nat

(* Conversion nat → int *)
let rec nat_to_int = function
  | Z -> 0
  | S n -> 1 + nat_to_int n

(* Conversion int → nat *)
let rec int_to_nat i =
  if i <= 0 then Z else S (int_to_nat (i - 1))


(* ---------------------------------------------------------------------- *)
(* QUESTION 2 :                                                           *)
(* ---------------------------------------------------------------------- *)

(* Addition classique *)
let rec add a b =
  match a with
  | Z -> b
  | S a' -> S (add a' b)

(* Multiplication classique *)
let rec mult a b =
  match a with
  | Z -> Z
  | S a' -> add b (mult a' b)

(* Puissance a^b *)
let rec pow a b =
  match b with
  | Z -> S Z
  | S b' -> mult a (pow a b')

(* Soustraction sécurisée *)
let rec sub a b =
  match a, b with
  | Z, _ -> Z
  | a, Z -> a
  | S a', S b' -> sub a' b'

(* Addition récursion terminale *)
let add_tail a b =
  let rec aux acc = function
    | Z -> acc
    | S n -> aux (S acc) n
  in
  aux b a

(* Multiplication récursion terminale *)
let mult_tail a b =
  let rec aux acc = function
    | Z -> acc
    | S n -> aux (add acc b) n
  in
  aux Z a


(* ---------------------------------------------------------------------- *)
(* QUESTION 3 :                                                           *)
(* ---------------------------------------------------------------------- *)

let rec lt a b =
  match a, b with
  | Z, Z -> false
  | Z, S _ -> true
  | S _, Z -> false
  | S a', S b' -> lt a' b'

let rec le a b =
  match a, b with
  | Z, _ -> true
  | S _, Z -> false
  | S a', S b' -> le a' b'

let gt a b = lt b a
let ge a b = le b a

(* Test pair/impair *)
let rec is_even = function
  | Z -> true
  | S Z -> false
  | S (S n) -> is_even n

let is_odd n = not (is_even n)


(* ---------------------------------------------------------------------- *)
(* QUESTION 4 :                                                           *)
(* ---------------------------------------------------------------------- *)

let rec div_nat a b =
  match b with
  | Z -> failwith "Division par zéro"
  | _ ->
    if lt a b then Z
    else S (div_nat (sub a b) b)

let rec mod_nat a b =
  match b with
  | Z -> failwith "Modulo par zéro"
  | _ ->
    if lt a b then a
    else mod_nat (sub a b) b

let rec fact = function
  | Z -> S Z
  | S n -> mult (S n) (fact n)

let rec fib = function
  | Z -> Z
  | S Z -> S Z
  | S (S n as p) -> add (fib p) (fib n)


(* ---------------------------------------------------------------------- *)
(* QUESTION 5 :                                                           *)
(* ---------------------------------------------------------------------- *)

let rec even = function
  | Z -> true
  | S n -> odd n
and odd = function
  | Z -> false
  | S n -> even n


(* ---------------------------------------------------------------------- *)
(* QUESTION 6                                                             *)
(* ---------------------------------------------------------------------- *)

type expr =
  | Const of nat
  | Add of expr * expr
  | Mult of expr * expr
  | Pow of expr * expr

let exemple_expr =
  Mult (
    Add (Const (S (S Z)), Const (S (S (S Z)))),
    Add (Const (S Z), Const (S (S (S (S Z)))))
  )

let rec eval = function
  | Const n -> n
  | Add (e1, e2) -> add (eval e1) (eval e2)
  | Mult (e1, e2) -> mult (eval e1) (eval e2)
  | Pow (e1, e2) -> pow (eval e1) (eval e2)


(* ---------------------------------------------------------------------- *)
(* CONSTANTES POUR LES TESTS                                              *)
(* ---------------------------------------------------------------------- *)

let zero = Z
let un = S Z
let deux = S un
let trois = S deux
let quatre = S trois
let cinq = S quatre
let six = S cinq
let sept = S six


(* ---------------------------------------------------------------------- *)
(* TESTS                                                                  *)
(* ---------------------------------------------------------------------- *)

let () =
  Printf.printf "\n===== TESTS - MINI-PROJET NOMBRES NATURELS =====\n\n";

  (* QUESTION 1 *)
  Printf.printf "nat_to_int(3) = %d\n" (nat_to_int trois);
  Printf.printf "nat_to_int(7) = %d\n" (nat_to_int sept);
  Printf.printf "int_to_nat(5) -> %d\n\n" (nat_to_int (int_to_nat 5));

  (* QUESTION 2 *)
  Printf.printf "add 2 3 = %d\n" (nat_to_int (add deux trois));
  Printf.printf "mult 2 3 = %d\n" (nat_to_int (mult deux trois));
  Printf.printf "pow 2 3 = %d\n\n" (nat_to_int (pow deux trois));

  (* QUESTION 3 *)
  Printf.printf "lt(2,3) = %b\n" (lt deux trois);
  Printf.printf "ge(7,4) = %b\n" (ge sept quatre);
  Printf.printf "is_even(6) = %b\n\n" (is_even six);

  (* QUESTION 4 *)
  Printf.printf "div(7,2) = %d\n" (nat_to_int (div_nat sept deux));
  Printf.printf "mod(7,3) = %d\n" (nat_to_int (mod_nat sept trois));
  Printf.printf "fact(4) = %d\n\n" (nat_to_int (fact quatre));

  (* QUESTION 5 *)
  Printf.printf "even(4) = %b | odd(7) = %b\n\n" (even quatre) (odd sept);

  (* QUESTION 6 *)
  Printf.printf "eval((2+3)*(1+4)) = %d\n"
    (nat_to_int (eval exemple_expr));

  Printf.printf "\n===== FIN DES TESTS =====\n";
