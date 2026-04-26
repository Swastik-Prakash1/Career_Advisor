%% ============================================================================
%% explanation_module.pl — Explainable AI (XAI) Output Generation
%% AI-Based Career Advisor Using Logical Personality Reasoning
%%
%% Authors: Swastik Prakash (9923103283), Pawni Jain (9923103048)
%% Course:  Artificial Intelligence (15B17CI574), JIIT Noida
%% Guide:   Dr. Ayushi Pandey
%% ============================================================================
%%
%% This module implements:
%%   1. explain_career/2 — human-readable explanation per career
%%   2. full_report/1    — complete JSON-ready report for all ranked careers
%% ============================================================================

:- module(explanation_module, [
    explain_career/4,
    full_report/1
]).

:- use_module(knowledge_base).
:- use_module(inference_engine).

%% ---------------------------------------------------------------------------
%% 1. explain_career/4
%%    Given a career atom, returns:
%%      - MatchedTraits: list of traits the user has
%%      - MissingTraits: list of traits the user lacks
%%      - Explanation:   formatted human-readable string
%% ---------------------------------------------------------------------------
explain_career(Career, MatchedTraits, MissingTraits, Explanation) :-
    findall(T, (career_requires(Career, T), user:has_trait(T)), MatchedTraits),
    findall(T, (career_requires(Career, T), \+ user:has_trait(T)), MissingTraits),
    %% Build human-readable strings
    trait_list_string(MatchedTraits, MatchedStr),
    trait_list_string(MissingTraits, MissingStr),
    format_career_name(Career, PrettyName),
    %% Compose explanation
    ( MissingTraits == []
    ->  format(atom(Explanation),
            'You are an excellent match for ~w! All required traits are present: ~w.',
            [PrettyName, MatchedStr])
    ;   format(atom(Explanation),
            'You are a partial match for ~w. Matched traits: ~w. Consider developing: ~w.',
            [PrettyName, MatchedStr, MissingStr])
    ).

%% ---------------------------------------------------------------------------
%% 2. full_report/1
%%    Generates a complete report as a list of dicts, one per ranked career.
%%    Each dict contains: name, score, total, percentage, field, salary,
%%    description, matched_traits, missing_traits, explanation.
%% ---------------------------------------------------------------------------
full_report(Report) :-
    rank_careers(Ranked),
    maplist(build_career_report, Ranked, Report).

build_career_report(Score-Career, Dict) :-
    explain_career(Career, MatchedTraits, MissingTraits, Explanation),
    total_required(Career, Total),
    ( Total > 0
    ->  Percentage is round((Score / Total) * 100)
    ;   Percentage = 0
    ),
    career_description(Career, Description),
    career_field(Career, Field),
    career_avg_salary(Career, Salary),
    format_career_name(Career, PrettyName),
    Dict = career_result{
        name: PrettyName,
        id: Career,
        score: Score,
        total: Total,
        percentage: Percentage,
        field: Field,
        salary: Salary,
        description: Description,
        matched_traits: MatchedTraits,
        missing_traits: MissingTraits,
        explanation: Explanation
    }.

%% ---------------------------------------------------------------------------
%% Helpers
%% ---------------------------------------------------------------------------

%% Convert a list of trait atoms to a comma-separated string
trait_list_string([], 'none').
trait_list_string(Traits, Str) :-
    Traits \== [],
    maplist(format_trait, Traits, Formatted),
    atomic_list_concat(Formatted, ', ', Str).

%% Format a trait atom: replace underscores with spaces, capitalize
format_trait(Trait, Formatted) :-
    atom_string(Trait, S),
    split_string(S, "_", "", Parts),
    maplist(capitalize_word, Parts, Capitalized),
    atomics_to_text(Capitalized, ' ', Formatted).

capitalize_word(Word, Capitalized) :-
    string_code(1, Word, Code),
    to_upper(Code, Upper),
    string_length(Word, Len),
    ( Len > 1
    ->  sub_string(Word, 1, _, 0, Rest),
        char_code(UpperChar, Upper),
        atom_concat(UpperChar, Rest, Capitalized)
    ;   char_code(Capitalized, Upper)
    ).

%% Format career name: replace underscores, capitalize each word
format_career_name(Career, Pretty) :-
    atom_string(Career, S),
    split_string(S, "_", "", Parts),
    maplist(capitalize_word, Parts, Capitalized),
    atomics_to_text(Capitalized, ' ', Pretty).

%% Concatenate atoms with a separator
atomics_to_text([], _, '').
atomics_to_text([X], _, X).
atomics_to_text([X|Xs], Sep, Result) :-
    Xs \== [],
    atomics_to_text(Xs, Sep, Rest),
    atom_concat(X, Sep, WithSep),
    atom_concat(WithSep, Rest, Result).
