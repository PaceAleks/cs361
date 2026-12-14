% CS 361. Run from Prolog with swipl -q -s tests.pl -g run_checks -t halt
:- use_module(logic, []).
:- consult(likes).
:- use_module(examples, []).
:- use_module('./lists.pl', []).
:- use_module(cut, []).
:- use_module(exercises, []).
:- use_module(library(lists), [member/2, append/3, reverse/2]).

% test(Group, Answer, Goal, ExpectedAnswers).
% Collect every solution in order. [] means no proof. [true] means one proof.
test(logic, true, logic:man(socrates), [true]).
test(logic, true, logic:mortal(socrates), [true]).
test(logic, X, logic:mortal(X), [socrates]).
test(logic, true, logic:mortal(zeus), []).
test(logic, true, logic:c, [true]).
test(logic, true, (logic:a, logic:b), [true]).
test(logic, true, (logic:e, logic:f, logic:b), [true]).

test(royal, true, logic:p(alexandra,george5), [true]).
test(royal, true, logic:p(victoria,george5), []).
test(royal, true, logic:g(victoria,george5), [true]).
test(royal, X, logic:p(X,george5), [edward7,alexandra]).
test(royal, X, logic:g(victoria,X), [george5]).
test(royal, X, logic:g(X,george6), [edward7,alexandra]).
test(royal, X, (logic:p(victoria,X),logic:p(X,george5)), [edward7]).
test(royal, true, logic:g(george5,elizabeth2), [true]).
test(royal, true, logic:g(elizabeth2,george5), []).
test(royal, X-Y, logic:g(X,Y),
     [edward7-george6,victoria-george5,alexandra-george6,george5-elizabeth2]).

test(unification, X-Y, brotherof(john,X) = brotherof(Y,bill), [bill-john]).
test(unification, true, b = b, [true]).
test(unification, true, b = c, []).
test(unification, true, brotherof(john,X) = brotherof(X,bill), []).
test(unification, X-Y, p(john,jim) = p(X,Y), [john-jim]).
test(unification, true, unify_with_occurs_check(X,f(X)), []).
test(unification, true, (X = Y, X = sue, Y == sue), [true]).

test(likes, X, likes(mary,X), [sue,tom]).
test(likes, X, likes(X,mary), [john]).
test(likes, true, likes(john,mary), [true]).
test(likes, true, likes(mary,john), []).
test(likes, true, likes(nobody,_), []).
test(likes, X-Y, likes(X,Y), [john-mary,mary-sue,mary-tom]).

% Page 32. Test the result of random/1 by its range.
test(basics, X, X is 4+5, [9]).
test(basics, X, X is 8-3, [5]).
test(basics, X, X is 6*7, [42]).
test(basics, true, 5/2 =:= 2.5, [true]).
test(basics, X, X is 2^5, [32]).
test(basics, X, X is 23 mod 5, [3]).
test(basics, X, X is abs(-5), [5]).
test(basics, X, X is min(8,1), [1]).
test(basics, X, X is max(-4,-2), [-2]).
test(basics, X, X is sign(-10), [-1]).
test(basics, true, (X is random(10), integer(X), X >= 0, X < 10), [true]).
test(basics, true, (X is sin(pi/2), abs(X-1) < 1.0e-10), [true]).
test(basics, true, (3 > 2, 2 < 3, 2 >= 2, 3 =< 3), [true]).
test(basics, true, 5 < 5, []).
test(basics, true, var(_), [true]).
test(basics, true, (X = 3, nonvar(X), integer(X)), [true]).
test(basics, true, float(2.5), [true]).
test(basics, true, number(5), [true]).
test(basics, true, number(five), []).
test(basics, true, atom(hello), [true]).
test(basics, true, string("Hello"), [true]).
test(basics, true, string(""), [true]).
test(basics, true, atom("Hello"), []).

% prologexercise.pdf, problem 10. Structure and arithmetic are different.
test(operators, true, 12 is 2*6, [true]).
test(operators, true, 14 = 2*7, []).
test(operators, true, 14 == 2*7, []).
test(operators, true, 14 =:= 2*7, [true]).
test(operators, true, 2+3 =:= 3+2, [true]).
test(operators, true, 2+3 == 3+2, []).
test(operators, true, 12 \= 12, []).
test(operators, true, 14 =\= 2*6, [true]).
test(operators, true, 7-2 =\= 9-2, [true]).
test(operators, true, 14 \== 2*7, [true]).
test(operators, X, X = 2*7, [2*7]).
test(operators, X, X is 2*7, [14]).
test(operators, true, _ \= 3, []).
test(operators, true, _ \== 3, [true]).

