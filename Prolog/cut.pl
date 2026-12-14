:- module(cut_example, [f/2, f_checked/2]).

% Prolog1, p. 41. Use f(+X,-Y) with a fresh output.
f(0, 1) :- !.
f(_, 5).

% If the caller supplies 5, f(0,5) skips the first head entirely.
% Moving the output check after the cut avoids that problem.
f_checked(0, Y) :- !, Y = 1.
f_checked(_, 5).
