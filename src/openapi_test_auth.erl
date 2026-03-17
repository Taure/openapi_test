-module(openapi_test_auth).

-export([validate_token/1]).

validate_token(#{req := Req} = _NovaReq) ->
    case cowboy_req:header(<<"authorization">>, Req) of
        <<"Bearer ", _Token/binary>> ->
            true;
        _ ->
            false
    end.