test(numbers, Y, examples:f(0,Y), [1]).
test(numbers, Y, examples:f(8,Y), [5]).
test(numbers, Y, examples:f(-2,Y), []).
test(numbers, Y, examples:g(0,Y), [0]).
test(numbers, Y, examples:g(-3,Y), [-6]).
test(numbers, Y, examples:g(7,Y), [14]).
test(numbers, Y, examples:factorial(0,Y), [1]).
test(numbers, Y, examples:factorial(1,Y), [1]).
test(numbers, Y, examples:factorial(4,Y), [24]).
test(numbers, Y, examples:factorial(10,Y), [3628800]).
test(numbers, Y, examples:factorial(-1,Y), []).
test(numbers, true, examples:factorial(5,121), []).
test(numbers, Y, examples:fib(0,Y), [1]).
test(numbers, Y, examples:fib(1,Y), [1]).
test(numbers, Y, examples:fib(2,Y), [2]).
test(numbers, Y, examples:fib(7,Y), [21]).
test(numbers, Y, examples:fib(10,Y), [89]).
test(numbers, Y, examples:fib(-1,Y), []).

test(languages, L, examples:speaks(mary,L), [russian,english]).
test(languages, X, examples:speaks(X,english), [bob,mary]).
test(languages, true, examples:talkswith(bob,allen), []).
test(languages, Who, examples:talkswith(Who,allen), [mary]).
test(languages, Who, examples:talkswith(mary,Who), [allen,bob]).
test(languages, true, examples:talkswith(mary,mary), []).
test(languages, X-Y, examples:talkswith(X,Y),
     [allen-mary,bob-mary,mary-allen,mary-bob]).

test(lists, true, [] = [], [true]).
test(lists, X-Y, [X,Y] = [a,b], [a-b]).
test(lists, Y, [_,_,Y] = [1,2,3], [3]).
test(lists, H-T, [H|T] = [1,2,3], [1-[2,3]]).
test(lists, true, [_|_] = [], []).
test(lists, L, append([english,russian],[spanish],L), [[english,russian,spanish]]).
test(lists, N, length([],N), [0]).
test(lists, N, length([a,[b,c],d],N), [3]).
test(lists, R, reverse([a,b,c],R), [[c,b,a]]).
test(lists, R, reverse([],R), [[]]).
test(lists, X, member(X,[a,a,b]), [a,a,b]).
test(lists, R, sort([3,2,2,1],R), [[1,2,3]]).
test(lists, true, slide_lists:member(a,[]), []).
test(lists, true, slide_lists:member(b,[a,b,c]), [true]).
test(lists, true, slide_lists:member(z,[a,b,c]), []).
test(lists, X, slide_lists:member(X,[a,a,b]), [a,a,b]).
test(lists, true, slide_lists:member([a],[[a],b]), [true]).
test(lists, L, slide_lists:append([],[],L), [[]]).
test(lists, L, slide_lists:append([],[1],L), [[1]]).
test(lists, L, slide_lists:append([1,2],[],L), [[1,2]]).
test(lists, L, slide_lists:append([english,russian],[spanish],L), [[english,russian,spanish]]).
test(lists, L, slide_lists:append1([a,b],[c],L), [[a,b,c]]).
test(lists, A-B, slide_lists:append(A,B,[a,b]), [[]-[a,b],[a]-[b],[a,b]-[]]).
test(lists, true, slide_lists:append([x],[y],[y,x]), []).

test(cut, R, cut_example:f(0,R), [1]).
test(cut, R, cut_example:f(3,R), [5]).
test(cut, R, cut_example:f(-1,R), [5]).
test(cut, true, cut_example:f(0,5), [true]).
test(cut, true, cut_example:f_checked(0,5), []).
test(cut, R, cut_example:f_checked(0,R), [1]).
test(cut, R, cut_example:f_checked(3,R), [5]).
test(cut, S, slide_lists:bsort([5,2,3,1],S), [[1,2,3,5]]).
test(cut, S, slide_lists:bsort([],S), [[]]).
test(cut, S, slide_lists:bsort([4],S), [[4]]).
test(cut, S, slide_lists:bsort([1,2,3],S), [[1,2,3]]).
test(cut, S, slide_lists:bsort([4,3,2,1],S), [[1,2,3,4]]).
test(cut, S, slide_lists:bsort([3,2,2,1],S), [[1,2,2,3]]).
test(cut, S, slide_lists:bsort([-3,2,-5,0],S), [[-5,-3,0,2]]).
test(cut, true, slide_lists:bsort([3,2],[3,2]), []).

