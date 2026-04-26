%% ============================================================================
%% question_module.pl — Question Bank & Trait Assertion
%% AI-Based Career Advisor Using Logical Personality Reasoning
%%
%% Authors: Swastik Prakash (9923103283), Pawni Jain (9923103048)
%% Course:  Artificial Intelligence (15B17CI574), JIIT Noida
%% Guide:   Dr. Ayushi Pandey
%% ============================================================================
%%
%% This module defines:
%%   1. The question bank — one question per personality trait
%%   2. Dynamic has_trait/1 assertion and management
%%   3. Utilities for bulk trait assertion and cleanup
%% ============================================================================

:- module(question_module, [
    question/2,
    assert_user_traits/1,
    retract_all_traits/0,
    get_all_questions/1,
    get_active_traits/1
]).

%% has_trait/1 is asserted into the 'user' module so that
%% knowledge_base.pl career rules can reference user:has_trait(X).
:- dynamic user:has_trait/1.

%% ---------------------------------------------------------------------------
%% 1. Question bank — one question per trait
%%    question(TraitAtom, QuestionText).
%% ---------------------------------------------------------------------------

question(analytical,
    'Do you enjoy analyzing data, spotting patterns, and solving logical puzzles?').
question(creative,
    'Do you often come up with original ideas or unconventional solutions?').
question(leadership,
    'Do you naturally take charge in group settings and enjoy guiding others?').
question(risk_taker,
    'Are you comfortable making bold decisions even when the outcome is uncertain?').
question(empathetic,
    'Do you deeply understand and share the feelings of others?').
question(detail_oriented,
    'Do you pay close attention to small details and strive for precision?').
question(enjoys_math,
    'Do you find mathematics interesting, engaging, and even enjoyable?').
question(high_energy,
    'Do you thrive in fast-paced environments and maintain high enthusiasm?').
question(technical_mindset,
    'Do you enjoy working with technology, code, or complex systems?').
question(communication_skills,
    'Are you effective at expressing ideas clearly, both in writing and speech?').
question(problem_solver,
    'Do you love tackling difficult problems and finding elegant solutions?').
question(artistic,
    'Do you have a strong sense of aesthetics and enjoy visual or performing arts?').
question(patient,
    'Can you stay calm and persistent even when progress is slow?').
question(competitive,
    'Do you feel motivated by competition and strive to outperform others?').
question(collaborative,
    'Do you prefer working in teams and value collective achievement?').

%% ---------------------------------------------------------------------------
%% 2. get_all_questions/1 — returns all questions as a list of pairs
%% ---------------------------------------------------------------------------
get_all_questions(Questions) :-
    findall(
        q(Trait, Text),
        question(Trait, Text),
        Questions
    ).

%% ---------------------------------------------------------------------------
%% 3. assert_user_traits/1 — takes a list of trait atoms, asserts each
%%    as user:has_trait(Trait). Cleans previous traits first.
%% ---------------------------------------------------------------------------
assert_user_traits(Traits) :-
    retract_all_traits,
    assert_traits_list(Traits).

assert_traits_list([]).
assert_traits_list([Trait|Rest]) :-
    ( user:has_trait(Trait) -> true ; assert(user:has_trait(Trait)) ),
    assert_traits_list(Rest).

%% ---------------------------------------------------------------------------
%% 4. retract_all_traits/0 — remove all asserted has_trait/1 facts
%% ---------------------------------------------------------------------------
retract_all_traits :-
    retractall(user:has_trait(_)).

%% ---------------------------------------------------------------------------
%% 5. get_active_traits/1 — returns currently asserted traits as a list
%% ---------------------------------------------------------------------------
get_active_traits(Traits) :-
    findall(T, user:has_trait(T), Traits).
