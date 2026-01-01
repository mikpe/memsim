#include <erl_nif.h>

static unsigned char mem[65536];

static ERL_NIF_TERM
memsim_new_nif(ErlNifEnv *env, int argc, const ERL_NIF_TERM argv[])
{
    return enif_make_int(env, 0);
}

static ERL_NIF_TERM
memsim_delete_nif(ErlNifEnv *env, int argc, const ERL_NIF_TERM argv[])
{
    return enif_make_int(env, 0);
}

static ERL_NIF_TERM
memsim_get_nif(ErlNifEnv *env, int argc, const ERL_NIF_TERM argv[])
{
    int i;

    if (!enif_get_int(env, argv[1], &i)
	|| i < 0
	|| i > 65535)
	return enif_make_badarg(env);
    return enif_make_int(env, mem[i]);
}

static ERL_NIF_TERM
memsim_set_nif(ErlNifEnv *env, int argc, const ERL_NIF_TERM argv[])
{
    int i, v;

    if (!enif_get_int(env, argv[1], &i)
	|| i < 0
	|| i > 65535
	|| !enif_get_int(env, argv[2], &v)
	|| v < 0
	|| v > 255)
	return enif_make_badarg(env);
    mem[i] = v;
    return argv[2];
}

static ErlNifFunc nif_funcs[] = {
    { "new", 1, memsim_new_nif },
    { "delete", 1, memsim_delete_nif },
    { "get", 2, memsim_get_nif },
    { "set", 3, memsim_set_nif },
};

ERL_NIF_INIT(memsim_nif_backend, nif_funcs, /*load=*/NULL, /*reload=*/NULL, /*upgrade=*/NULL, /*unload=*/NULL);
