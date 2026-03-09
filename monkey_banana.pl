position(door).
position(middle).
position(window).
monkey(door, onfloor).
box(window).
banana(middle).
act(state(P1,onfloor,B,H),walk(P1,P2),state(P2,onfloor,B,H)) :-
    position(P1),
    position(P2),
    P1 \= P2.
act(state(P1,onfloor,P1,H),push(P1,P2),state(P2,onfloor,P2,H)) :-
    position(P1),
    position(P2),
    P1 \= P2.
act(state(P,onfloor,P,H),climb,state(P,onbox,P,H)).
act(state(middle,onbox,middle,hasnot),grasp,state(middle,onbox,middle,has)).
canget(state(_,_,_,has), _, []).
canget(State1, Visited, [Action|RestPlan]) :-
    act(State1, Action, State2),
    \+ member(State2, Visited),
    canget(State2, [State2|Visited], RestPlan).
go :-
    monkey(MPos,MStatus),
    box(BPos),
    Initial = state(MPos,MStatus,BPos,hasnot),
    canget(Initial,[Initial],Plan),
    write('Plan = '), write(Plan).