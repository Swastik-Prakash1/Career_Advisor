%% ============================================================================
%% knowledge_base.pl — Career Knowledge Base
%% AI-Based Career Advisor Using Logical Personality Reasoning
%% 
%% Authors: Swastik Prakash (9923103283), Pawni Jain (9923103048)
%% Course:  Artificial Intelligence (15B17CI574), JIIT Noida
%% Guide:   Dr. Ayushi Pandey
%% ============================================================================
%%
%% This module defines:
%%   1. Personality trait atoms
%%   2. Career rules as Horn clauses (backward chaining targets)
%%   3. career_requires/2 facts for scoring partial matches
%%   4. Career metadata (description, field, salary range)
%% ============================================================================

:- module(knowledge_base, [
    career/1,
    career_requires/2,
    career_description/2,
    career_field/2,
    career_avg_salary/2,
    all_traits/1
]).

%% Import the dynamic has_trait/1 from question_module at load time.
%% Since question_module asserts has_trait/1 into the 'user' module,
%% we reference it explicitly in career rules.
:- meta_predicate career(+).

%% ---------------------------------------------------------------------------
%% 1. Master list of all personality traits (15 traits)
%% ---------------------------------------------------------------------------
all_traits([
    analytical,
    creative,
    leadership,
    risk_taker,
    empathetic,
    detail_oriented,
    enjoys_math,
    high_energy,
    technical_mindset,
    communication_skills,
    problem_solver,
    artistic,
    patient,
    competitive,
    collaborative
]).

%% ---------------------------------------------------------------------------
%% 2. Career rules — Horn clauses for backward chaining
%%    Each career/1 rule succeeds only when all required traits are asserted.
%%    has_trait/1 is looked up in the 'user' module (global dynamic DB).
%% ---------------------------------------------------------------------------

career(software_engineer) :-
    user:has_trait(analytical),
    user:has_trait(technical_mindset),
    user:has_trait(problem_solver),
    user:has_trait(detail_oriented).

career(data_scientist) :-
    user:has_trait(analytical),
    user:has_trait(enjoys_math),
    user:has_trait(detail_oriented),
    user:has_trait(problem_solver).

career(entrepreneur) :-
    user:has_trait(leadership),
    user:has_trait(risk_taker),
    user:has_trait(creative),
    user:has_trait(high_energy),
    user:has_trait(competitive).

career(doctor) :-
    user:has_trait(empathetic),
    user:has_trait(detail_oriented),
    user:has_trait(patient),
    user:has_trait(problem_solver).

career(lawyer) :-
    user:has_trait(analytical),
    user:has_trait(communication_skills),
    user:has_trait(competitive),
    user:has_trait(detail_oriented).

career(teacher) :-
    user:has_trait(empathetic),
    user:has_trait(patient),
    user:has_trait(communication_skills),
    user:has_trait(collaborative).

career(designer) :-
    user:has_trait(creative),
    user:has_trait(artistic),
    user:has_trait(detail_oriented).

career(financial_analyst) :-
    user:has_trait(analytical),
    user:has_trait(enjoys_math),
    user:has_trait(detail_oriented),
    user:has_trait(competitive).

career(researcher) :-
    user:has_trait(analytical),
    user:has_trait(patient),
    user:has_trait(detail_oriented),
    user:has_trait(problem_solver).

career(journalist) :-
    user:has_trait(communication_skills),
    user:has_trait(creative),
    user:has_trait(high_energy),
    user:has_trait(risk_taker).

career(psychologist) :-
    user:has_trait(empathetic),
    user:has_trait(patient),
    user:has_trait(analytical),
    user:has_trait(communication_skills).

career(architect) :-
    user:has_trait(creative),
    user:has_trait(artistic),
    user:has_trait(detail_oriented),
    user:has_trait(technical_mindset).

career(product_manager) :-
    user:has_trait(leadership),
    user:has_trait(communication_skills),
    user:has_trait(analytical),
    user:has_trait(collaborative).

career(game_developer) :-
    user:has_trait(creative),
    user:has_trait(technical_mindset),
    user:has_trait(problem_solver),
    user:has_trait(artistic).

career(cybersecurity_analyst) :-
    user:has_trait(analytical),
    user:has_trait(technical_mindset),
    user:has_trait(detail_oriented),
    user:has_trait(problem_solver),
    user:has_trait(competitive).

%% ---------------------------------------------------------------------------
%% 3. career_requires/2 — enumerates each trait needed per career
%%    Used by the inference engine for partial-match scoring.
%% ---------------------------------------------------------------------------

% Software Engineer
career_requires(software_engineer, analytical).
career_requires(software_engineer, technical_mindset).
career_requires(software_engineer, problem_solver).
career_requires(software_engineer, detail_oriented).

% Data Scientist
career_requires(data_scientist, analytical).
career_requires(data_scientist, enjoys_math).
career_requires(data_scientist, detail_oriented).
career_requires(data_scientist, problem_solver).

% Entrepreneur
career_requires(entrepreneur, leadership).
career_requires(entrepreneur, risk_taker).
career_requires(entrepreneur, creative).
career_requires(entrepreneur, high_energy).
career_requires(entrepreneur, competitive).

% Doctor
career_requires(doctor, empathetic).
career_requires(doctor, detail_oriented).
career_requires(doctor, patient).
career_requires(doctor, problem_solver).

% Lawyer
career_requires(lawyer, analytical).
career_requires(lawyer, communication_skills).
career_requires(lawyer, competitive).
career_requires(lawyer, detail_oriented).

% Teacher
career_requires(teacher, empathetic).
career_requires(teacher, patient).
career_requires(teacher, communication_skills).
career_requires(teacher, collaborative).

