:- module(logic, [man/1, mortal/1, e/0, f/0, b/0, c/0, a/0, p/2, g/2]).

% Prolog1, pp. 7 and 10. Modus ponens.
man(socrates).
mortal(X) :- man(X).

% pp. 20 and 25-26. Proving c reduces to e, f and b.
e.
f.
b.
c :- a, b.
a :- e, f.

% pp. 21-22 and 27-28. Also Programming Languages, pp. 32-33.
% p means parent, g means grandparent.
p(edward7, george5).
p(victoria, edward7).
p(alexandra, george5).
p(george6, elizabeth2).
p(george5, george6).

g(X, Y) :- p(X, Z), p(Z, Y).
