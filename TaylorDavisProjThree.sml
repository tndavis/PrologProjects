(* Author: Taylor Davis*)
(* Date: 10/10/2023 *)

(* 1. Define a function mymap1 with the same type and behavior as built-in map function but without using map. This should be one-line of code. Use fold or foldl) *)

fun mymap1 f x = foldr(fn (a, b) => (f a)::b) [] x;

(* 2. Define a function mymap2 with the same type and behavior as map. No map, foldr, or foldl can be used. *)

fun mymap2 f [] = []
|   mymap2 f (x::xs) = (f x)::(mymap2 f xs);

(* 3. Write a function ordlist of type char list -> int list that take a list of characters and returns the list of integer codes of those characters. For example, if you evaluate ordlist [#”A”,	#”b”, #”C”] you should get [65, 98, 67] *)

fun ordlist x = map ord x;


(*WITHOUT built in map using mymap1: 
fun ordlist x = mymap1 ord x;
*)

(*WITHOUT built in map using mymap2:
fun ordlist x = mymap2 ord x;
*)
 

(* 4. Write a function mylength fo type ‘a list -> int that returns the length of a list. You cannot use the built-in length function.*)

fun mylength x = foldr(fn (a, b) => 1 + b) 0 x;

(* 5. Write a function max of type int list -> int that returns the largest element of a list of integers. Your function need not behave well if the list is empty. *)

fun max x = foldr(fn (a, b) => if a > b then a else b) 0 x;

(* PROGRAM OUTPUT - without mymap1 and mymap2 used
C:\Users\tndav\Documents\School\CSCI421PL>REM
Standard ML of New Jersey (32-bit) v110.99.4 [built: Tue Aug 01 11:26:46 2023]
- use "TaylorDavisProjThree.sml";
[opening TaylorDavisProjThree.sml]
val mymap1 = fn : ('a -> 'b) -> 'a list -> 'b list
val mymap2 = fn : ('a -> 'b) -> 'a list -> 'b list
val ordlist = fn : char list -> int list
val mylength = fn : 'a list -> int
val max = fn : int list -> int
val it = () : unit
- ordlist [#"A", #"b", #"C"];
val it = [65,98,67] : int list
- mylength [9, 1, 4, 2, 3, 8, 7];
val it = 7 : int
- max [8, 2, 5, 9, 4, 7, 1, 3];
val it = 9 : int

PROGRAM OUTPUT WITH mymap1 and mymap2 used:
- use "TaylorDavisProjThree.sml";
[opening TaylorDavisProjThree.sml]
val mymap1 = fn : ('a -> 'b) -> 'a list -> 'b list
val mymap2 = fn : ('a -> 'b) -> 'a list -> 'b list
val ordlist = fn : char list -> int list
val mylength = fn : 'a list -> int
val max = fn : int list -> int
val it = () : unit
- ordlist [#"A", #"b", #"C"];
val it = [65,98,67] : int list
- use "TaylorDavisProjThree.sml";
[opening TaylorDavisProjThree.sml]
val mymap1 = fn : ('a -> 'b) -> 'a list -> 'b list
val mymap2 = fn : ('a -> 'b) -> 'a list -> 'b list
val ordlist = fn : char list -> int list
val mylength = fn : 'a list -> int
val max = fn : int list -> int
val it = () : unit
- ordlist [#"A", #"b", #"C"];
val it = [65,98,67] : int list
-

*)