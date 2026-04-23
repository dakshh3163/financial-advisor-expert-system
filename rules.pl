:- module(rules, [
    primary_recommendation/1,
    secondary_recommendation/1,
    avoid/1,
    goal_feasible/1
]).

:- use_module(facts).


% PRIMARY RECOMMENDATION
primary_recommendation(pay_debt) :-
    debt_level(high).

primary_recommendation(build_emergency_fund) :-
    savings_level(low).

primary_recommendation(invest) :-
    income(high), risk_appetite(high), debt_level(low).

primary_recommendation(control_spending) :-
    expenses(high).


% SECONDARY
secondary_recommendation(save_more) :-
    income(high), expenses(low).

secondary_recommendation(budgeting) :-
    expenses(high).

secondary_recommendation(diversify) :-
    risk_appetite(medium).


% AVOID
avoid(high_risk_investments) :-
    risk_appetite(low).

avoid(taking_more_debt) :-
    debt_level(high).

avoid(overspending) :-
    expenses(high).


% GOAL
goal_feasible(yes) :-
    goal(long_term),
    income(high),
    savings_level(high).

goal_feasible(maybe) :-
    goal(short_term),
    income(medium).

goal_feasible(no) :-
    savings_level(low).