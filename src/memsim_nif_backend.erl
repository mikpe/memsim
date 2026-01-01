-module(memsim_nif_backend).
-behaviour(memsim_backend).

-export([ delete/1
        , get/2
        , new/1
        , set/3
        ]).

-on_load(init/0).

init() ->
  PrivDir = code:priv_dir(memsim),
  SoName = filename:join(PrivDir, ?MODULE_STRING),
  ok = erlang:load_nif(SoName, 0).

new(_Options) ->
  erlang:nif_error(nif_library_not_loaded).

delete(_Handle) ->
  erlang:nif_error(nif_library_not_loaded).

get(_Handle, _I) ->
  erlang:nif_error(nif_library_not_loaded).

set(_Handle, _I, _V) ->
  erlang:nif_error(nif_library_not_loaded).
