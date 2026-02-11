-module(openapi_test_docs_controller).
-export([spec/1, swagger_ui/1]).

spec(_Req) ->
    File = filename:join([code:priv_dir(openapi_test), "assets", "openapi.json"]),
    {ok, Bin} = file:read_file(File),
    {status, 200, #{<<"content-type">> => <<"application/json">>}, Bin}.

swagger_ui(_Req) ->
    File = filename:join([code:priv_dir(openapi_test), "assets", "swagger.html"]),
    {ok, Bin} = file:read_file(File),
    {status, 200, #{<<"content-type">> => <<"text/html">>}, Bin}.
