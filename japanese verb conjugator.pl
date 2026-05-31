:- ['fulldisplay.pl'].

japanese([h,a,n,a,s,u], [verb, u, su]).
japanese([k,a,k,u], [verb, u, ku]).
japanese([t,a,t,s,u], [verb, u, tsu]).
japanese([n,o,m,u], [verb, u, mu]).
japanese([m,i,r,u], [verb, ru, ru]).


% Normal Verb Stems

japanese(Stem, [verbstem, ru]) :-
  japanese(Verb, [verb, ru, ru]),
  removelast(Verb, Temp),
  removelast(Temp, Stem).

japanese(Stem, [verbstem, u, tsu]) :-
  japanese(Verb, [verb, u, tsu]),
  removelast(Verb, Temp),
  removelast(Temp, Temp1),
  removelast(Temp1, Temp2),
  append(Temp2, [c,h], Stem).
  
japanese(Stem, [verbstem, u, su]) :-
  japanese(Verb, [verb, u, su]),
  removelast(Verb, Temp),
  removelast(Temp, Temp1),
  append(Temp1, [s,h], Stem).

japanese(Stem, [verbstem, u, u]) :-
  japanese(Verb, [verb, u, u]),
  removelast(Verb, Stem).

japanese(Stem, [verbstem, u, ru]) :-
  japanese(Verb, [verb, u, ru]),
  removelast(Verb, Stem).
  
japanese(Stem, [verbstem, u, ku]) :-
  japanese(Verb, [verb, u, ku]),
  removelast(Verb, Stem).
  
japanese(Stem, [verbstem, u, gu]) :-
  japanese(Verb, [verb, u, gu]),
  removelast(Verb, Stem).

japanese(Stem, [verbstem, u, mu]) :-
  japanese(Verb, [verb, u, mu]),
  removelast(Verb, Stem).
  
japanese(Stem, [verbstem, u, bu]) :-
  japanese(Verb, [verb, u, bu]),
  removelast(Verb, Stem).
  
japanese(Stem, [verbstem, u, nu]) :-
  japanese(Verb, [verb, u, nu]),
  removelast(Verb, Stem).
  
japanese(Stem, [verbstem, u]) :-
  japanese(Verb, [verbstem, u, _]),
  append(Verb, [i], Stem).

% Dictionary Forms

japanese(Dictionary, [conjugation, dictionary]) :-
  japanese(Verb, [verb, _, _]),
  Dictionary = Verb.

% Affirmative

  % Present
japanese(Present, [conjugation, present_affirmative]) :-
  japanese(Stem, [verbstem, _]),
  append(Stem, [m,a,s,u], Present).

  % Past
japanese(Past, [conjugation, past_affirmative]) :-
  japanese(Stem, [verbstem, _]),
  append(Stem, [m,a,s,h,i,t,a], Past).
 
  % Short
japanese(Short, [conjugation, short_affirmative]) :-
  japanese(Verb, [verb, _, _]),
  Short = Verb.
  
  % Past Short
japanese(Pastshort, [conjugation, pastshort_affirmative]) :-
  japanese(Te_stem, [stem, te]),
  append(Te_stem, [a], Pastshort).


% Negative

  % Present
japanese(Present, [conjugation, present_negative]) :-
  japanese(Stem, [verbstem, _]),
  append(Stem, [m,a,s,e,n], Present).

  % Past
japanese(Past, [conjugation, past_negative]) :-
  japanese(Present, [conjugation, present_negative]),
  append(Present, [d,e,s,h,i,t,a], Past).
   
  % Short
japanese(Short, [conjugation, short_negative]) :-
  japanese(Stem, [verbstem, ru]),
  append(Stem, [n,a,i], Short).

japanese(Short, [conjugation, short_negative]) :-
  japanese(Stem, [verbstem, u]),
  removelast(Stem, Temp),
  append(Temp, [a,n,a,i], Short).
  
  % Past Short
japanese(Pastshort, [conjugation, pastshort_negative]) :-
  japanese(Short, [conjugation, short_negative]),
  removelast(Short, Temp),
  append(Temp, [k,a,t,t,a], Pastshort).
  
  
% Potential form

japanese(Potential_stem, [stem, potential]) :-
  japanese(Stem, [verbstem, ru]),
  append(Stem, [r,a,r,e], Potential_stem).
  
japanese(Potential_stem, [stem, potential]) :-
  japanese(Stem, [potential_stem, u, _]),
  append(Stem, [e], Potential_stem).
  
japanese(Potential, [conjugation, potential]) :-
  japanese(Stem, [stem, potential]),
  append(Stem, [r,u], Potential).
  
  % Potential Verb Stems
  
japanese(Stem, [potential_stem, u, tsu]) :-
  japanese(Verb, [verb, u, tsu]),
  removelast(Verb, Temp),
  removelast(Temp, Stem).
  
japanese(Stem, [potential_stem, u, su]) :-
  japanese(Verb, [verb, u, su]),
  removelast(Verb, Stem).
  
japanese(Stem, [potential_stem, u, u]) :-
  japanese(Verb, [verbstem, u, u]),
  Stem = Verb.
 
