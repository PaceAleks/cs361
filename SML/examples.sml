(* SML 13-18. Inspect the types inferred at the prompt. *)
3;
3+2;
sqrt(2.0);
not(true);
true andalso false;
~1.2;
1.5e12;
~12;
14;
3+5;
true;
"nine";
"";
three;
five;
three + five;
double;
double(222);
max(3,2,2);

(* SML 19-23. Recursion and tuples *)
factorial(5);
factorial(10);
gcd(12,30);
gcd(1,20);
gcd(126,2357);
gcd(125,56345);
t1;
t2;
t3;
#1(t1);
#1(t2);
#2(t2);
#2(#2(t2));
#3(t3);

(* SML 24-36. Lists and equality *)
[1,2,3];
[true,false,true];
[[1,2,3],[4,5],[6]];
[];
nil;
hd [1,2,3];
hd [[1,2],[3]];
tl [1,2,3];
tl [[1,2],[3]];
hd;
tl;
5::[];
1::[2,3];
[1,2]::[[3],[4,5,6,7]];
[1,2,3] = [1,2,3];
[1,2] = [2,1];
tl [1] = [];
concat([1,2],[3]);
concat([],[1,2]);
concat([1,2],[]);
[1,2,3] = 1::[2,3];
concat([1,2],[3,4,5]);
concat([],[]);
length [1,2,3];
length [[5],[4],[3],[2,1]];
length [];
doubleall [1,3,5,7];
reverse [1,2,3];
reverse nil;
(1,2) = (2,3);
[1,2] = [1,2,3];
[1,2] <> [1,2,3];

(* SML 38-44. Two versions of reverse and partial application *)
reverse;
Patterns.reverse;
reverse1 [1.0,2.0,3.0];
apply(square,[2,3,4]);
apply(double,[1,3,5,7]);
map double [1,3,5,7];
exp1 3;
exp1 10;
powerOfThree 4;

(* SML 46-55. Constructors and tree traversals *)
plus (Suc Zero) (Suc Zero);
times (Suc Zero) (Suc Zero);
natint (Suc (Suc (Suc Zero)));
intnat 3;
lookup(Tree,6);
lookup(Tree,1);
lookup(Tree,8);
lookup(Tree,9);
lookup(btempty,6);
inorder Tree;
preorder Tree;
postorder Tree;
inorder Expression;
preorder Expression;
postorder Expression;

(* SMLExercises *)
Exercises.pair;
Exercises.first;
Exercises.flags;
Exercises.groups;
Exercises.f;
fib 7;
Previous.fib 7;
addFive [1,2,3];
addFiveMap [1,2,3];
