--// LOGGER EXTREMO PROFISSIONAL V2

-- anti duplicação
if getgenv().EXTREME_LOGGER_SENT then
    return
end
getgenv().EXTREME_LOGGER_SENT = true

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketplaceService")
local UserInputService = game:GetService("UserInputService")
local Stats = game:GetService("Stats")
local LocalizationService = game:GetService("LocalizationService")

local player = Players.LocalPlayer

-- 🔗 SEU WEBHOOK
local WEBHOOK = "https://discord.com/api/webhooks/1472317160696316269/kIAPEjBGwN_4F-DFxKh24Tq-P2xUjsW0SuMr2OqtzgCK9Q5QwsBm0sBxGsT-lu7jb_3B"

pcall(function()

    -- Executor
    local executor = "Desconhecido"
    if identifyexecutor then
        executor = identifyexecutor()
    end

    -- Plataforma
    local platform = "PC"
    if UserInputService.TouchEnabled then
        platform = "Mobile"
    elseif UserInputService.GamepadEnabled then
        platform = "Console"
    end

    -- País
    local country = "Desconhecido"
    pcall(function()
        country = LocalizationService:GetCountryRegionForPlayerAsync(player)
    end)

    -- Nome do jogo
    local gamename = "Desconhecido"
    pcall(function()
        gamename = MarketplaceService:GetProductInfo(game.PlaceId).Name
    end)

    -- Avatar pequeno
    local avatar =
    "https://www.roblox.com/headshot-thumbnail/image?userId="
    ..player.UserId.."&width=420&height=420&format=png"

    -- Avatar grande (skin)
    local avatarFull =
    "https://www.roblox.com/bust-thumbnail/image?userId="
    ..player.UserId.."&width=420&height=420&format=png"

    -- Ping
    local ping = "Desconhecido"
    pcall(function()
        ping = math.floor(
        Stats.Network.ServerStatsItem["Data Ping"]:GetValue())
    end)

    -- FPS real
    local fps = "Desconhecido"
    pcall(function()
        fps = math.floor(1 / game:GetService("RunService").RenderStepped:Wait())
    end)

    -- Tempo
    local time = os.date("%d/%m/%Y %H:%M:%S")

    -- IDs
    local jobId = game.JobId
    local placeId = game.PlaceId
    local gameId = game.GameId

    -- Idade
    local accountAge = player.AccountAge

    -- DisplayName
    local displayName = player.DisplayName

    -- Players servidor
    local playerCount = #Players:GetPlayers()

    -- Inventário
    local items = {}
    pcall(function()

        for _,v in pairs(player.Backpack:GetChildren()) do
            table.insert(items, v.Name)
        end

        if player.Character then
            for _,v in pairs(player.Character:GetChildren()) do
                if v:IsA("Tool") then
                    table.insert(items,"[EQUIPPED] "..v.Name)
                end
            end
        end

    end)

    local inventory =
    #items > 0 and table.concat(items,"\n")
    or "Empty"

    -- Leaderstats
    local leaderstatsText = "None"

    pcall(function()

        local ls = player:FindFirstChild("leaderstats")

        if ls then

            local temp = {}

            for _,v in pairs(ls:GetChildren()) do
                table.insert(temp,
                v.Name..": "..tostring(v.Value))
            end

            leaderstatsText =
            table.concat(temp,"\n")

        end

    end)

    -- identificador
    local identifier =
    HttpService:GenerateGUID(false)

    -- Embed
    local data = {

        ["username"] = "Extreme Logger",
        ["avatar_url"] = avatar,

        ["embeds"] = {{

            ["title"] = "🚨 EXECUÇÃO DETECTADA 🚨",

            ["thumbnail"] = {
                ["url"] = avatar
            },

            ["image"] = {
                ["url"] = avatarFull
            },

            ["color"] = 16711680,

            ["fields"] = {

                {
                    ["name"] = "🧠 Identificador",
                    ["value"] = identifier,
                    ["inline"] = false
                },

                {
                    ["name"] = "👤 Nome",
                    ["value"] = player.Name,
                    ["inline"] = true
                },

                {
                    ["name"] = "🏷️ DisplayName",
                    ["value"] = displayName,
                    ["inline"] = true
                },

                {
                    ["name"] = "🆔 UserId",
                    ["value"] = tostring(player.UserId),
                    ["inline"] = true
                },

                {
                    ["name"] = "📅 Idade",
                    ["value"] = tostring(accountAge).." dias",
                    ["inline"] = true
                },

                {
                    ["name"] = "🌎 País",
                    ["value"] = country,
                    ["inline"] = true
                },

                {
                    ["name"] = "👥 Players servidor",
                    ["value"] = tostring(playerCount),
                    ["inline"] = true
                },

                {
                    ["name"] = "🎮 Jogo",
                    ["value"] = gamename,
                    ["inline"] = false
                },

                {
                    ["name"] = "🌐 JobId",
                    ["value"] = tostring(jobId),
                    ["inline"] = false
                },

                {
                    ["name"] = "📱 Plataforma",
                    ["value"] = platform,
                    ["inline"] = true
                },

                {
                    ["name"] = "⚡ Executor",
                    ["value"] = executor,
                    ["inline"] = true
                },

                {
                    ["name"] = "📶 Ping",
                    ["value"] = tostring(ping),
                    ["inline"] = true
                },

                {
                    ["name"] = "🎮 FPS",
                    ["value"] = tostring(fps),
                    ["inline"] = true
                },

                {
                    ["name"] = "💰 Leaderstats",
                    ["value"] = leaderstatsText,
                    ["inline"] = false
                },

                {
                    ["name"] = "🎒 Inventário",
                    ["value"] = "```"..inventory.."```",
                    ["inline"] = false
                },

                {
                    ["name"] = "🔗 Perfil",
                    ["value"] =
                    "https://www.roblox.com/users/"
                    ..player.UserId.."/profile",
                    ["inline"] = false
                },

                {
                    ["name"] = "⏰ Horário",
                    ["value"] = time,
                    ["inline"] = false
                }

            },

            ["footer"] = {
                ["text"] = "LOGGER EXTREMO V2"
            }

        }}

    }

    local request =
    http_request or request or syn.request

    if request then
        request({
            Url = WEBHOOK,
            Method = "POST",
            Headers = {
                ["Content-Type"] = "application/json"
            },
            Body = HttpService:JSONEncode(data)
        })
    end

end)
