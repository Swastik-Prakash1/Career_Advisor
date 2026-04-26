%% ============================================================================
%% demo_test.pl — CLI Demo Script (no browser needed)
%% Run: swipl demo_test.pl
%% ============================================================================

:- consult(knowledge_base).
:- consult(question_module).
:- consult(inference_engine).
:- consult(explanation_module).

run_demo :-
    format('~n=== Career Intelligence System — CLI Demo ===~n~n'),

    %% Test Case 1: Data Scientist Profile
    format('--- Test 1: Data Scientist Profile ---~n'),
    format('Asserting traits: analytical, enjoys_math, detail_oriented, problem_solver~n'),
    assert_user_traits([analytical, enjoys_math, detail_oriented, problem_solver]),
    find_matching_careers(Exact1),
    format('Exact matches (backward chaining): ~w~n', [Exact1]),
    rank_careers(Ranked1),
    format('Ranked careers: ~w~n~n', [Ranked1]),

    %% Test Case 2: Entrepreneur Profile
    format('--- Test 2: Entrepreneur Profile ---~n'),
    format('Asserting traits: leadership, risk_taker, creative, high_energy, competitive~n'),
    assert_user_traits([leadership, risk_taker, creative, high_energy, competitive]),
    find_matching_careers(Exact2),
    format('Exact matches: ~w~n', [Exact2]),
    rank_careers(Ranked2),
    format('Ranked careers: ~w~n~n', [Ranked2]),

    %% Test Case 3: Mixed Profile
    format('--- Test 3: Mixed Profile ---~n'),
    format('Asserting traits: analytical, creative, communication_skills, collaborative, empathetic~n'),
    assert_user_traits([analytical, creative, communication_skills, collaborative, empathetic]),
    find_matching_careers(Exact3),
    format('Exact matches: ~w~n', [Exact3]),
    rank_careers(Ranked3),
    format('Ranked careers: ~w~n~n', [Ranked3]),

    %% Test Case 4: Full Report
    format('--- Test 4: Full Report for Mixed Profile ---~n'),
    full_report(Report),
    print_report(Report),

    %% Cleanup
    retract_all_traits,
    format('~n=== Demo Complete ===~n').

print_report([]).
print_report([R|Rest]) :-
    get_dict(name, R, Name),
    get_dict(percentage, R, Pct),
    get_dict(explanation, R, Expl),
    format('  ~w (~w%): ~w~n', [Name, Pct, Expl]),
    print_report(Rest).

:- initialization(run_demo, main).
