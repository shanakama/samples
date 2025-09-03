-- script.lua
local redis = require("redis")
local cjson = require("cjson")

local redis_host = "127.0.0.1"
local redis_port = 6379
local cache_key = "#routing#a19e258e-f9c1-4e02-a245-fa9f43a3888e-dev-internal.e1-us-east-azure.internal.preview-dv.choreoapis.dev#a19e258e-f9c1-4e02-a245-fa9f43a3888e#/ofrn/ballerina-component/v1"

-- Extract the JWT token from the "Authorization" header
local authorization_header = ngx.var.http_authorization
if not authorization_header then
    return;
end

local jwt_token = string.match(authorization_header, "^Bearer%s+(.+)$")

-- Set the "x-jwt-assertion" header using the extracted token
ngx.req.set_header("x-jwt-assertion", jwt_token)

-- Remove the original "Authorization" header
ngx.req.clear_header("Authorization")