japanese(Stem, [potential_stem, u, ru]) :-
  japanese(Verb, [verbstem, u, ru]),
  Stem = Verb.

japanese(Stem, [potential_stem, u, ku]) :-
  japanese(Verb, [verbstem, u, ku]),
  Stem = Verb.
  
japanese(Stem, [potential_stem, u, gu]) :-
  japanese(Verb, [verbstem, u, gu]),
  Stem = Verb.

japanese(Stem, [potential_stem, u, mu]) :-
  japanese(Verb, [verbstem, u, mu]),
  Stem = Verb.
  
japanese(Stem, [potential_stem, u, bu]) :-
  japanese(Verb, [verbstem, u, bu]),
  Stem = Verb.

japanese(Stem, [potential_stem, u, nu]) :-
  japanese(Verb, [verbstem, u, nu]),
  Stem = Verb.
  
  
% Volitional

japanese(Volitional, [conjugation, volitional]) :-
  japanese(Stem, [volitional_stem, _, _]),
  append(Stem, [o,u], Volitional).
  
japanese(Stem, [volitional_stem, ru, ru]) :-
  japanese(Verb, [verb, ru, ru]),
  removelast(Verb, Stem).

japanese(Stem, [volitional_stem, u, tsu]) :-
  japanese(Verb, [verb, u, tsu]),
  removelast(Verb, Temp),
  removelast(Temp, Stem).
  
japanese(Stem, [volitional_stem, u, su]) :-
  japanese(Verb, [verb, u, su]),
  removelast(Verb, Stem).

japanese(Stem, [volitional_stem, u, u]) :-
  japanese(Verb, [verb, u, u]),
  removelast(Verb, Stem).

japanese(Stem, [volitional_stem, u, ru]) :-
  japanese(Verb, [verb, u, ru]),
  removelast(Verb, Stem).
  
japanese(Stem, [volitional_stem, u, ku]) :-
  japanese(Verb, [verb, u, ku]),
  removelast(Verb, Stem).
  
japanese(Stem, [volitional_stem, u, gu]) :-
  japanese(Verb, [verb, u, gu]),
  removelast(Verb, Stem).

japanese(Stem, [volitional_stem, u, mu]) :-
  japanese(Verb, [verb, u, mu]),
  removelast(Verb, Stem).
  
japanese(Stem, [volitional_stem, u, bu]) :-
  japanese(Verb, [verb, u, bu]),
  removelast(Verb, Stem).
  
japanese(Stem, [volitional_stem, u, nu]) :-
  japanese(Verb, [verb, u, nu]),
  removelast(Verb, Stem).
  
  
% Te forms

japanese(Te, [conjugation, te]) :-
  japanese(Te_stem, [stem, te]),
  append(Te_stem, [e], Te).

  % U verbs, each ending is different, so different conjugation
  
    % te forms ending in tte for u-verbs
    
japanese(Stem, [stem, tte]) :-
  japanese(Verb, [verbstem, u, u]),  
  Stem = Verb.
  
japanese(Stem, [stem, tte]) :-
  japanese(Verb, [verbstem, u, tsu]),  
  removelast(Verb, Temp),
  removelast(Temp, Stem).
  
japanese(Stem, [stem, tte]) :-
  japanese(Verb, [verbstem, u, ru]),
  removelast(Verb, Stem).
  
japanese(Te_stem, [stem, te]) :-
  japanese(Stem, [stem, tte]),
  append(Stem, [t,t], Te_stem).
  
    % te forms ending in nde for u-verbs
japanese(Stem, [stem, nde]) :-
  japanese(Verb, [verbstem, u, mu]),
  removelast(Verb, Stem).
 
japanese(Stem, [stem, nde]) :-
  japanese(Verb, [verbstem, u, bu]),
  removelast(Verb, Stem).
  
japanese(Stem, [stem, nde]) :-
  japanese(Verb, [verbstem, u, nu]),
  removelast(Verb, Stem).
  
japanese(Te_stem, [stem, te]) :-
  japanese(Stem, [stem, nde]),
  append(Stem, [n,d], Te_stem).
  
    % te forms ending in ite for u-verbs
japanese(Te_stem, [stem, te]) :-
  japanese(Verb, [verbstem, u, ku]),
  removelast(Verb, Temp),
  append(Temp, [i,t], Te_stem).
  
    % te forms ending in ide for u-verbs
japanese(Te_stem, [stem, te]) :-
  japanese(Verb, [verbstem, u, gu]),
  removelast(Verb, Temp),
  append(Temp, [i,d], Te_stem).

    % te forms ending in shite for u-verbs
japanese(Te_stem, [stem, te]) :-
  japanese(Verb, [verbstem, u, su]),
  append(Verb, [i,t], Te_stem).

  % Ru verbs
japanese(Te_stem, [stem, te]) :-
  japanese(Stem, [verbstem, ru]),
  append(Stem, [t], Te_stem).
  

% Removing last element from a list

removelast([Head|Tail], List) :-
   removelast_last(Tail, List, Head).

removelast_last([], [], _).

removelast_last([Second|Head], [First|List], First) :-  
   removelast_last(Head, List, Second).