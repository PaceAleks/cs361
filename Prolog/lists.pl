:- module(slide_lists, [member/2, append/3, append1/3, bsort/2]).

% Prolog1, pp. 38-39. Recursively try every position, including repeats.
member(X, [X|_]).
member(X, [_|Y]) :- member(X, Y).

% p. 40 prints append for the base case and append1 for the next rule.
% Both entry points use the same two clauses here.
append([], X, X).
append([H|T], Y, [H|Z]) :- append(T, Y, Z).
append1(X, Y, Z) :- append(X, Y, Z).

% p. 42. Cut after finding the first adjacent pair in the wrong order.
% Each swap removes one inversion, so a sorted list reaches the second rule.
bsort(L, S) :-
    append(U, [A,B|V], L),
    B < A, !,
    append(U, [B,A|V], M),
    bsort(M, S).
bsort(L, L).
