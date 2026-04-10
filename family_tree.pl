% =========================
% FAMILY TREE (ADVANCED)
% =========================

father(john, mary).
father(john, mike).
father(mike, tom).
father(mike, lisa).

mother(susan, mary).
mother(susan, mike).
mother(mary, alice).
mother(mary, bob).

male(john).
male(mike).
male(tom).
male(bob).

female(susan).
female(mary).
female(alice).
female(lisa).

% Parent
parent(X, Y) :- father(X, Y).
parent(X, Y) :- mother(X, Y).

% Child
child(X, Y) :- parent(Y, X).

% Grandparent
grandparent(X, Y) :- parent(X, Z), parent(Z, Y).

% Sibling
sibling(X, Y) :-
    parent(P, X),
    parent(P, Y),
    X \= Y.

% Cousin
cousin(X, Y) :-
    parent(P1, X),
    parent(P2, Y),
    sibling(P1, P2).

% Descendant (Recursive)
descendant(X, Y) :- parent(Y, X).
descendant(X, Y) :-
    parent(Z, X),
    descendant(Z, Y).