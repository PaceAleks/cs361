:- module(exercises, [
    perimeterrectangle/3, arearectangle/3, perimetercircle/2, areadisk/2,
    degrees/2, degreesToFahrenheit/2, father/2, brother/2, cousin/2,
    grandson/2, descendent/2, f/2, sumN/2, sumNFormula/2, doubleAll/2
]).

% prologexercise.pdf, 11-12. Dimensions must be nonnegative.
perimeterrectangle(W, H, P) :- W >= 0, H >= 0, P is 2*(W+H).
arearectangle(W, H, A) :- W >= 0, H >= 0, A is W*H.
perimetercircle(R, P) :- R >= 0, P is 2*pi*R.
areadisk(R, A) :- R >= 0, A is pi*R*R.
degrees(Radians, Degrees) :- Degrees is Radians*180/pi.
degreesToFahrenheit(C, F) :- F is C*9/5 + 32.

% 13-14. In this exercise the family is represented by father-son pairs.
% Tests temporarily add a third generation and then remove it.
:- dynamic father/2.
father(john, paul).
father(jim, andrew).
father(john, bill).

brother(X, Y) :- father(F, X), father(F, Y), X \= Y.
cousin(X, Y) :- father(A, X), father(B, Y), brother(A, B).
grandson(X, Y) :- father(Y, F), father(F, X).
descendent(X, Y) :- father(Y, X).
descendent(X, Y) :- father(F, X), descendent(F, Y).

% 15. Here the special input is 1. On slide 33 it was 0.
f(X, Y) :- (X =:= 1 -> Y = 1 ; Y = 5).

% 16. Two ways to add 1 through N, including the empty sum.
sumN(0, 0).
sumN(N, S) :-
    integer(N), N > 0,
    M is N-1,
    sumN(M, Smaller),
    S is N + Smaller.

sumNFormula(N, S) :- integer(N), N >= 0, S is N*(N+1) // 2.

% 17 and 19 use the implementations in lists.pl.
% 18. Double each list element without changing its position.
doubleAll([], []).
doubleAll([H|T], [D|Ds]) :- D is 2*H, doubleAll(T, Ds).
