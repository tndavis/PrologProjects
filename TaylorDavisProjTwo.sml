(* Author: Taylor Davis*)
(* Date: 10/2/2023 *)

(*A quick sort function of type int list -> int list.*)
fun quickSort nil = nil
|   quickSort [element] = [element]
|   quickSort (first::rest) =
      let
	(*Partitions list into sublists, one with all the elements less  than the pivot and another one with all the elements not less than the pivot.*)
	fun partition (pivot, nil) = (nil, nil)
	|   partition (pivot, first::rest) =
      	      let
        	val (small, large) = partition (pivot, rest)
      	      in
        	if first < pivot
          	  then (first::small, large)
          	else (small, first::large)
     	      end;
        val (small, large) = partition(first, rest)
      in
	(*Combine two sublists and pivot into final sorted pivot, recursively sorts the sublists*)
        quickSort(small) @ [first] @ quickSort(large)
      end;

(* PROGRAM OUTPUT
C:\Users\tndav\Documents\School\CSCI421PL>REM
Standard ML of New Jersey (32-bit) v110.99.4 [built: Tue Aug 01 11:26:46 2023]
- use "TaylorDavisProjTwo.sml";
[opening TaylorDavisProjTwo.sml]
val quickSort = fn : int list -> int list
val it = () : unit
- val x = [3, 1, 4, 8, 9, 5, 7, 6, 2, 0];
val x = [3,1,4,8,9,5,7,6,2,0] : int list
- quickSort x;
val it = [0,1,2,3,4,5,6,7,8,9] : int list
- val y = [4, 9, 10, 3, 8, 1, 7];
val y = [4,9,10,3,8,1,7] : int list
- quickSort y;
val it = [1,3,4,7,8,9,10] : int list
-
*)