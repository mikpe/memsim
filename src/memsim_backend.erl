-module(memsim_backend).

-export([ funs/1
        ]).

-type address() :: 0..65535.
-type handle() :: term().

-export_type([ address/0
             , handle/0
             ]).

-callback delete(handle()) -> any().
-callback get(handle(), address()) -> byte().
-callback new(proplists:proplist()) -> handle().
-callback set(handle(), address(), byte()) -> handle().

-spec funs(module()) -> map().
funs(CbMod) ->
  #{ delete => fun CbMod:delete/1
   , get => fun CbMod:get/2
   , new => fun CbMod:new/1
   , set => fun CbMod:set/3
   }.