% Designer
career_requires(designer, creative).
career_requires(designer, artistic).
career_requires(designer, detail_oriented).

% Financial Analyst
career_requires(financial_analyst, analytical).
career_requires(financial_analyst, enjoys_math).
career_requires(financial_analyst, detail_oriented).
career_requires(financial_analyst, competitive).

% Researcher
career_requires(researcher, analytical).
career_requires(researcher, patient).
career_requires(researcher, detail_oriented).
career_requires(researcher, problem_solver).

% Journalist
career_requires(journalist, communication_skills).
career_requires(journalist, creative).
career_requires(journalist, high_energy).
career_requires(journalist, risk_taker).

% Psychologist
career_requires(psychologist, empathetic).
career_requires(psychologist, patient).
career_requires(psychologist, analytical).
career_requires(psychologist, communication_skills).

% Architect
career_requires(architect, creative).
career_requires(architect, artistic).
career_requires(architect, detail_oriented).
career_requires(architect, technical_mindset).

% Product Manager
career_requires(product_manager, leadership).
career_requires(product_manager, communication_skills).
career_requires(product_manager, analytical).
career_requires(product_manager, collaborative).

% Game Developer
career_requires(game_developer, creative).
career_requires(game_developer, technical_mindset).
career_requires(game_developer, problem_solver).
career_requires(game_developer, artistic).

% Cybersecurity Analyst
career_requires(cybersecurity_analyst, analytical).
career_requires(cybersecurity_analyst, technical_mindset).
career_requires(cybersecurity_analyst, detail_oriented).
career_requires(cybersecurity_analyst, problem_solver).
career_requires(cybersecurity_analyst, competitive).

%% ---------------------------------------------------------------------------
%% 4. Career metadata — descriptions, fields, salary ranges
%% ---------------------------------------------------------------------------

career_description(software_engineer,
    'Design, develop, and maintain software systems and applications. Work with programming languages, frameworks, and development tools to build scalable solutions.').
career_description(data_scientist,
    'Extract insights from complex datasets using statistical analysis, machine learning, and data visualization. Transform raw data into actionable business intelligence.').
career_description(entrepreneur,
    'Identify market opportunities, build innovative businesses, and lead teams to execute on a vision. Navigate uncertainty and drive growth through strategic decision-making.').
career_description(doctor,
    'Diagnose and treat medical conditions, provide patient care, and contribute to public health. Requires extensive education and a commitment to lifelong learning.').
career_description(lawyer,
    'Advise clients on legal matters, represent them in court, and draft legal documents. Specializations include corporate law, criminal law, and intellectual property.').
career_description(teacher,
    'Educate and inspire students across various subjects and age groups. Design curricula, assess student progress, and foster a positive learning environment.').
career_description(designer,
    'Create visual concepts for digital and physical products. Combine aesthetics with functionality in UI/UX design, graphic design, or industrial design.').
career_description(financial_analyst,
    'Evaluate financial data, market trends, and investment opportunities. Provide recommendations for business decisions, portfolio management, and risk assessment.').
career_description(researcher,
    'Conduct systematic investigations to discover new knowledge or validate existing theories. Work in academia, R&D labs, or think tanks across scientific disciplines.').
career_description(journalist,
    'Investigate, report, and communicate news stories to the public. Work across print, digital, broadcast, and multimedia platforms to inform and engage audiences.').
career_description(psychologist,
    'Study human behavior and mental processes. Provide therapy, conduct research, and help individuals improve their mental health and well-being.').
career_description(architect,
    'Design buildings and structures that are functional, safe, and aesthetically pleasing. Balance creative vision with engineering constraints and building codes.').
career_description(product_manager,
    'Define product strategy, prioritize features, and coordinate cross-functional teams. Bridge the gap between business objectives, user needs, and technical capabilities.').
career_description(game_developer,
    'Create interactive entertainment experiences using game engines, programming, and artistic skills. Work on game mechanics, graphics, AI, and user experience.').
career_description(cybersecurity_analyst,
    'Protect organizations from cyber threats by monitoring networks, analyzing vulnerabilities, and implementing security measures. Respond to incidents and ensure compliance.').

% Career fields
career_field(software_engineer, 'Technology').
career_field(data_scientist, 'Technology / Analytics').
career_field(entrepreneur, 'Business').
career_field(doctor, 'Healthcare').
career_field(lawyer, 'Legal').
career_field(teacher, 'Education').
career_field(designer, 'Creative / Technology').
career_field(financial_analyst, 'Finance').
career_field(researcher, 'Academia / R&D').
career_field(journalist, 'Media / Communications').
career_field(psychologist, 'Healthcare / Social Science').
career_field(architect, 'Design / Engineering').
career_field(product_manager, 'Technology / Business').
career_field(game_developer, 'Entertainment / Technology').
career_field(cybersecurity_analyst, 'Technology / Security').

% Average salary ranges (INR LPA — Lakhs Per Annum)
career_avg_salary(software_engineer, '8-25 LPA').
career_avg_salary(data_scientist, '10-30 LPA').
career_avg_salary(entrepreneur, 'Variable (Equity-based)').
career_avg_salary(doctor, '8-25 LPA').
career_avg_salary(lawyer, '7-20 LPA').
career_avg_salary(teacher, '4-12 LPA').
career_avg_salary(designer, '5-18 LPA').
career_avg_salary(financial_analyst, '8-22 LPA').
career_avg_salary(researcher, '6-15 LPA').
career_avg_salary(journalist, '4-12 LPA').
career_avg_salary(psychologist, '5-15 LPA').
career_avg_salary(architect, '6-18 LPA').
career_avg_salary(product_manager, '12-35 LPA').
career_avg_salary(game_developer, '6-20 LPA').
career_avg_salary(cybersecurity_analyst, '8-25 LPA').
