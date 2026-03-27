(* Author: Taylor Davis*)
(* Date: 9/14/2023 *)

(* problem one - a function cube of type int that returns the cube of its parameter *)
fun cube x = x*x*x;

(* problem two - a function sqsum of type int that takes an non-negative integer n and returns sum of the squares of all integers 0 through n. *)
fun sqsum x = if x = 0 then 0 else (x * x) + sqsum (x - 1);

(* problem three - a function max of type int list that	returns	the largest element of a list of integers *)
fun maxhelper (x , a) = if x = [] then a
                        else if (hd x) > a then maxhelper (tl x, hd x)
                        else maxhelper (tl x, a);
 
fun max x = maxhelper (tl x, hd x);

(*PROGRAM OUTPUT

C:\Users\tndav\Documents\School\CSCI421PL>REM
Standard ML of New Jersey (32-bit) v110.99.4 [built: Tue Aug 01 11:26:46 2023]
- use "TaylorDavisProjOne.sml";
[opening TaylorDavisProjOne.sml]
val cube = fn : int -> int
val sqsum = fn : int -> int
val maxhelper = fn : int list * int -> int
val max = fn : int list -> int
val it = () : unit
- cube 5;
val it = 125 : int
- cube 2;
val it = 8 : int
- sqsum 2;
val it = 5 : int
- sqsum 5;
val it = 55 : int
- max [2,6,9,4,5];
val it = 9 : int
- max [9, 11, 3, 10];
val it = 11 : int

*)