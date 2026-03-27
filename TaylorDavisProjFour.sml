(* Author: Taylor Davis*)
(* Date: 10/18/2023 *)

(* Define mylist type that is the same as the one on page 172 of the textbook *)

datatype 'element mylist = NIL | CONS of 'element * 'element mylist;

(* Define a function prod that returns the product of all integers in a mylist of integers*)

fun prod NIL = 1 | prod (CONS (head, tail)) = head * (prod tail);

(* Write a function append of type ‘a mylist -> ‘a mylist -> ‘a mylist that takes two mylist values, a and b, and return a mylist contains all the values
in a followed by all the values in b *)

fun append NIL L = L
  | append (CONS(x, xs)) L = CONS(x, (append xs L));

(* Write a function reverse of type ‘a list -> ‘a list that takes a mylist x and return a mylist of all elements of x, in a reverse order.*)

fun reverse NIL = NIL
  | reverse (CONS(head, tail)) = append (reverse tail) (CONS (head, NIL));


(* PROGRAM OUTPUT:
C:\Users\tndav\Documents\School\CSCI421PL>REM
Standard ML of New Jersey (32-bit) v110.99.4 [built: Tue Aug 01 11:26:46 2023]
- use "TaylorDavisProjFour.sml";
[opening TaylorDavisProjFour.sml]
datatype 'a mylist = CONS of 'a * 'a mylist | NIL
val prod = fn : int mylist -> int
val append = fn : 'a mylist -> 'a mylist -> 'a mylist
val reverse = fn : 'a mylist -> 'a mylist
val it = () : unit
- infixr 5 CONS;
infixr 5 CONS
- val a = 1 CONS 2 CONS 3 CONS NIL;
val a = 1 CONS 2 CONS 3 CONS NIL : int mylist
- val b = 4 CONS 5 CONS NIL;
val b = 4 CONS 5 CONS NIL : int mylist
- val c = append a b;
val c = 1 CONS 2 CONS 3 CONS 4 CONS 5 CONS NIL : int mylist
- val d = prod c;
val d = 120 : int
- val e = reverse c;
val e = 5 CONS 4 CONS 3 CONS 2 CONS 1 CONS NIL : int mylist
*)