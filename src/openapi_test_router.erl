-module(openapi_test_router).
-behaviour(nova_router).
-export([routes/1]).

routes(Environment) ->
    PublicRoutes = [
        {"/heartbeat", fun openapi_test_health_controller:heartbeat/1, #{methods => [get]}},
        {"/health", fun openapi_test_health_controller:health/1, #{methods => [get]}}
    ],
    ApiRoutes = [
        {"/users", fun openapi_test_users_controller:list/1, #{methods => [get]}},
        {"/users", fun openapi_test_users_controller:create/1, #{methods => [post]}},
        {"/users/:id", fun openapi_test_users_controller:show/1, #{methods => [get]}},
        {"/users/:id", fun openapi_test_users_controller:update/1, #{methods => [put]}},
        {"/users/:id", fun openapi_test_users_controller:delete/1, #{methods => [delete]}},
        {"/posts", fun openapi_test_posts_controller:list/1, #{methods => [get]}},
        {"/posts", fun openapi_test_posts_controller:create/1, #{methods => [post]}},
        {"/posts/:id", fun openapi_test_posts_controller:show/1, #{methods => [get]}},
        {"/posts/:id/comments", fun openapi_test_posts_controller:comments/1, #{methods => [get]}},
        {"/pets", fun openapi_test_pet_controller:list/1, #{methods => [get]}},
        {"/pets", fun openapi_test_pet_controller:create/1, #{methods => [post]}},
        {"/pets/:id", fun openapi_test_pet_controller:show/1, #{methods => [get]}},
        {"/pets/:id", fun openapi_test_pet_controller:update/1, #{methods => [put]}},
        {"/pets/:id", fun openapi_test_pet_controller:delete/1, #{methods => [delete]}}
    ],
    DevRoutes = case Environment of
        dev ->
            [{"/openapi.json", fun openapi_test_docs_controller:spec/1, #{methods => [get]}},
             {"/swagger", fun openapi_test_docs_controller:swagger_ui/1, #{methods => [get]}}];
        _ ->
            []
    end,
    [
        #{
            prefix => "",
            security => false,
            routes => PublicRoutes
        },
        #{
            prefix => "/api",
            security => fun openapi_test_auth:validate_token/1,
            plugins => [
                {pre_request, nova_cors_plugin, #{allow_origins => <<"*">>}},
                {pre_request, nova_request_logger, #{level => info}}
            ],
            routes => ApiRoutes
        },
        #{
            prefix => "/dev",
            security => false,
            plugins => [
                {pre_request, nova_request_logger, #{level => debug}}
            ],
            routes => DevRoutes
        }
    ].
