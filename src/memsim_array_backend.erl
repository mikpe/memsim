-module(memsim_array_backend).
-behaviour(memsim_backend).

-export([ delete/1
        , get/2
        , new/1
        , set/3
        ]).

new(Options) ->
  case proplists:get_bool(prepopulate, Options) of
    true ->
      array:fix(array:from_list(lists:duplicate(65536, 0)));
    false ->
      array:new(65536, [{default, 0}])
  end.

delete(_A) ->
  ok.

get(A, I) ->
  array:get(I, A).

set(A, I, V) ->
  array:set(I, V, A).
