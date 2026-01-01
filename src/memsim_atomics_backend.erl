-module(memsim_atomics_backend).
-behaviour(memsim_backend).

-export([ delete/1
        , get/2
        , new/1
        , set/3
        ]).

new(_Options) ->
  atomics:new(65536, []).

delete(_A) ->
  ok.

get(A, I) ->
  atomics:get(A, I+1).

set(A, I, V) ->
  atomics:put(A, I+1, V),
  A.
