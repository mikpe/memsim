-module(memsim_maps_backend).
-behaviour(memsim_backend).

-export([ delete/1
        , get/2
        , new/1
        , set/3
        ]).

new(Options) ->
  case proplists:get_bool(prepopulate, Options) of
    true ->
      maps:from_keys(lists:seq(0, 65535), 0);
    false ->
      maps:new()
  end.

delete(_M) ->
  ok.

get(M, I) ->
  maps:get(I, M, 0).

set(M, I, V) ->
  maps:put(I, V, M).
