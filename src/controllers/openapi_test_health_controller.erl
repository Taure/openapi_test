-module(openapi_test_health_controller).
-export([heartbeat/1, health/1]).

heartbeat(_Req) ->
    {json, #{status => <<"ok">>}}.

health(_Req) ->
    {json, #{status => <<"healthy">>, uptime => erlang:system_time(second)}}.
