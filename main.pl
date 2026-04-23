:- use_module(input).
:- use_module(rules).
:- use_module(facts).

:- use_module('input.pl').
:- use_module('rules.pl').
:- use_module('facts.pl').

start :-
    clear_facts,
    ask_questions,
    generate_report.

generate_report :-
    nl, write('===== FINANCIAL REPORT ====='), nl,

    (primary_recommendation(P) -> true ; P = none),
    write('Primary Recommendation: '), write(P), nl,

    findall(S, secondary_recommendation(S), SList),
    write('Secondary Recommendations: '), write(SList), nl,

    findall(A, avoid(A), AList),
    write('What to Avoid: '), write(AList), nl,

    (goal_feasible(G) -> true ; G = unclear),
    write('Goal Feasibility: '), write(G), nl.

    