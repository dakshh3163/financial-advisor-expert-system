:- module(facts, [
    income/1, expenses/1, savings_level/1,
    debt_level/1, risk_appetite/1, goal/1,
    clear_facts/0
]).

:- dynamic income/1, expenses/1, savings_level/1,
           debt_level/1, risk_appetite/1, goal/1.

clear_facts :-
    retractall(income(_)),
    retractall(expenses(_)),
    retractall(savings_level(_)),
    retractall(debt_level(_)),
    retractall(risk_appetite(_)),
    retractall(goal(_)).