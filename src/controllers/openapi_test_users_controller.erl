-module(openapi_test_users_controller).
-export([list/1, show/1, create/1, update/1, delete/1]).

list(_Req) ->
    {json, #{users => []}}.

show(_Req) ->
    {json, #{id => 1, name => <<"Alice">>}}.

create(_Req) ->
    {status, 201, #{}, #{id => 1, name => <<"Alice">>}}.

update(_Req) ->
    {json, #{id => 1, name => <<"Updated">>}}.

delete(_Req) ->
    {status, 204}.
