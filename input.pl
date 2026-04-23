:- module(input, [ask_questions/0]).

:- use_module(facts).

ask_questions :-
    write('--- Enter Financial Details ---'), nl,

    write('Income (low/medium/high): '),
    read(I), assert(income(I)),

    write('Expenses (low/medium/high): '),
    read(E), assert(expenses(E)),

    write('Savings (low/medium/high): '),
    read(S), assert(savings_level(S)),

    write('Debt (low/medium/high): '),
    read(D), assert(debt_level(D)),

    write('Risk Appetite (low/medium/high): '),
    read(R), assert(risk_appetite(R)),

    write('Goal (short_term/long_term/wealth_building): '),
    read(G), assert(goal(G)).