(* CS 361 | Standard ML
   Page numbers refer to SMLslides.pdf unless another deck is named.
   Repeated names are grouped so the different versions can be tested together. *)

(* Programming Languages, pp. 29-30 *)
structure Intro =
struct
    val numbers = [1,4,5]
    val pair = (1,1)
    fun f (x : int) = x*x
end;

(* pp. 7, 13-18. The expression examples and calls are in tests.sml. *)
fun f (x, y) = x*x + y + 1.5;
val sqrt = Math.sqrt;
val three = 3;
val five = 3+2;

fun double x = 2*x;
fun max (x : int, y : int, z : int) =
    if x > y andalso x > z then x
    else if y > z then y else z;

(* pp. 19-20. The recursive equations are defined on nonnegative
   factorial arguments and strictly positive gcd arguments. *)
fun factorial x =
    if x < 0 then raise Domain
    else if x = 0 then 1
    else x * factorial (x-1);

fun gcd (m, n) : int =
    if m <= 0 orelse n <= 0 then raise Domain
    else if m = n then n
    else if m > n then gcd (m-n, n)
    else gcd (m, n-m);

(* pp. 22-23 *)
val t1 = (1,2,3);
val t2 = (4,(5.0,6));
val t3 = (7,8.0,"nine");

(* pp. 24-35. Comparing to [] constrains the element type to equality types. *)
fun concat (x, y) =
    if x = [] then y
    else hd x :: concat (tl x, y);

fun length xs =
    if xs = nil then 0
    else 1 + length (tl xs);

fun doubleall xs =
    if xs = [] then []
    else (2 * hd xs) :: doubleall (tl xs);

fun reverse xs =
    if xs = nil then nil
    else reverse (tl xs) @ [hd xs];

(* pp. 38-40. The patterns avoid comparing elements, so reals work too. *)
structure Patterns =
struct
    fun reverse nil = nil
      | reverse (x::xs) = reverse xs @ [x]

    fun concat ([], y) = y
      | concat (x::xs, y) = x :: concat (xs, y)
end;

fun fact 0 = 1
  | fact n = if n < 0 then raise Domain else n * fact (n-1);

fun reverse1 nil = nil
  | reverse1 (x::xs) = reverse1 xs @ [x];

(* pp. 41-44 *)
fun apply (f, xs) =
    if xs = [] then []
    else f (hd xs) :: apply (f, tl xs);

fun square (x : int) = x*x;

fun exp (x, 0) = 1
  | exp (x, y) = if y < 0 then raise Domain else x * exp (x, y-1);

(* The parentheses make y-1 the next argument. *)
fun exp1 x 0 = 1
  | exp1 x y = if y < 0 then raise Domain else x * exp1 x (y-1);

val powerOfThree = exp1 3;
val powerOfTen = exp1 10;

(* pp. 46-47 *)
datatype Nat = Zero | Suc of Nat;

fun plus n Zero = n
  | plus n (Suc p) = Suc (plus n p);

fun times n Zero = Zero
  | times n (Suc p) = plus (times n p) n;

fun natint Zero = 0
  | natint (Suc n) = natint n + 1;

fun intnat 0 = Zero
  | intnat n = if n < 0 then raise Domain else Suc (intnat (n-1));

(* pp. 48-55 *)
datatype 'a BinaryTree = btempty
                      | bt of 'a * 'a BinaryTree * 'a BinaryTree;

val Tree =
    bt (2, btempty,
        bt (3, btempty,
            bt (7, bt (6, bt (5,btempty,btempty), btempty),
                   bt (8,btempty,btempty))));

fun lookup (btempty, _) = false
  | lookup (bt (root : int, left, right), x : int) =
        if x = root then true
        else if x <= root then lookup (left, x)
        else lookup (right, x);

fun inorder btempty = []
  | inorder (bt (root, left, right)) =
        inorder left @ (root :: inorder right);

fun preorder btempty = []
  | preorder (bt (root, left, right)) =
        root :: (preorder left @ preorder right);

fun postorder btempty = []
  | postorder (bt (root, left, right)) =
        postorder left @ postorder right @ [root];

fun left_subtree btempty = btempty
  | left_subtree (bt (_,left,_)) = left;

fun right_subtree btempty = btempty
  | right_subtree (bt (_,_,right)) = right;

exception label_has_nil_argument;
fun label btempty = raise label_has_nil_argument
  | label (bt (value,_,_)) = value;

val Tree1 = bt (3,btempty,btempty);
val Tree2 = bt (5,bt (1,btempty,btempty),btempty);
val Tree3 = bt (7,bt (4,btempty,btempty),bt (12,btempty,btempty));

val Tree4 =
    bt ("*",
        bt ("/", bt ("-", bt ("7",btempty,btempty),
                          bt ("a",btempty,btempty)),
                 bt ("5",btempty,btempty)),
        bt ("exp", bt ("+", bt ("a",btempty,btempty),
                            bt ("b",btempty,btempty)),
                   bt ("3",btempty,btempty)));

val Expression =
    bt ("+",
        bt ("*", bt ("+", bt ("2",btempty,btempty),
                          bt ("5",btempty,btempty)),
                 bt ("*", bt ("3",btempty,btempty),
                          bt ("4",btempty,btempty))),
        bt ("*", bt ("1",btempty,btempty),
                 bt ("6",btempty,btempty)));

(* SMLExercises.pptx. The recursion lecture starts Fibonacci at 1,1.
   Keep the original 0,1 convention under Previous for comparison. *)
structure Previous =
struct
    fun fib 0 = 0
      | fib 1 = 1
      | fib n = if n < 0 then raise Domain else fib (n-1) + fib (n-2)
end;

structure Exercises =
struct
    val pair : int * real = (4,2.5)
    fun first (x : int, y : real) = x
    val flags : bool list = [true,false]
    val groups : bool list list = [flags,[],[true]]
    fun f (x,y) = if x = 3 then 3.0 else y
end;

fun fib 0 = 1
  | fib 1 = 1
  | fib n = if n < 0 then raise Domain else fib (n-1) + fib (n-2);

fun addFive [] = []
  | addFive (x::xs) = (x+5) :: addFive xs;

fun addFiveMap xs = map (fn x => x+5) xs;
