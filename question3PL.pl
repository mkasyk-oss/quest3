% 3. Охарактеризуйте структуру програми мовою Prolog. Які секції є обов’язковими?
% Facts (факти)
student(ivan).
parent(maria, oleg).

% Rules (правила)
sibling(X, Y) :- parent(Z, X), parent(Z, Y), X \= Y.

% Queries (запити)
% ?- sibling(ivan, petro).

% Також domains, predicates, clauses і goal

% 4. Які предикати використовуються для керування пошуком?

% cut (!)
max(X, Y, X) :- X >= Y, !.
max(_, Y, Y).

% fail
test :- write('Перший варіант'), fail.

% repeat
repeat.
repeat :- repeat.

% true
goal :- true.

% once/1
% ?- once(member(X, [1, 2, 3])).

% negation as failure
% ?- \+ member(4, [1, 2, 3]).

% if-then-else
% ?- (X > 0 -> write('Додатне') ; write('Не додатне')).

% 5. Яке призначення рекурсії у Prolog? Яка стратегія рекурсивного пошуку є більш ефективною?

ancestor(X, Y) :- parent(X, Y).
ancestor(X, Y) :- parent(X, Z), ancestor(Z, Y).

% 6. Як обробляються списки в Prolog?

first([H|_], H).

% 7. Як реалізують БД та БЗ у Prolog?

% БД як набір фактів
student(olena).
age(ivan, 20).
age(olena, 19).

% БЗ як факти + правила
parent(ivan, petro).
parent(petro, andriy).
grandparent(X, Z) :- parent(X, Y), parent(Y, Z).

% ?- grandparent(ivan, andriy).

% 8. Що таке наслідування при описанні предметної області у Prolog?

animal(cat).
animal(dog).

can_move(X) :- animal(X).

% ?- can_move(cat).
