-module(memsim).

-export([ bench/0
        , bench/1
        , bench/2
        ]).

-spec bench() -> [{number(), module(), proplists:proplist()}].
bench() ->
  Configs = configs(),
  Results0 = lists:map(fun({CbMod, Options}) -> {bench(CbMod, Options), CbMod, Options} end, Configs),
  Results1 = lists:sort(Results0),
  [{Base0, _, _} | _] = Results1,
  Base = max(Base0, 1),
  lists:map(fun({Time, CbMod, Options}) -> {Time/Base, CbMod, Options} end, Results1).

configs() ->
  [ {memsim_array_backend, []}
  , {memsim_array_backend, [prepopulate]}
  , {memsim_atomics_backend, []}
  , {memsim_counters_backend, []}
  , {memsim_ets_backend, []}
  , {memsim_ets_backend, [prepopulate]}
  , {memsim_gb_trees_backend, []}
  , {memsim_gb_trees_backend, [prepopulate]}
  , {memsim_maps_backend, []}
  , {memsim_maps_backend, [prepopulate]}
  , {memsim_nif_backend, []}
  , {memsim_persistent_term_backend, []}
  ].

-spec bench(module()) -> integer().
bench(CbMod) ->
  bench(CbMod, []).

-spec bench(module(), proplists:proplist()) -> integer().
bench(CbMod, Options) ->
  NrIter = proplists:get_value(nriter, Options, 1_000_000),
  Addresses = addresses(NrIter, []),
  #{ delete := Delete
   , get := Get
   , new := New
   , set := Set
   } = memsim_backend:funs(CbMod),
  Handle0 = New(Options),
  {Time, Handle} = timer:tc(fun() -> bench(Addresses, Get, Set, Handle0) end),
  Delete(Handle),
  Time.

addresses(0, Acc) -> Acc;
addresses(N, Acc) -> addresses(N - 1, [rand:uniform(65536) - 1 | Acc]).

bench(_Addresses = [], _Get, _Set, Handle) -> Handle;
bench([Addr | Addresses], Get, Set, Handle) ->
  _Op = Get(Handle, Addr),
  Data = Get(Handle, Addr),
  bench(Addresses, Get, Set, Set(Handle, Addr, Data)).
