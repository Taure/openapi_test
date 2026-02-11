-module(openapi_test_posts_controller).
-export([list/1, show/1, create/1, comments/1]).

list(_Req) ->
    {json, #{posts => []}}.

show(_Req) ->
    {json, #{id => 1, title => <<"Hello">>, body => <<"World">>}}.

create(_Req) ->
    {status, 201, #{}, #{id => 1, title => <<"Hello">>}}.

comments(_Req) ->
    {json, #{comments => []}}.
