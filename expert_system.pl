fact(not_turning_on).
fact(charger_not_connected).
fact(overheating).
fact(fan_not_working).
fact(slow_performance).
fact(many_programs_running).
fact(no_sound).
fact(volume_muted).
fact(not_charging).
fact(charger_connected).

diagnosis(connect_charger) :-
    fact(not_turning_on),
    fact(charger_not_connected).

diagnosis(check_charger) :-
    fact(not_charging),
    fact(charger_connected).

diagnosis(fan_problem) :-
    fact(overheating),
    fact(fan_not_working).

diagnosis(close_unnecessary_programs) :-
    fact(slow_performance),
    fact(many_programs_running).

diagnosis(unmute_volume) :-
    fact(no_sound),
    fact(volume_muted).

start :-
    diagnosis(Solution),
    format('Recommended Action: ~w~n', [Solution]).