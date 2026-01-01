-module(memsim_gb_trees_backend).
-behaviour(memsim_backend).

-export([ delete/1
        , get/2
        , new/1
        , set/3
        ]).

new(Options) ->
  case proplists:get_bool(prepopulate, Options) of
    true ->
      gb_trees:from_orddict([{I, 0} || I <- lists:seq(0, 65535)]);
    false ->
      gb_trees:empty()
  end.

delete(_T) ->
  ok.

get(T, I) ->
  try gb_trees:get(I, T)
  catch error:_ -> 0 end.

set(T, I, V) ->
  try gb_trees:update(I, V, T)
  catch error:_ -> gb_trees:insert(I, V, T) end.
