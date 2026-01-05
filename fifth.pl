:- use_module(library(lists)).

% Переместить первый элемент списка в конец списка
move_first_to_end([], []).
move_first_to_end([H|T], Result) :-
    append(T, [H], Result).

% Переместить последний элемент в начало списка
move_last_to_head([], []).
move_last_to_head(List, [Last|Front]) :-
    append(Front, [Last], List).

% 3. Удалить два последних элемента списка
delete_last_two(List, Result) :-
    append(Result, [_, _], List).

% 4. Удалить первое вхождение заданного элемента в списке
del_first_occ(_, [], []).
del_first_occ(X, [X|T], T) :- !.
del_first_occ(X, [H|T], [H|R]) :-
    del_first_occ(X, T, R).

% 5. Удалить все вхождения заданного элемента в списке
del_all_occ(_, [], []).
del_all_occ(X, [X|T], R) :-
    del_all_occ(X, T, R), !.
del_all_occ(X, [H|T], [H|R]) :-
    del_all_occ(X, T, R).

% 6. Удалить из списка повторяющиеся элементы (оставить уникальные)
remove_duplicates([], []).
remove_duplicates([H|T], [H|R]) :-
    del_all_occ(H, T, CleanT),
    remove_duplicates(CleanT, R).

% 7. Определить среднее арифметическое элементов списка
list_mean([], 0).
list_mean(List, Mean) :-
    sum_list(List, Sum),
    length(List, Len),
    Len > 0,
    Mean is Sum / Len.

% 8. Из заданного списка образовать палиндром
make_palindrome(List, Result) :-
    reverse(List, Rev),
    append(List, Rev, Result),
    writeln(Result).

% 9. Произвести циклический сдвиг элементов списка
cyclic_shift_left_1(List, Res) :- move_first_to_end(List, Res).
cyclic_shift_right_1(List, Res) :- move_last_to_head(List, Res).

% 9.2 Сдвиг на N
cyclic_shift_left_n(0, L, L) :- !.
cyclic_shift_left_n(_, [], []) :- !.
cyclic_shift_left_n(N, List, Result) :-
    length(List, Len),
    Len > 0,
    SplitIndex is N mod Len,
    length(Front, SplitIndex),
    append(Front, Back, List),
    append(Back, Front, Result).

% cyclic_shift_right_n(+N, +List, -Result)
cyclic_shift_right_n(N, List, Result) :-
    length(List, Len),
    Len > 0,
    LeftShift is Len - (N mod Len),
    cyclic_shift_left_n(LeftShift, List, Result).

% 10. Произвести сдвиг элементов списка (НЕ циклический, заполняем нулями)
linear_shift_left_1([_|T], Result) :- append(T, [0], Result).
linear_shift_right_1(List, [0|Front]) :- append(Front, [_], List).

% 10.2 На N позиций
linear_shift_left_n(N, List, Result) :-
    length(List, Len),
    (N >= Len -> length(Result, Len), maplist(=(0), Result);
     length(Prefix, N),
     append(Prefix, Rest, List),
     length(Zeros, N), maplist(=(0), Zeros),
     append(Rest, Zeros, Result)
    ).

linear_shift_right_n(N, List, Result) :-
    length(List, Len),
    (N >= Len -> length(Result, Len), maplist(=(0), Result);
     CutLen is Len - N,
     length(Keep, CutLen),
     append(Keep, _, List),
     length(Zeros, N), maplist(=(0), Zeros),
     append(Zeros, Keep, Result)
    ).

% 11. Разбить исходный список на два списка примерно одинаковой длины
split_half(List, L1, L2) :-
    length(List, Len),
    Half is Len // 2,
    length(L1, Half),
    append(L1, L2, List).

% 12. Разбить список на два: <= X и > X
split_by_val([], _, [], []).
split_by_val([H|T], X, [H|Le], Gr) :-
    H =< X, !,
    split_by_val(T, X, Le, Gr).
split_by_val([H|T], X, Le, [H|Gr]) :-
    H > X,
    split_by_val(T, X, Le, Gr).

% 13. Сумма на нечетных и четных местах (индексация с 1)
sum_odd_even([], 0, 0).
sum_odd_even([H], H, 0).
sum_odd_even([Odd, Even | T], SumOdd, SumEven) :-
    sum_odd_even(T, SO, SE),
    SumOdd is Odd + SO,
    SumEven is Even + SE.

% 14. Вывести первые N положительных элементов списка
first_n_positive(0, _, []) :- !.
first_n_positive(_, [], []).
first_n_positive(N, [H|T], [H|R]) :-
    H > 0, !,
    N1 is N - 1,
    first_n_positive(N1, T, R).
first_n_positive(N, [_|T], R) :-
    first_n_positive(N, T, R).

% 15. Подсчитать количество положительных и отрицательных элементов
count_pos_neg([], 0, 0).
count_pos_neg([H|T], P, N) :-
    count_pos_neg(T, P1, N1),
    (H > 0 -> P is P1 + 1, N is N1 ;
     H < 0 -> P is P1, N is N1 + 1 ;
     P is P1, N is N1).

% 16. Разность между максимальным и минимальным
diff_max_min(List, Diff) :-
    max_list(List, Max),
    min_list(List, Min),
    Diff is Max - Min.

% 17. Все элементы уменьшить на величину среднего арифметического
sub_mean_all(List, Result) :-
    list_mean(List, Mean),
    maplist(minus_val(Mean), List, Result).

minus_val(Sub, Val, Res) :- Res is Val - Sub.

% 18. Удалить начало списка до заданного элемента Х (включительно)
delete_until_x_inc(_, [], []).
delete_until_x_inc(X, [X|T], T) :- !.
delete_until_x_inc(X, [_|T], Result) :-
    delete_until_x_inc(X, T, Result).

% 19. Удалить конец списка, начиная с заданного элемента Х
delete_from_x_inc(_, [], []).
delete_from_x_inc(X, [X|_], []) :- !.
delete_from_x_inc(X, [H|T], [H|R]) :-
    delete_from_x_inc(X, T, R).

% 20. Удалить конец списка после заданного элемента Х
delete_after_x_exc(_, [], []).
delete_after_x_exc(X, [X|_], [X]) :- !.
delete_after_x_exc(X, [H|T], [H|R]) :-
    delete_after_x_exc(X, T, R).

% 21. Заменить в списке все элементы со значением Х на У
replace_all(_, _, [], []).
replace_all(X, Y, [X|T], [Y|R]) :- !,
    replace_all(X, Y, T, R).
replace_all(X, Y, [H|T], [H|R]) :-
    replace_all(X, Y, T, R).