memsim
======

An Erlang/OTP library for benchmarking various implementations for
simulating a 64KB RAM in Erlang.

Build
-----

    $ make

You'll need an Erlang/OTP installation and a C compiler for the NIF.

Usage
-----

    $ make shell
    > memsim:bench().

There's also memsim:bench/1 and /2 for more control. See the sources.
