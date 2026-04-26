%% ============================================================================
%% career_advisor.pl — Main Entry Point: HTTP Server + Routes
%% AI-Based Career Advisor Using Logical Personality Reasoning
%%
%% Authors: Swastik Prakash (9923103283), Pawni Jain (9923103048)
%% Course:  Artificial Intelligence (15B17CI574), JIIT Noida
%% Guide:   Dr. Ayushi Pandey
%%
%% Run:  swipl career_advisor.pl
%% Open: http://localhost:8080
%% ============================================================================

:- use_module(library(http/thread_httpd)).
:- use_module(library(http/http_dispatch)).
:- use_module(library(http/http_json)).
:- use_module(library(http/http_parameters)).
:- use_module(library(http/html_write)).
:- use_module(library(http/http_files)).
:- use_module(library(http/http_cors)).

:- consult(knowledge_base).
:- consult(question_module).
:- consult(inference_engine).
:- consult(explanation_module).

%% Allow CORS for development
:- set_setting(http:cors, [*]).

%% ---------------------------------------------------------------------------
%% HTTP Route Definitions
%% ---------------------------------------------------------------------------
:- http_handler(root(.),       serve_frontend, []).
:- http_handler(root(api/questions), api_get_questions, []).
:- http_handler(root(api/analyze),   api_analyze, [method(post)]).
:- http_handler(root(api/reset),     api_reset, []).

%% Capture the directory of this file at load time
:- dynamic my_directory/1.
:- prolog_load_context(directory, Dir),
   assert(my_directory(Dir)).

%% ---------------------------------------------------------------------------
%% 1. serve_frontend/1 — serve the HTML file by reading its content
%% ---------------------------------------------------------------------------
serve_frontend(_Request) :-
    my_directory(Dir),
    directory_file_path(Dir, 'frontend.html', HtmlFile),
    read_file_to_string(HtmlFile, Html, []),
    format('Content-type: text/html; charset=utf-8~n~n'),
    format('~w', [Html]).

%% ---------------------------------------------------------------------------
%% 2. api_get_questions/1 — returns all questions as JSON array
%% ---------------------------------------------------------------------------
api_get_questions(_Request) :-
    cors_enable,
    get_all_questions(Questions),
    maplist(question_to_json, Questions, JsonList),
    reply_json_dict(_{questions: JsonList}).

question_to_json(q(Trait, Text), _{trait: Trait, question: Text}).

%% ---------------------------------------------------------------------------
%% 3. api_analyze/1 — accepts POST with traits, returns ranked careers
%% ---------------------------------------------------------------------------
api_analyze(Request) :-
    cors_enable,
    http_read_json_dict(Request, Body),
    %% Extract traits list from JSON body
    ( get_dict(traits, Body, TraitStrings)
    ->  maplist(atom_string, Traits, TraitStrings),
        assert_user_traits(Traits),
        full_report(Report),
        find_matching_careers(ExactMatches),
        get_active_traits(ActiveTraits),
        maplist(career_result_to_json, Report, JsonCareers),
        reply_json_dict(_{
            careers: JsonCareers,
            exact_matches: ExactMatches,
            active_traits: ActiveTraits,
            total_traits: 15
        })
    ;   reply_json_dict(_{error: 'Missing traits field in request body'}, [status(400)])
    ).

career_result_to_json(Dict, Json) :-
    get_dict(name, Dict, Name),
    get_dict(id, Dict, Id),
    get_dict(score, Dict, Score),
    get_dict(total, Dict, Total),
    get_dict(percentage, Dict, Pct),
    get_dict(field, Dict, Field),
    get_dict(salary, Dict, Salary),
    get_dict(description, Dict, Desc),
    get_dict(matched_traits, Dict, Matched),
    get_dict(missing_traits, Dict, Missing),
    get_dict(explanation, Dict, Expl),
    maplist(format_trait_json, Matched, MatchedFmt),
    maplist(format_trait_json, Missing, MissingFmt),
    Json = _{
        name: Name,
        id: Id,
        score: Score,
        total: Total,
        percentage: Pct,
        field: Field,
        salary: Salary,
        description: Desc,
        matched_traits: MatchedFmt,
        missing_traits: MissingFmt,
        explanation: Expl
    }.

format_trait_json(Trait, Str) :-
    atom_string(Trait, Str).

%% ---------------------------------------------------------------------------
%% 4. api_reset/1 — retracts all has_trait/1 facts
%% ---------------------------------------------------------------------------
api_reset(_Request) :-
    cors_enable,
    retract_all_traits,
    reply_json_dict(_{status: 'reset', message: 'All traits cleared'}).

%% ---------------------------------------------------------------------------
%% 5. Server startup
%% ---------------------------------------------------------------------------
start_server(Port) :-
    http_server(http_dispatch, [port(Port)]),
    format('~n========================================~n'),
    format('  Career Intelligence System v1.0~n'),
    format('  Powered by SWI-Prolog Inference Engine~n'),
    format('========================================~n'),
    format('  Server running at http://localhost:~w~n', [Port]),
    format('  Press Ctrl+C to stop~n'),
    format('========================================~n~n'),
    %% Block the main thread so the server keeps running
    thread_get_message(_).

:- initialization(start_server(8080), main).
