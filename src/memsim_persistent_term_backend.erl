-module(memsim_persistent_term_backend).
-behaviour(memsim_backend).

-export([ delete/1
        , get/2
        , new/1
        , set/3
        ]).

new(_Options) ->
  ok.

delete(_Handle) ->
  ok.

get(_Handle, I) ->
  persistent_term:get(I, 0).

set(_Handle, I, V) ->
  persistent_term:put(I, V).
