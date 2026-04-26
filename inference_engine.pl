%% ============================================================================
%% inference_engine.pl — Backward Chaining Inference with Scoring
%% AI-Based Career Advisor Using Logical Personality Reasoning
%%
%% Authors: Swastik Prakash (9923103283), Pawni Jain (9923103048)
%% Course:  Artificial Intelligence (15B17CI574), JIIT Noida
%% Guide:   Dr. Ayushi Pandey
%% ============================================================================
%%
%% This module implements:
%%   1. find_matching_careers/1 — exact matches via backward chaining
%%   2. score_career/2          — partial match scoring
%%   3. total_required/2        — total traits a career requires
%%   4. rank_careers/1          — ranked list sorted by score (descending)
%% ============================================================================

:- module(inference_engine, [
    find_matching_careers/1,
    score_career/2,
    total_required/2,
    rank_careers/1
]).

:- use_module(knowledge_base).

%% ---------------------------------------------------------------------------
%% 1. find_matching_careers/1
%%    Uses Prolog's backward chaining: career(C) triggers the Horn clause
%%    rules in knowledge_base.pl, which check user:has_trait/1 facts.
%%    Only fully-satisfied careers are returned.
%% ---------------------------------------------------------------------------
find_matching_careers(Careers) :-
    findall(C, career(C), Careers).

%% ---------------------------------------------------------------------------
%% 2. score_career/2
%%    Counts how many of a career's required traits the user possesses.
%%    Uses career_requires/2 facts for enumeration.
%% ---------------------------------------------------------------------------
score_career(Career, Score) :-
    findall(T, (career_requires(Career, T), user:has_trait(T)), Matched),
    length(Matched, Score).

%% ---------------------------------------------------------------------------
%% 3. total_required/2
%%    Returns the total number of traits required for a given career.
%% ---------------------------------------------------------------------------
total_required(Career, Total) :-
    findall(T, career_requires(Career, T), All),
    length(All, Total).

%% ---------------------------------------------------------------------------
%% 4. rank_careers/1
%%    Scores every known career, filters out those with Score < 2,
%%    and sorts descending by score. Returns list of Score-Career pairs.
%% ---------------------------------------------------------------------------
rank_careers(Ranked) :-
    %% Collect all distinct careers from career_requires/2
    findall(Career, career_requires(Career, _), CareersRaw),
    sort(CareersRaw, Careers),
    %% Score each career
    maplist(score_and_pair, Careers, Pairs),
    %% Filter: keep only careers with Score >= 2
    include(above_threshold, Pairs, Filtered),
    %% Sort descending by score
    sort(0, @>=, Filtered, Ranked).

%% Helper: create a Score-Career pair
score_and_pair(Career, Score-Career) :-
    score_career(Career, Score).

%% Helper: filter predicate — keep if score >= 2
above_threshold(Score-_Career) :-
    Score >= 2.
