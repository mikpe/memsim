-module(memsim_ets_backend).
-behaviour(memsim_backend).

-export([ delete/1
        , get/2
        , new/1
        , set/3
        ]).

new(Options) ->
  E = ets:new(undefined, [set, private, {keypos, 1}]),
  case proplists:get_bool(prepopulate, Options) of
    true ->
      [ets:insert(E, {I, 0}) || I <- lists:seq(0, 65535)];
    false ->
      ok
  end,
  E.

delete(E) ->
  ets:delete(E).

get(E, I) ->
  ets:lookup_element(E, I, 2, 0).

set(E, I, V) ->
  ets:insert(E, {I, V}),
  E.
