-module(memsim_counters_backend).
-behaviour(memsim_backend).

-export([ delete/1
        , get/2
        , new/1
        , set/3
        ]).

new(_Options) ->
  counters:new(65536, []).

delete(_C) ->
  ok.

get(C, I) ->
  counters:get(C, I+1).

set(C, I, V) ->
  counters:put(C, I+1, V),
  C.
