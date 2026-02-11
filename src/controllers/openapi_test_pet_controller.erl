-module(openapi_test_pet_controller).

-export([list/1, show/1, create/1, update/1, delete/1]).

list(#{req := _Req} = _NovaReq) ->
    {json, #{<<"message">> => <<"TODO">>}}.

show(#{req := _Req} = _NovaReq) ->
    {json, #{<<"message">> => <<"TODO">>}}.

create(#{req := _Req} = _NovaReq) ->
    {status, 201, #{}, #{<<"message">> => <<"TODO">>}}.

update(#{req := _Req} = _NovaReq) ->
    {json, #{<<"message">> => <<"TODO">>}}.

delete(#{req := _Req} = _NovaReq) ->
    {status, 204}.

