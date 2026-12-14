local Players = game:GetService("Players")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local gameFolder = game:GetService("ReplicatedStorage"):WaitForChild("DiamondGame")

local Travel = {}
local pending = {}

local function readPlaceId(name)
 local value = gameFolder:GetAttribute(name)
 return if type(value) == "number" and value > 0 and value % 1 == 0 then value else nil
end

Travel.LobbyId = readPlaceId("LobbyPlaceId")
Travel.WorkshopId = readPlaceId("WorkshopPlaceId")
local linked = Travel.LobbyId ~= nil and Travel.WorkshopId ~= nil and Travel.LobbyId ~= Travel.WorkshopId
Travel.IsLobby = linked and game.PlaceId == Travel.LobbyId
Travel.IsWorkshop = linked and game.PlaceId == Travel.WorkshopId

local function ident(value)
 return type(value) == "string" and #value == 36 and value:match("^[%x%-]+$") ~= nil
end

function Travel.ValidateArrival(join, userId)
 if join.SourceGameId ~= game.GameId or join.SourcePlaceId ~= Travel.LobbyId then return nil end
 local data = join.TeleportData
 if type(data) ~= "table" or data.Version ~= 1 or data.Direction ~= "Workshop" or not ident(data.MatchId) then return nil end
 if type(data.Members) ~= "table" or #data.Members < 1 or #data.Members > 4 then return nil end
 local members = {}
 for _, id in data.Members do
  if type(id) ~= "number" or not math.isfinite(id) or id % 1 ~= 0 or members[id] then return nil end
  members[id] = true
 end
 if not members[userId] or not members[data.HostUserId] or data.Chapter ~= 1 then return nil end
 return data
end

function Travel.ReadArrival(player)
 if not Travel.IsWorkshop then return nil end
 return Travel.ValidateArrival(player:GetJoinData(), player.UserId)
end

function Travel.IsReturn(player)
 if not Travel.IsLobby then return false end
 local join = player:GetJoinData()
 local data = join.TeleportData
 return join.SourceGameId == game.GameId and join.SourcePlaceId == Travel.WorkshopId
  and type(data) == "table" and data.Version == 1 and data.Direction == "Lobby"
end

local function fail(player, flight)
 if pending[player] ~= flight then return end
 pending[player] = nil
 flight.OnFailed(player)
end

local function dispatch(placeId, players, options, onFailed)
 if #players == 0 then return end
 local requests = {}
 for _, player in players do
  local flight = {OnFailed = onFailed, PlaceId = placeId, Payload = options:GetTeleportData(), Retries = 0}
  pending[player] = flight
  requests[player] = flight
  task.delay(40, function()
   if player.Parent == Players then fail(player, flight) end
  end)
 end
 local ok, err = pcall(TeleportService.TeleportAsync, TeleportService, placeId, players, options)
 if not ok then
  warn("Diamond teleport could not start: " .. tostring(err))
  for player, flight in requests do fail(player, flight) end
 end
end

function Travel.SendGroup(players, hostUserId, chapter, onFailed)
 local ids = {}
 for _, player in players do table.insert(ids, player.UserId) end
 local matchId = HttpService:GenerateGUID(false)
 local options = Instance.new("TeleportOptions")
 options.ReservedServerId = matchId
 options:SetTeleportData({Version = 1, Direction = "Workshop", MatchId = matchId,
  Members = ids, HostUserId = hostUserId, Chapter = chapter})
 dispatch(Travel.WorkshopId, players, options, onFailed)
end

function Travel.GoToLobby(player, onFailed)
 local options = Instance.new("TeleportOptions")
 options:SetTeleportData({Version = 1, Direction = "Lobby"})
 dispatch(Travel.LobbyId, {player}, options, onFailed)
end

TeleportService.TeleportInitFailed:Connect(function(player, result, message, placeId, options)
 local flight = pending[player]
 if not flight or flight.PlaceId ~= placeId or not options then return end
 local data = options:GetTeleportData()
 if type(data) ~= "table" or data.Direction ~= flight.Payload.Direction or data.MatchId ~= flight.Payload.MatchId then return end
 if flight.Retries == 0 and (result == Enum.TeleportResult.Failure or result == Enum.TeleportResult.Flooded) then
  flight.Retries = 1
  task.delay(if result == Enum.TeleportResult.Flooded then 6 else 1, function()
   if player.Parent ~= Players or pending[player] ~= flight then return end
   local ok, err = pcall(TeleportService.TeleportAsync, TeleportService, placeId, {player}, options)
   if not ok then warn("Diamond teleport retry: " .. tostring(err)) fail(player, flight) end
  end)
 else
  warn("Diamond teleport failed: " .. tostring(message))
  fail(player, flight)
 end
end)

Players.PlayerRemoving:Connect(function(player)
 pending[player] = nil
end)

return Travel
