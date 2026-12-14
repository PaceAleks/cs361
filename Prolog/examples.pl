:- module(examples, [f/2, g/2, speaks/2, talkswith/2, factorial/2, fib/2]).

% Prolog1, p. 33. Supply a number as the first argument.
f(0, 1).
f(X, 5) :- X > 0.

g(X, Y) :- Y is 2*X.

% pp. 34, 36-37. A shared language connects two different people.
speaks(allen, russian).
speaks(bob, english).
speaks(mary, russian).
speaks(mary, english).

talkswith(Person1, Person2) :-
    speaks(Person1, L),
    speaks(Person2, L),
    Person1 \= Person2.

% pp. 34-35. For a trace, load this file in SWI-Prolog and run
% ?- trace(examples:factorial/2), examples:factorial(4, X).
factorial(0, 1).
factorial(N, Result) :-
    N > 0,
    M is N-1,
    factorial(M, SubResult),
    Result is N*SubResult.

fib(0, 1).
fib(1, 1).
fib(N, R) :-
    N > 1,
    N1 is N-1,
    N2 is N-2,
    fib(N1, R1),
    fib(N2, R2),
    R is R1+R2.