test(geometry, P, exercises:perimeterrectangle(3,4,P), [14]).
test(geometry, A, exercises:arearectangle(3,4,A), [12]).
test(geometry, A, exercises:arearectangle(0,4,A), [0]).
test(geometry, P, exercises:perimeterrectangle(-1,4,P), []).
test(geometry, true, (exercises:perimetercircle(2,P), abs(P-12.566370614359) < 1.0e-10), [true]).
test(geometry, true, (exercises:areadisk(3,A), abs(A-28.274333882308) < 1.0e-10), [true]).
test(geometry, A, exercises:areadisk(-2,A), []).
test(geometry, true, (exercises:degrees(pi/2,D), abs(D-90) < 1.0e-10), [true]).
test(geometry, true, (exercises:degrees(2*pi,D), abs(D-360) < 1.0e-10), [true]).
test(geometry, true, sqrt(49) =:= 7, [true]).
test(geometry, true, abs(cos(pi)+1) < 1.0e-10, [true]).
test(geometry, true, abs(tan(pi/4)-1) < 1.0e-10, [true]).
test(geometry, true, abs(log(exp(2))-2) < 1.0e-10, [true]).
test(geometry, true, (exercises:degreesToFahrenheit(0,T), T =:= 32), [true]).
test(geometry, true, (exercises:degreesToFahrenheit(100,T), T =:= 212), [true]).
test(geometry, true, (exercises:degreesToFahrenheit(-40,T), T =:= -40), [true]).

test(family, X, exercises:father(john,X), [paul,bill]).
test(family, X, exercises:father(jim,X), [andrew]).
test(family, X, exercises:brother(paul,X), [bill]).
test(family, true, exercises:brother(bill,paul), [true]).
test(family, true, exercises:brother(paul,paul), []).
test(family, true, exercises:brother(paul,andrew), []).
test(family, X, exercises:descendent(X,john), [paul,bill]).
test(family, true, exercises:descendent(john,paul), []).
test(family, X-Y, exercises:cousin(X,Y), []).
test(family, X-Y, exercises:grandson(X,Y), []).
test(family, X, extra_generation(exercises:grandson(X,john)), [sam,tom]).
test(family, X, extra_generation(exercises:cousin(sam,X)), [tom]).
test(family, true, extra_generation(exercises:descendent(sam,john)), [true]).
test(family, true, extra_generation(exercises:descendent(tom,paul)), []).
test(family, X, exercises:father(paul,X), []).

test(extras, R, exercises:f(1,R), [1]).
test(extras, R, exercises:f(0,R), [5]).
test(extras, R, exercises:f(-2,R), [5]).
test(extras, S, exercises:sumN(0,S), [0]).
test(extras, S, exercises:sumN(5,S), [15]).
test(extras, S, exercises:sumNFormula(100,S), [5050]).
test(extras, S, exercises:sumN(-1,S), []).
test(extras, S, exercises:sumNFormula(-1,S), []).
test(extras, true, forall(between(0,50,N), (exercises:sumN(N,S),exercises:sumNFormula(N,S))), [true]).
test(extras, L, exercises:doubleAll([],L), [[]]).
test(extras, L, exercises:doubleAll([1,3,5,7],L), [[2,6,10,14]]).
test(extras, L, exercises:doubleAll([-4,0,3],L), [[-8,0,6]]).

% Cross-check all 81 four-element lists over {-1,0,1}. Unlike sort/2,
% msort/2 keeps duplicates. Exact answer lists also catch extra solutions.
test(cross_check, true, forall(small_list(L),
     (msort(L,Sorted), findall(S,slide_lists:bsort(L,S),[Sorted]))), [true]).
test(cross_check, true, forall(small_list(L),
     findall(X,slide_lists:member(X,L),L)), [true]).
test(cross_check, true, forall(small_list(L),
     (findall(A-B,append(A,B,L),Splits),
      findall(A-B,slide_lists:append(A,B,L),Splits))), [true]).

small_list([A,B,C,D]) :-
    between(-1,1,A), between(-1,1,B), between(-1,1,C), between(-1,1,D).

extra_generation(Goal) :-
    setup_call_cleanup(
        (assertz(exercises:father(paul,sam), Ref1),
         assertz(exercises:father(bill,tom), Ref2)),
        call(Goal),
        (erase(Ref1), erase(Ref2))).

run_case(Group, Answer, Goal, Expected) :-
    findall(Answer, Goal, Actual),
    % Label variables consistently across the projection and query.
    numbervars(Answer-Goal, 0, _),
    (   Actual == Expected
    ->  format('PASS  ~w  ~p <- ~p   => ~p~n', [Group,Answer,Goal,Actual])
    ;   format('FAIL  ~w  ~p <- ~p   expected ~p, got ~p~n',
               [Group,Answer,Goal,Expected,Actual]),
        throw(error(test_failed(Group,Goal),run_case/4))
    ).

run_checks :-
    findall(Group,
            (test(Group,Answer,Goal,Expected),
             run_case(Group,Answer,Goal,Expected)),
            Passed),
    length(Passed,Count),
    Count > 0,
    format('~n~d Prolog checks passed.~n',[Count]).

run_traces :-
    setup_call_cleanup(trace(examples:factorial/2),
                       once(examples:factorial(4,X)), notraceall),
    X = 24,
    setup_call_cleanup(trace(slide_lists:bsort/2),
                       once(slide_lists:bsort([5,2,3,1],S)), notraceall),
    S = [1,2,3,5].
