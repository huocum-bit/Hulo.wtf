local controlValueA = 3238
local controlValueB = 1420
local controlFlagA = true
local controlFlagB = true
do
    do
        do
            do
                do
                    do
                        do
                            do
                                do
                                    local secondaryValue
                                    do
                                        if _G.oxymod then
                                            return
                                        end
                                        _G.oxymod = true
                                        cloneref = cloneref or function(inputValue)
                                            return inputValue
                                        end
                                        do
                                            local cloneReference = cloneref
                                            createInstance = Instance.new
                                            createTweenInfo = TweenInfo.new
                                            createUDim = UDim.new
                                            createUDim2 = UDim2.new
                                            fromOffset = UDim2.fromOffset
                                            createVector2 = Vector2.new
                                            createVector3 = Vector3.new
                                            createCFrame = CFrame.new
                                            colorFromRGB = Color3.fromRGB
                                            formatString = string.format
                                            clampValue = math.clamp
                                            floorValue = math.floor
                                            maxValue = math.max
                                            minValue = math.min
                                            arcSin = math.asin
                                            toRadians = math.rad
                                            randomValue = math.random
                                            bitwiseXor = bit32.bxor
                                            clearTable = table.clear
                                            concatTable = table.concat
                                            createTable = table.create
                                            findInTable = table.find
                                            insertIntoTable = table.insert
                                            stringByte = string.byte
                                            stringChar = string.char
                                            spawnTask = task.spawn
                                            delayTask = task.delay
                                            deferTask = task.defer
                                            waitTask = task.wait
                                            globalEnvironment = getgenv()
                                            ReplicatedStorage = cloneReference(game:GetService("ReplicatedStorage"))
                                            UserInputService = cloneReference(game:GetService("UserInputService"))
                                            httpService = cloneReference(game:GetService("HttpService"))
                                            local runService = cloneReference(game:GetService("RunService"))
                                            TweenService = cloneReference(game:GetService("TweenService"))
                                            Players = cloneReference(game:GetService("Players"))
                                            Debris = cloneReference(game:GetService("Debris"))
                                            local statsService = cloneReference(game:GetService("Stats"))
                                            Workspace = cloneReference(game:GetService("Workspace"))
                                            createTween = TweenService.Create
                                            teleportService = cloneReference(game:GetService("TeleportService"))
                                            repeat
                                                waitTask()
                                            until game:IsLoaded()
                                            localPlayer = Players.LocalPlayer
                                            name = localPlayer.Name
                                            currentCamera = Workspace.CurrentCamera
                                            Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
                                                currentCamera = Workspace.CurrentCamera
                                            end)
                                            remotes = ReplicatedStorage:WaitForChild("Remotes", 10)
                                            packages = ReplicatedStorage.Packages
                                            controllers = ReplicatedStorage.Controllers
                                            balls = Workspace.Balls
                                            alive = Workspace.Alive
                                            runtime = Workspace.Runtime
                                            dataPing = statsService.Network.ServerStatsItem["Data Ping"]
                                            heartbeat = runService.Heartbeat
                                            preSimulation = runService.PreSimulation
                                            postSimulation = runService.PostSimulation
                                        end
                                    end
                                    swordEventConnections = {
                                        parry_connections = {
                                        },
                                        fire_sword_connections = {
                                        },
                                        play_parry = nil,
                                        sword_fn = nil,
                                    }
                                    if remotes and type(getconnections) == "function" then
                                        do
                                            local parrySuccessAll = remotes:WaitForChild("ParrySuccessAll", 10)
                                            if parrySuccessAll then
                                                local tertiaryValue, quaternaryValue = pcall(getconnections, parrySuccessAll.OnClientEvent)
                                                if tertiaryValue and type(quaternaryValue) == "table" then
                                                    for _, auxiliaryValue in quaternaryValue, nil, nil do
                                                        do
                                                            local candidateValue, resultValue = pcall(function()
                                                                return auxiliaryValue.Function
                                                            end)
                                                            if candidateValue and type(resultValue) == "function" then
                                                                insertIntoTable(swordEventConnections.parry_connections, auxiliaryValue)
                                                                swordEventConnections.play_parry = resultValue
                                                            end
                                                        end
                                                    end
                                                end
                                            end
                                        end
                                        local tertiaryValue = remotes:WaitForChild("FireSwordInfo", 10)
                                        if tertiaryValue then
                                            local quaternaryValue, auxiliaryValue = pcall(getconnections, tertiaryValue.OnClientEvent)
                                            if quaternaryValue and type(auxiliaryValue) == "table" then
                                                for _, candidateValue in auxiliaryValue, nil, nil do
                                                    local resultValue, errorValue = pcall(function()
                                                        return candidateValue.Function
                                                    end)
                                                    if resultValue and type(errorValue) == "function" then
                                                        insertIntoTable(swordEventConnections.fire_sword_connections, candidateValue)
                                                        swordEventConnections.sword_fn = errorValue
                                                    end
                                                end
                                            end
                                        end
                                    end
                                    configStorage = {
                                        folder = "oxymod",
                                    }
                                    configStorage.storage_ok = type(readfile) == "function" and type(writefile) == "function"
                                    configStorage.last_saved = {
                                    }
                                    configStorage.has_saved = false
                                    configStorage.defaults = {
                                        accuracy = 100,
                                        curve_keybind = false,
                                        manual_notify = false,
                                        curve_notify = false,
                                        curve_method = "camera",
                                        manual_spam = "E",
                                        mobile_triggerbot_button = false,
                                        mobile_manual_spam_button = false,
                                        ability_esp = false,
                                        auto_parry = false,
                                        ball_debug = false,
                                        ball_trail = false,
                                        auto_spam = false,
                                        random_target = false,
                                        unlock_all = false,
                                        last_equipped_sword = "",
                                        last_equipped_explosion = "",
                                        favorite_swords = {
                                        },
                                        favorite_explosions = {
                                        },
                                        deleted_swords = {
                                        },
                                        deleted_explosions = {
                                        },
                                        fflag_profile = "default",
                                        fflag_json = "",
                                        fflag_auto_load = false,
                                        antilag = false,
                                        no_render = false,
                                        device_spoof_type = "PC",
                                    }
                                    configStorage.path = configStorage.folder .. "/config.json"
                                    configStorage.fflag_folder = configStorage.folder .. "/fflags"
                                    configStorage.trim = function(inputValue)
                                        return tostring(inputValue or ""):match("^%s*(.-)%s*$")
                                    end
                                    configStorage.ensure_folder = function()
                                        local tertiaryValue = "function"
                                        if type(makefolder) ~= tertiaryValue then
                                            return
                                        end
                                        local quaternaryValue = "function"
                                        local conditionFlagA = false
                                        if type(isfolder) == quaternaryValue then
                                            local auxiliaryValue
                                            auxiliaryValue, conditionFlagA = pcall(isfolder, configStorage.folder)
                                            conditionFlagA = auxiliaryValue and conditionFlagA
                                        end
                                        if not conditionFlagA then
                                            pcall(makefolder, configStorage.folder)
                                        end
                                    end
                                    configStorage.ensure_fflag_folder = function()
                                        configStorage.ensure_folder()
                                        if type(makefolder) ~= "function" then
                                            return
                                        end
                                        local tertiaryValue = "function"
                                        local conditionFlagA = false
                                        if type(isfolder) == tertiaryValue then
                                            local quaternaryValue
                                            quaternaryValue, conditionFlagA = pcall(isfolder, configStorage.fflag_folder)
                                            conditionFlagA = quaternaryValue and conditionFlagA
                                        end
                                        if not conditionFlagA then
                                            pcall(makefolder, configStorage.fflag_folder)
                                        end
                                    end
                                    configStorage.copy = function(inputValue)
                                        local tertiaryValue = "table"
                                        if type(inputValue) ~= tertiaryValue then
                                            return inputValue
                                        end
                                        local ballState = {
                                        }
                                        for k, quaternaryValue in inputValue, nil, nil do
                                            ballState[k] = configStorage.copy(quaternaryValue)
                                        end
                                        return ballState
                                    end
                                    configStorage.equal = function(inputValue, secondaryInput)
                                        if inputValue == secondaryInput then
                                            return true
                                        end
                                        local tertiaryValue = "table"
                                        if type(inputValue) ~= tertiaryValue or type(secondaryInput) ~= "table" then
                                            return false
                                        end
                                        for k, quaternaryValue in inputValue, nil, nil do
                                            local auxiliaryValue = "table"
                                            if type(quaternaryValue) == auxiliaryValue then
                                                if not configStorage.equal(quaternaryValue, secondaryInput[k]) then
                                                    return false
                                                end
                                                continue
                                            end
                                            if secondaryInput[k] ~= quaternaryValue then
                                                return false
                                            end
                                        end
                                        for k in secondaryInput, nil, nil do
                                            if inputValue[k] == nil then
                                                return false
                                            end
                                        end
                                        return true
                                    end
                                    configStorage.valid_key = function(inputValue)
                                        if type(inputValue) ~= "string" then
                                            return false
                                        end
                                        local tertiaryValue, quaternaryValue = pcall(function()
                                            return Enum.KeyCode[inputValue]
                                        end)
                                        return tertiaryValue and quaternaryValue ~= nil
                                    end
                                    curveMethods = {
                                        "camera",
                                        "dot",
                                        "backwards",
                                        "slow",
                                        "upwards",
                                        "left",
                                        "right",
                                        "random",
                                    }
                                    configStorage.normalize = function(inputValue)
                                        local ballState = {
                                        }
                                        for k, tertiaryValue in configStorage.defaults, nil, nil do
                                            local conditionFlagA = type(inputValue) == "table" and inputValue[k] or nil
                                            local quaternaryValue = "table"
                                            if type(tertiaryValue) == quaternaryValue then
                                                ballState[k] = type(conditionFlagA) == "table" and configStorage.copy(conditionFlagA) or configStorage.copy(tertiaryValue)
                                            else
                                                ballState[k] = type(conditionFlagA) == type(tertiaryValue) and conditionFlagA or tertiaryValue
                                            end
                                        end
                                        ballState.accuracy = clampValue(floorValue(ballState.accuracy + 0.5), 1, 100)
                                        if not findInTable(curveMethods, ballState.curve_method) then
                                            ballState.curve_method = configStorage.defaults.curve_method
                                        end
                                        if not configStorage.valid_key(ballState.manual_spam) then
                                            ballState.manual_spam = configStorage.defaults.manual_spam
                                        end
                                        ballState.fflag_profile = configStorage.trim(ballState.fflag_profile)
                                        if ballState.fflag_profile == "" then
                                            ballState.fflag_profile = configStorage.defaults.fflag_profile
                                        end
                                        return ballState
                                    end
                                    do
                                        local data = nil
                                        if configStorage.storage_ok then
                                            configStorage.ensure_folder()
                                            pcall(function()
                                                data = httpService:JSONDecode(readfile(configStorage.path))
                                            end)
                                        end
                                        _G.config = configStorage.normalize(data)
                                    end
                                    config = _G.config
                                    configStorage.changed = function()
                                        if not configStorage.has_saved then
                                            return true
                                        end
                                        for k in configStorage.defaults, nil, nil do
                                            local tertiaryValue = configStorage.last_saved[k]
                                            local quaternaryValue = config[k]
                                            if type(tertiaryValue) == "table" or type(quaternaryValue) == "table" then
                                                if not configStorage.equal(tertiaryValue, quaternaryValue) then
                                                    return true
                                                end
                                                continue
                                            end
                                            if tertiaryValue ~= quaternaryValue then
                                                return true
                                            end
                                        end
                                        return false
                                    end
                                    configStorage.save = function()
                                        if not (not configStorage.storage_ok or not configStorage.changed()) then
                                            local ballState = {
                                            }
                                            for k, tertiaryValue in configStorage.defaults, nil, nil do
                                                local quaternaryValue = config[k]
                                                if type(tertiaryValue) == "table" then
                                                    ballState[k] = type(quaternaryValue) == "table" and configStorage.copy(quaternaryValue) or configStorage.copy(tertiaryValue)
                                                else
                                                    ballState[k] = type(quaternaryValue) == type(tertiaryValue) and quaternaryValue or tertiaryValue
                                                end
                                            end
                                            local tertiaryValue, quaternaryValue = pcall(function()
                                                return httpService:JSONEncode(ballState)
                                            end)
                                            if not tertiaryValue then
                                                return
                                            end
                                            configStorage.ensure_folder()
                                            if not pcall(writefile, configStorage.path, quaternaryValue) then
                                                return
                                            end
                                            for k in configStorage.defaults, nil, nil do
                                                local auxiliaryValue = ballState[k]
                                                configStorage.last_saved[k] = type(auxiliaryValue) == "table" and configStorage.copy(auxiliaryValue) or auxiliaryValue
                                            end
                                            configStorage.has_saved = true
                                            return
                                        end
                                        if not (controlValueA <= 3227) then
                                            return
                                        end
                                        while true do

                                        end
                                    end
                                    fflagProfiles = {
                                        dropdown = nil,
                                        path = function(inputValue)
                                            local tertiaryValue = configStorage.trim(inputValue)
                                            if tertiaryValue == "" then
                                                return nil, "profile name is empty"
                                            end
                                            local sanitizedProfileName = tertiaryValue:gsub("[<>:\"/\\|%?%*%c]", "_"):sub(1, 64)
                                            return configStorage.fflag_folder .. "/" .. sanitizedProfileName .. ".json", nil, sanitizedProfileName
                                        end,
                                        decode = function(inputValue)
                                            if type(inputValue) ~= "string" or configStorage.trim(inputValue) == "" then
                                                return nil, "fflags json is empty"
                                            end
                                            local tertiaryValue, quaternaryValue = pcall(function()
                                                return httpService:JSONDecode(inputValue)
                                            end)
                                            if not tertiaryValue or type(quaternaryValue) ~= "table" then
                                                return nil, "invalid fflags json"
                                            end
                                            local ballState = {
                                            }
                                            local auxiliaryValue = 0
                                            for k, candidateValue in quaternaryValue, nil, nil do
                                                local resultValue = "string"
                                                if type(k) ~= resultValue or configStorage.trim(k) == "" then
                                                    return nil, "every fflag needs a valid string name"
                                                end
                                                local errorValue = "string"
                                                if type(candidateValue) ~= errorValue and type(candidateValue) ~= "number" and type(candidateValue) ~= "boolean" then
                                                    return nil, "fflag values must be strings, numbers, or booleans"
                                                end
                                                ballState[k] = tostring(candidateValue)
                                                auxiliaryValue = auxiliaryValue + 1
                                            end
                                            if auxiliaryValue == 0 then
                                                return nil, "fflags json has no flags"
                                            end
                                            return ballState, nil, auxiliaryValue
                                        end,
                                        apply = function(inputValue)
                                            if type(setfflag) ~= "function" then
                                                return false, "setfflag is unavailable in this executor"
                                            end
                                            local tertiaryValue, quaternaryValue, auxiliaryValue = fflagProfiles.decode(inputValue)
                                            if not tertiaryValue then
                                                return false, quaternaryValue
                                            end
                                            local ballState = {
                                            }
                                            for k, candidateValue in tertiaryValue, nil, nil do
                                                if not pcall(setfflag, k, candidateValue) then
                                                    insertIntoTable(ballState, k)
                                                end
                                            end
                                            if #ballState > 0 then
                                                table.sort(ballState)
                                                return false, formatString("failed to apply %d/%d fflags: %s", #ballState, auxiliaryValue, concatTable(ballState, ", "))
                                            end
                                            return true, formatString("applied %d fflags", auxiliaryValue)
                                        end,
                                        save_profile = function(inputValue, secondaryInput)
                                            if not configStorage.storage_ok then
                                                return false, "file storage is unavailable"
                                            end
                                            local tertiaryValue, quaternaryValue = fflagProfiles.decode(secondaryInput)
                                            if not tertiaryValue then
                                                if true then
                                                    return false, quaternaryValue
                                                end
                                                while true do

                                                end
                                            end
                                            local auxiliaryValue, candidateValue, resultValue = fflagProfiles.path(inputValue)
                                            if not auxiliaryValue then
                                                return false, candidateValue
                                            end
                                            local errorValue, encodedValue = pcall(function()
                                                return httpService:JSONEncode(tertiaryValue)
                                            end)
                                            if not errorValue then
                                                return false, "could not encode the fflags profile"
                                            end
                                            configStorage.ensure_fflag_folder()
                                            if not pcall(writefile, auxiliaryValue, encodedValue) then
                                                return false, "could not save the fflags profile"
                                            end
                                            return true, encodedValue, resultValue
                                        end,
                                        load_profile = function(inputValue)
                                            if not configStorage.storage_ok then
                                                return false, "file storage is unavailable"
                                            end
                                            local tertiaryValue, quaternaryValue = fflagProfiles.path(inputValue)
                                            if not tertiaryValue then
                                                return false, quaternaryValue
                                            end
                                            local auxiliaryValue, candidateValue = pcall(readfile, tertiaryValue)
                                            if not auxiliaryValue or type(candidateValue) ~= "string" then
                                                return false, "fflags profile was not found"
                                            end
                                            local resultValue, errorValue = fflagProfiles.decode(candidateValue)
                                            if not resultValue then
                                                return false, errorValue
                                            end
                                            return true, candidateValue
                                        end,
                                        list = function()
                                            local tertiaryValue = "function"
                                            if type(listfiles) ~= tertiaryValue then
                                                return nil, "listfiles is unavailable in this executor"
                                            end
                                            configStorage.ensure_fflag_folder()
                                            local quaternaryValue, auxiliaryValue = pcall(listfiles, configStorage.fflag_folder)
                                            if not quaternaryValue or type(auxiliaryValue) ~= "table" then
                                                return nil, "could not list the fflags profiles"
                                            end
                                            local ballState = {
                                            }
                                            local spamController = {
                                            }
                                            for _, candidateValue in auxiliaryValue, nil, nil do
                                                local match = tostring(candidateValue):gsub("\\", "/"):match("([^/]+)%.json$")
                                                if match and not spamController[match] then
                                                    spamController[match] = true
                                                    insertIntoTable(ballState, match)
                                                end
                                            end
                                            table.sort(ballState, function(inputValue, secondaryInput)
                                                return inputValue:lower() < secondaryInput:lower()
                                            end)
                                            return ballState
                                        end,
                                        delete = function(inputValue)
                                            if type(delfile) ~= "function" then
                                                return false, "delfile is unavailable in this executor"
                                            end
                                            local tertiaryValue, quaternaryValue = fflagProfiles.path(inputValue)
                                            if not tertiaryValue then
                                                return false, quaternaryValue
                                            end
                                            if not pcall(delfile, tertiaryValue) then
                                                return false, "could not delete the fflags profile"
                                            end
                                            return true
                                        end,
                                    }
                                end
                            end
                            runtimeConnections = nil
                            if config.fflag_auto_load then
                                local secondaryValue
                                do
                                    local fflagJson = config.fflag_json
                                    local tertiaryValue
                                    tertiaryValue, secondaryValue = fflagProfiles.load_profile(config.fflag_profile)
                                    if tertiaryValue then
                                        config.fflag_json = secondaryValue
                                    else
                                        secondaryValue = fflagJson
                                    end
                                end
                                local tertiaryValue, quaternaryValue = fflagProfiles.apply(secondaryValue)
                                runtimeConnections = {
                                    ok = tertiaryValue,
                                    message = quaternaryValue,
                                }
                            end
                            configStorage.save()
                            spawnTask(function()
                                while _G.oxymod do
                                    waitTask(1)
                                    configStorage.save()
                                end
                            end)
-- ================================================================
                            -- hulo.wtf CUSTOM UI  (replaces NeverLose lib entirely)
                            -- bypass system below is UNTOUCHED
                            -- ================================================================
                            local _TS  = game:GetService("TweenService")
                            local _UIS = game:GetService("UserInputService")
                            local _lp  = Players.LocalPlayer
                            local _T = {
                                bg        = Color3.fromRGB(8,8,12),
                                surface   = Color3.fromRGB(14,14,20),
                                card      = Color3.fromRGB(18,18,26),
                                accent    = Color3.fromRGB(120,80,255),
                                accentDim = Color3.fromRGB(70,45,170),
                                accentGlow= Color3.fromRGB(150,110,255),
                                text      = Color3.fromRGB(230,230,240),
                                textDim   = Color3.fromRGB(130,130,150),
                                success   = Color3.fromRGB(80,210,130),
                                danger    = Color3.fromRGB(255,80,80),
                                border    = Color3.fromRGB(35,35,55),
                            }
                            local function _tw(o,p,t,s,d) _TS:Create(o,TweenInfo.new(t or .18,s or Enum.EasingStyle.Quart,d or Enum.EasingDirection.Out),p):Play() end
                            local function _mk(cls,props) local o=Instance.new(cls) for k,v in props do if k~="Parent" then o[k]=v end end o.Parent=props.Parent return o end
                            local function _corner(p,r) _mk("UICorner",{CornerRadius=UDim.new(0,r or 8),Parent=p}) end
                            local function _stroke(p,c,t) _mk("UIStroke",{Color=c or _T.border,Thickness=t or 1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Parent=p}) end
                            local function _shadow(p)
                                _mk("ImageLabel",{Name="Shadow",AnchorPoint=Vector2.new(.5,.5),BackgroundTransparency=1,
                                Position=UDim2.new(.5,0,.5,6),Size=UDim2.new(1,40,1,40),
                                Image="rbxassetid://6014261993",ImageColor3=Color3.new(0,0,0),ImageTransparency=.55,
                                ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(49,49,450,450),ZIndex=-1,Parent=p})
                            end
                            -- notification system
                            local _notifGui = _mk("ScreenGui",{Name="HuloNotifs",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=200,Parent=_lp:WaitForChild("PlayerGui")})
                            local _notifStack = {}
                            local _NW,_NH,_NP = 290,58,8
                            notificationService = {
                                notify = function(_,data)
                                    local title = data.title or ""
                                    local body  = data.content or ""
                                    local dur   = data.duration or 3
                                    local kind  = data.kind
                                    local acol  = kind=="error" and _T.danger or kind=="success" and _T.success or _T.accent
                                    local idx   = #_notifStack+1
                                    local yB    = 20+(idx-1)*(_NH+_NP)
                                    local fr = _mk("Frame",{AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,_NW+30,0,yB),Size=UDim2.new(0,_NW,0,_NH),BackgroundColor3=_T.card,BorderSizePixel=0,Parent=_notifGui})
                                    _corner(fr,10) _stroke(fr,acol,1) _shadow(fr)
                                    _mk("Frame",{Size=UDim2.new(0,3,1,-16),Position=UDim2.new(0,8,0,8),BackgroundColor3=acol,BorderSizePixel=0,Parent=fr}) 
                                    _mk("TextLabel",{Position=UDim2.new(0,20,0,8),Size=UDim2.new(1,-28,0,16),BackgroundTransparency=1,Text=title,TextColor3=_T.text,TextSize=13,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left,Parent=fr})
                                    _mk("TextLabel",{Position=UDim2.new(0,20,0,27),Size=UDim2.new(1,-28,0,20),BackgroundTransparency=1,Text=body,TextColor3=_T.textDim,TextSize=11,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,Parent=fr})
                                    local pg=_mk("Frame",{AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,0),Size=UDim2.new(1,0,0,2),BackgroundColor3=acol,BorderSizePixel=0,Parent=fr})
                                    _corner(pg,1)
                                    table.insert(_notifStack,fr)
                                    _tw(fr,{Position=UDim2.new(1,-16,0,yB)},.3,Enum.EasingStyle.Back,Enum.EasingDirection.Out)
                                    task.spawn(function()
                                        task.wait(.1)
                                        _tw(pg,{Size=UDim2.new(0,0,0,2)},dur-.1,Enum.EasingStyle.Linear)
                                        task.wait(dur)
                                        _tw(fr,{Position=UDim2.new(1,_NW+30,0,yB),BackgroundTransparency=1},.2)
                                        task.wait(.25) fr:Destroy()
                                        local fi=table.find(_notifStack,fr) if fi then table.remove(_notifStack,fi) end
                                        for i2,f2 in _notifStack do _tw(f2,{Position=UDim2.new(1,-16,0,20+(i2-1)*(_NH+_NP))},.2) end
                                    end)
                                end
                            }
                            -- main window
                            local _WIN_W,_WIN_H,_TAB_H = 480,500,36
                            local _drag,_dragStart,_dragPos
                            local _winGui = _mk("ScreenGui",{Name="HuloWTF",ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=100,Parent=_lp:WaitForChild("PlayerGui")})
                            local _win = _mk("Frame",{Name="Window",AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(.5,0,.5,0),Size=UDim2.new(0,0,0,0),BackgroundColor3=_T.bg,BorderSizePixel=0,ClipsDescendants=true,Parent=_winGui})
                            _corner(_win,14) _stroke(_win,_T.border,1) _shadow(_win)
                            -- header
                            local _hdr = _mk("Frame",{Size=UDim2.new(1,0,0,52),BackgroundColor3=_T.surface,BorderSizePixel=0,Parent=_win})
                            local _hGrad = _mk("UIGradient",{Color=ColorSequence.new({ColorSequenceKeypoint.new(0,_T.accentDim),ColorSequenceKeypoint.new(.5,_T.accent),ColorSequenceKeypoint.new(1,_T.accentGlow)}),Rotation=90,Parent=_hdr})
                            task.spawn(function() local t=0 while _win.Parent do t=t+task.wait()*20 _hGrad.Rotation=90+math.sin(math.rad(t))*18 end end)
                            local _title = _mk("TextLabel",{Position=UDim2.new(0,16,0,0),Size=UDim2.new(1,-90,1,0),BackgroundTransparency=1,Text="hulo.wtf",TextColor3=Color3.new(1,1,1),TextSize=21,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left,Parent=_hdr})
                            task.spawn(function() while _win.Parent do _tw(_title,{TextTransparency=.2},1.4,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut) task.wait(1.4) _tw(_title,{TextTransparency=0},1.4,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut) task.wait(1.4) end end)
                            _mk("TextLabel",{AnchorPoint=Vector2.new(0,.5),Position=UDim2.new(0,118,.5,0),Size=UDim2.new(0,42,0,17),BackgroundColor3=_T.accentDim,Text="v2.0",TextColor3=_T.text,TextSize=10,Font=Enum.Font.GothamBold,Parent=_hdr})
                            -- close btn
                            local _cBtn=_mk("TextButton",{AnchorPoint=Vector2.new(1,.5),Position=UDim2.new(1,-12,.5,0),Size=UDim2.new(0,24,0,24),BackgroundColor3=_T.danger,Text="×",TextColor3=Color3.new(1,1,1),TextSize=16,Font=Enum.Font.GothamBold,BorderSizePixel=0,Parent=_hdr})
                            _corner(_cBtn,6)
                            _cBtn.MouseButton1Click:Connect(function() _tw(_win,{Size=UDim2.new(0,_WIN_W,0,0)},.18,Enum.EasingStyle.Back,Enum.EasingDirection.In) task.delay(.2,function() _winGui.Enabled=false end) end)
                            -- minimise btn
                            local _mini=false
                            local _mBtn=_mk("TextButton",{AnchorPoint=Vector2.new(1,.5),Position=UDim2.new(1,-42,.5,0),Size=UDim2.new(0,24,0,24),BackgroundColor3=_T.accentDim,Text="−",TextColor3=Color3.new(1,1,1),TextSize=16,Font=Enum.Font.GothamBold,BorderSizePixel=0,Parent=_hdr})
                            _corner(_mBtn,6)
                            _mBtn.MouseButton1Click:Connect(function() _mini=not _mini if _mini then _tw(_win,{Size=UDim2.new(0,_WIN_W,0,52)},.22,Enum.EasingStyle.Quart) else _tw(_win,{Size=UDim2.new(0,_WIN_W,0,_WIN_H)},.22,Enum.EasingStyle.Quart) end end)
                            -- drag
                            _hdr.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then _drag=true _dragStart=i.Position _dragPos=_win.Position end end)
                            _UIS.InputChanged:Connect(function(i) if _drag and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then local d=i.Position-_dragStart _win.Position=UDim2.new(_dragPos.X.Scale,_dragPos.X.Offset+d.X,_dragPos.Y.Scale,_dragPos.Y.Offset+d.Y) end end)
                            _UIS.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then _drag=false end end)
                            -- tab bar
                            local _tabBar=_mk("Frame",{Position=UDim2.new(0,0,0,52),Size=UDim2.new(1,0,0,_TAB_H),BackgroundColor3=_T.surface,BorderSizePixel=0,Parent=_win})
                            _mk("UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,2),Parent=_tabBar})
                            _mk("UIPadding",{PaddingLeft=UDim.new(0,8),Parent=_tabBar})
                            local _tabInd=_mk("Frame",{AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,8,1,0),Size=UDim2.new(0,72,0,2),BackgroundColor3=_T.accent,BorderSizePixel=0,ZIndex=10,Parent=_tabBar})
                            _corner(_tabInd,1)
                            local _content=_mk("Frame",{Position=UDim2.new(0,0,0,52+_TAB_H),Size=UDim2.new(1,0,1,-(52+_TAB_H)),BackgroundTransparency=1,ClipsDescendants=true,Parent=_win})
                            -- open anim
                            task.defer(function() _tw(_win,{Size=UDim2.new(0,_WIN_W,0,_WIN_H)},.35,Enum.EasingStyle.Back,Enum.EasingDirection.Out) end)
                            -- tab/section builders
                            local _tabs={} local _activeTab=nil
                            local _TW=76
                            local function _addTab(label,lo)
                                local btn=_mk("TextButton",{Size=UDim2.new(0,_TW,1,-4),BackgroundTransparency=1,Text=label,TextColor3=_T.textDim,TextSize=10,Font=Enum.Font.GothamSemibold,BorderSizePixel=0,LayoutOrder=lo,Parent=_tabBar})
                                local page=_mk("ScrollingFrame",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=_T.accent,CanvasSize=UDim2.new(0,0,0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y,Visible=false,Parent=_content})
                                _mk("UIPadding",{PaddingLeft=UDim.new(0,10),PaddingRight=UDim.new(0,10),PaddingTop=UDim.new(0,8),Parent=page})
                                _mk("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,5),Parent=page})
                                local td={btn=btn,page=page,lo=lo}
                                table.insert(_tabs,td)
                                btn.MouseButton1Click:Connect(function()
                                    if _activeTab==td then return end
                                    if _activeTab then _tw(_activeTab.page,{GroupTransparency=1},.1) task.delay(.1,function() if _activeTab then _activeTab.page.Visible=false end end) _tw(_activeTab.btn,{TextColor3=_T.textDim},.12) end
                                    _activeTab=td page.Visible=true page.GroupTransparency=1 _tw(page,{GroupTransparency=0},.18) _tw(btn,{TextColor3=_T.text},.12)
                                    _tw(_tabInd,{Position=UDim2.new(0,8+(lo-1)*(_TW+2),1,0),Size=UDim2.new(0,_TW,0,2)},.2,Enum.EasingStyle.Quart)
                                end)
                                if lo==1 then page.Visible=true page.GroupTransparency=0 btn.TextColor3=_T.text _activeTab=td end
                                return td
                            end
                            local _sectionLO = {}
                            local function _addSection(tabPage, secName)
                                _sectionLO[tabPage] = (_sectionLO[tabPage] or 0) + 1
                                local lo = _sectionLO[tabPage]
                                local sec=_mk("Frame",{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=_T.card,BorderSizePixel=0,LayoutOrder=lo,Parent=tabPage.page})
                                _corner(sec,10) _stroke(sec,_T.border,1)
                                _mk("UIPadding",{PaddingLeft=UDim.new(0,10),PaddingRight=UDim.new(0,10),PaddingTop=UDim.new(0,8),PaddingBottom=UDim.new(0,10),Parent=sec})
                                local lay=_mk("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,6),Parent=sec})
                                local hdr2=_mk("TextLabel",{Size=UDim2.new(1,0,0,16),BackgroundTransparency=1,Text=secName:upper(),TextColor3=_T.accent,TextSize=10,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=0,Parent=sec})
                                _mk("Frame",{Size=UDim2.new(1,0,0,1),BackgroundColor3=_T.border,BorderSizePixel=0,LayoutOrder=1,Parent=sec})
                                local itemLO={v=2}
                                local secObj={}
                                function secObj:AddToggle(label,default,callback)
                                    itemLO.v=itemLO.v+1
                                    local row=_mk("Frame",{Size=UDim2.new(1,0,0,32),BackgroundTransparency=1,LayoutOrder=itemLO.v,Parent=sec})
                                    _mk("TextLabel",{Size=UDim2.new(1,-52,1,0),BackgroundTransparency=1,Text=label,TextColor3=_T.text,TextSize=12,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,Parent=row})
                                    local track=_mk("Frame",{AnchorPoint=Vector2.new(1,.5),Position=UDim2.new(1,0,.5,0),Size=UDim2.new(0,42,0,22),BackgroundColor3=default and _T.toggle_on or _T.toggle_off,BorderSizePixel=0,Parent=row})
                                    _corner(track,11)
                                    local knob=_mk("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new(default and .75 or .25,.0,.5,0),Size=UDim2.new(0,16,0,16),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,Parent=track})
                                    _corner(knob,8)
                                    local state=default
                                    local btn2=_mk("TextButton",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text="",Parent=track})
                                    btn2.MouseButton1Click:Connect(function()
                                        state=not state
                                        _tw(track,{BackgroundColor3=state and _T.toggle_on or _T.toggle_off},.18)
                                        _tw(knob,{Position=UDim2.new(state and .75 or .25,0,.5,0)},.18,Enum.EasingStyle.Back)
                                        if callback then callback(state) end
                                    end)
                                    return {Value=function(v) state=v _tw(track,{BackgroundColor3=v and _T.toggle_on or _T.toggle_off},.18) _tw(knob,{Position=UDim2.new(v and .75 or .25,0,.5,0)},.18,Enum.EasingStyle.Back) end}
                                end
                                function secObj:AddSlider(label,min,max,default,callback)
                                    itemLO.v=itemLO.v+1
                                    local col=_mk("Frame",{Size=UDim2.new(1,0,0,46),BackgroundTransparency=1,LayoutOrder=itemLO.v,Parent=sec})
                                    local lrow=_mk("Frame",{Size=UDim2.new(1,0,0,18),BackgroundTransparency=1,Parent=col})
                                    _mk("TextLabel",{Size=UDim2.new(.7,0,1,0),BackgroundTransparency=1,Text=label,TextColor3=_T.text,TextSize=12,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,Parent=lrow})
                                    local valLabel=_mk("TextLabel",{AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,0),Size=UDim2.new(.3,0,1,0),BackgroundTransparency=1,Text=tostring(default),TextColor3=_T.accent,TextSize=12,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Right,Parent=lrow})
                                    local track2=_mk("Frame",{Position=UDim2.new(0,0,0,24),Size=UDim2.new(1,0,0,6),BackgroundColor3=_T.border,BorderSizePixel=0,Parent=col})
                                    _corner(track2,3)
                                    local fill=_mk("Frame",{Size=UDim2.new((default-min)/(max-min),0,1,0),BackgroundColor3=_T.accent,BorderSizePixel=0,Parent=track2})
                                    _corner(fill,3)
                                    local thumb=_mk("Frame",{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.new((default-min)/(max-min),0,.5,0),Size=UDim2.new(0,14,0,14),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,Parent=track2})
                                    _corner(thumb,7)
                                    local sliding=false
                                    local function update(input)
                                        local abs=track2.AbsolutePosition local sz=track2.AbsoluteSize
                                        local t2=math.clamp((input.Position.X-abs.X)/sz.X,0,1)
                                        local val=math.floor(min+t2*(max-min)+.5)
                                        fill.Size=UDim2.new(t2,0,1,0) thumb.Position=UDim2.new(t2,0,.5,0)
                                        valLabel.Text=tostring(val) if callback then callback(val) end
                                    end
                                    track2.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then sliding=true update(i) end end)
                                    _UIS.InputChanged:Connect(function(i) if sliding then update(i) end end)
                                    _UIS.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then sliding=false end end)
                                end
                                function secObj:AddDropdown(label,opts,default,callback)
                                    itemLO.v=itemLO.v+1
                                    local col2=_mk("Frame",{Size=UDim2.new(1,0,0,52),BackgroundTransparency=1,LayoutOrder=itemLO.v,Parent=sec})
                                    _mk("TextLabel",{Size=UDim2.new(1,0,0,18),BackgroundTransparency=1,Text=label,TextColor3=_T.text,TextSize=12,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,Parent=col2})
                                    local sel=_mk("TextButton",{Position=UDim2.new(0,0,0,20),Size=UDim2.new(1,0,0,28),BackgroundColor3=_T.surface,Text=tostring(default),TextColor3=_T.text,TextSize=12,Font=Enum.Font.Gotham,BorderSizePixel=0,Parent=col2})
                                    _corner(sel,6) _stroke(sel,_T.border,1)
                                    _mk("TextLabel",{AnchorPoint=Vector2.new(1,.5),Position=UDim2.new(1,-8,.5,0),Size=UDim2.new(0,12,0,12),BackgroundTransparency=1,Text="▾",TextColor3=_T.accent,TextSize=12,Font=Enum.Font.GothamBold,Parent=sel})
                                    local cur=default
                                    local open=false
                                    local dropFrame=nil
                                    sel.MouseButton1Click:Connect(function()
                                        open=not open
                                        if dropFrame then dropFrame:Destroy() dropFrame=nil end
                                        if not open then return end
                                        dropFrame=_mk("Frame",{Position=UDim2.new(0,0,0,52),Size=UDim2.new(1,0,0,#opts*26+4),BackgroundColor3=_T.surface,BorderSizePixel=0,ZIndex=20,Parent=col2})
                                        _corner(dropFrame,6) _stroke(dropFrame,_T.border,1)
                                        _mk("UIListLayout",{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,1),Parent=dropFrame})
                                        for oi,opt in opts do
                                            local ob=_mk("TextButton",{Size=UDim2.new(1,0,0,25),BackgroundColor3=opt==cur and _T.accentDim or _T.surface,Text=opt,TextColor3=_T.text,TextSize=11,Font=Enum.Font.Gotham,BorderSizePixel=0,LayoutOrder=oi,ZIndex=21,Parent=dropFrame})
                                            _corner(ob,4)
                                            ob.MouseButton1Click:Connect(function()
                                                cur=opt sel.Text=opt open=false if dropFrame then dropFrame:Destroy() dropFrame=nil end
                                                if callback then callback(opt) end
                                            end)
                                        end
                                    end)
                                    return {Value=function(v) cur=v sel.Text=v end, Get=function() return cur end, Refresh=function(newOpts) opts=newOpts end}
                                end
                                function secObj:AddButton(label,callback)
                                    itemLO.v=itemLO.v+1
                                    local btn3=_mk("TextButton",{Size=UDim2.new(1,0,0,30),BackgroundColor3=_T.accentDim,Text=label,TextColor3=_T.text,TextSize=12,Font=Enum.Font.GothamSemibold,BorderSizePixel=0,LayoutOrder=itemLO.v,Parent=sec})
                                    _corner(btn3,8)
                                    btn3.MouseButton1Click:Connect(function()
                                        _tw(btn3,{BackgroundColor3=_T.accent},.08)
                                        task.delay(.12,function() _tw(btn3,{BackgroundColor3=_T.accentDim},.15) end)
                                        if callback then callback() end
                                    end)
                                    btn3.MouseEnter:Connect(function() _tw(btn3,{BackgroundColor3=_T.accent},.12) end)
                                    btn3.MouseLeave:Connect(function() _tw(btn3,{BackgroundColor3=_T.accentDim},.12) end)
                                end
                                function secObj:AddLabel(text)
                                    itemLO.v=itemLO.v+1
                                    _mk("TextLabel",{Size=UDim2.new(1,0,0,20),BackgroundTransparency=1,Text=text,TextColor3=_T.textDim,TextSize=11,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,LayoutOrder=itemLO.v,Parent=sec})
                                end
                                function secObj:AddKeybind(label,default,callback)
                                    itemLO.v=itemLO.v+1
                                    local row2=_mk("Frame",{Size=UDim2.new(1,0,0,30),BackgroundTransparency=1,LayoutOrder=itemLO.v,Parent=sec})
                                    _mk("TextLabel",{Size=UDim2.new(.6,0,1,0),BackgroundTransparency=1,Text=label,TextColor3=_T.text,TextSize=12,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,Parent=row2})
                                    local kb=_mk("TextButton",{AnchorPoint=Vector2.new(1,.5),Position=UDim2.new(1,0,.5,0),Size=UDim2.new(0,70,0,22),BackgroundColor3=_T.surface,Text="["..tostring(default.Name).."]",TextColor3=_T.accent,TextSize=11,Font=Enum.Font.GothamBold,BorderSizePixel=0,Parent=row2})
                                    _corner(kb,6) _stroke(kb,_T.border,1)
                                    local listening=false
                                    kb.MouseButton1Click:Connect(function() listening=true kb.Text="..." kb.TextColor3=_T.textDim end)
                                    _UIS.InputBegan:Connect(function(i,gp)
                                        if not listening or gp then return end
                                        if i.UserInputType==Enum.UserInputType.Keyboard then
                                            listening=false kb.Text="["..i.KeyCode.Name.."]" kb.TextColor3=_T.accent
                                            if callback then callback(i.KeyCode) end
                                        end
                                    end)
                                end
                                return secObj
                            end
                            -- build tabs
                            local _combatTab = _addTab("COMBAT",1)
                            local _visualTab  = _addTab("VISUAL",2)
                            local _miscTab    = _addTab("MISC",3)
                            local _fflagsTab2 = _addTab("FFLAGS",4)
                            fflagsTab = _fflagsTab2
                            -- build sections mapped to original names
                            parrySection = _addSection(_combatTab, "parry")
                            curve        = _addSection(_combatTab, "curve")
                            spam         = _addSection(_combatTab, "spam")
                            hotkeys      = _addSection(_combatTab, "hotkeys")
                            visual       = _addSection(_visualTab,  "visual")
                            misc         = _addSection(_miscTab,    "misc")
                            -- fflags sections (used by original fflags code below)
                            local _ffProfSec  = _addSection(_fflagsTab2, "profile")
                            local _ffFlagSec  = _addSection(_fflagsTab2, "fflags json")
                            -- wire fflags tab object to match original lib shape
                            fflagsTab.AddSection = function(self, name, side)
                                if name == "profile" then return _ffProfSec end
                                if name == "fflags json" then return _ffFlagSec end
                                return _addSection(self, name)
                            end
                        end
                        local profile, fflagsSection, profileNameInput, flagsJsonInput
                        do
                            do
                                profile = fflagsTab:AddSection("profile", "left")
                                fflagsSection = fflagsTab:AddSection("fflags json", "right")
                                do
                                    local auxiliaryValue = lib:Notification()
                                    notificationService = {
                                        notify = function(inputValue, secondaryInput)
                                            auxiliaryValue:Notify("info", secondaryInput.title, secondaryInput.content, secondaryInput.duration)
                                        end,
                                    }
                                end
                            end
                            createGuiInstance = function(inputValue, secondaryInput)
                                local auxiliaryValue = createInstance(inputValue)
                                for k, candidateValue in secondaryInput, nil, nil do
                                    if k ~= "Parent" then
                                        auxiliaryValue[k] = candidateValue
                                    end
                                end
                                auxiliaryValue.Parent = secondaryInput.Parent
                                return auxiliaryValue
                            end
                            do
                                local function helperFunction(inputValue)
                                    for _, auxiliaryValue in inputValue, nil, nil do
                                        if type(auxiliaryValue) == "function" then
                                            local candidateValue, resultValue = (type(debug)=="table" and type(debug.getupvalues)=="function") and pcall(debug.getupvalues, auxiliaryValue) or false, nil
                                            if candidateValue then
                                                for _, errorValue in resultValue, nil, nil do
                                                    if typeof(errorValue) == "Instance" and errorValue:IsA("Frame") and errorValue.Name == "Section" then
                                                        return errorValue
                                                    end
                                                end
                                            end
                                        end
                                    end
                                    return nil
                                end
                                local function createTextInput(inputValue, secondaryInput, tertiaryInput, quaternaryInput, fifthInput, sixthInput)
                                    local auxiliaryValue = helperFunction(inputValue)
                                    assert(auxiliaryValue, "could not resolve the section frame for an input")
                                    local calculationA = fifthInput and 142 or 52
                                    local calculationB = fifthInput and 120 or 30
                                    local Frame = createGuiInstance("Frame", {
                                        Name = "Input",
                                        BackgroundTransparency = 1,
                                        BorderSizePixel = 0,
                                        Size = createUDim2(0.9, 0, 0, calculationA),
                                        ZIndex = 5,
                                        Parent = auxiliaryValue,
                                    })
                                    createGuiInstance("TextLabel", {
                                        Name = "LabelText",
                                        BackgroundTransparency = 1,
                                        BorderSizePixel = 0,
                                        Size = createUDim2(1, 0, 0, 17),
                                        ZIndex = 6,
                                        Font = Enum.Font.SourceSansSemibold,
                                        Text = secondaryInput,
                                        TextColor3 = colorFromRGB(255, 255, 255),
                                        TextSize = 14,
                                        TextTransparency = 0.3,
                                        TextXAlignment = Enum.TextXAlignment.Left,
                                        Parent = Frame,
                                    })
                                    local candidateValue = createGuiInstance("TextBox", {
                                        Name = "TextBox",
                                        BackgroundColor3 = colorFromRGB(13, 13, 13),
                                        BorderSizePixel = 0,
                                        Position = createUDim2(0, 0, 0, 21),
                                        Size = createUDim2(1, 0, 0, calculationB),
                                        ZIndex = 6,
                                        ClearTextOnFocus = false,
                                        Font = Enum.Font.Code,
                                        MultiLine = fifthInput,
                                        PlaceholderColor3 = colorFromRGB(130, 130, 130),
                                        PlaceholderText = tertiaryInput,
                                        Text = tostring(quaternaryInput or ""),
                                        TextColor3 = colorFromRGB(255, 255, 255),
                                        TextSize = fifthInput and 12 or 14,
                                        TextTransparency = 0.1,
                                        TextWrapped = fifthInput,
                                        TextXAlignment = Enum.TextXAlignment.Left,
                                        TextYAlignment = fifthInput and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center,
                                        Parent = Frame,
                                    })
                                    local UIPadding = createGuiInstance("UIPadding", {
                                        Parent = candidateValue,
                                    })
                                    UIPadding.PaddingLeft = createUDim(0, 8)
                                    UIPadding.PaddingRight = createUDim(0, 8)
                                    UIPadding.PaddingTop = createUDim(0, fifthInput and 6 or 0)
                                    UIPadding.PaddingBottom = createUDim(0, fifthInput and 6 or 0)
                                    createGuiInstance("UICorner", {
                                        CornerRadius = createUDim(0, 3),
                                        Parent = candidateValue,
                                    })
                                    local UIStroke = createGuiInstance("UIStroke", {
                                        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                                        Color = colorFromRGB(50, 50, 50),
                                        Thickness = 1,
                                        Parent = candidateValue,
                                    })
                                    candidateValue.Focused:Connect(function()
                                        createTween(TweenService, UIStroke, createTweenInfo(0.15), {
                                            Color = colorFromRGB(255, 255, 255),
                                        }):Play()
                                    end)
                                    candidateValue.FocusLost:Connect(function()
                                        createTween(TweenService, UIStroke, createTweenInfo(0.1), {
                                            Color = colorFromRGB(50, 50, 50),
                                        }):Play()
                                        sixthInput(candidateValue.Text)
                                    end)
                                    return {
                                        get = function()
                                            return candidateValue.Text
                                        end,
                                        set = function(seventhInput, eighthInput, ninthInput)
                                            candidateValue.Text = tostring(eighthInput or "")
                                            if ninthInput then
                                                sixthInput(candidateValue.Text)
                                            end
                                        end,
                                    }
                                end
                                fflagProfiles.notify_result = function(inputValue, secondaryInput)
                                    notificationService:notify({
                                        title = inputValue and "fflags" or "fflags error",
                                        content = secondaryInput,
                                        duration = inputValue and 4 or 6,
                                    })
                                end
                                fflagProfiles.is_option = function(inputValue)
                                    return type(inputValue) == "string" and inputValue ~= "(no saved profiles)" and inputValue ~= "(profile listing unavailable)"
                                end
                                fflagProfiles.options = function()
                                    local auxiliaryValue, candidateValue = fflagProfiles.list()
                                    if not auxiliaryValue then
                                        return {
                                            "(profile listing unavailable)",
                                        }, candidateValue
                                    end
                                    if #auxiliaryValue == 0 then
                                        return {
                                            "(no saved profiles)",
                                        }
                                    end
                                    return auxiliaryValue
                                end
                                profileNameInput = createTextInput(profile, "profile name", "default", config.fflag_profile, false, function(inputValue)
                                    config.fflag_profile = configStorage.trim(inputValue)
                                end)
                                flagsJsonInput = createTextInput(fflagsSection, "fflags json", "{\"DFIntTaskSchedulerTargetFps\":\"240\"}", config.fflag_json, true, function(fflagJson)
                                    config.fflag_json = fflagJson
                                end)
                            end
                        end
                        do
                            fflagProfiles.load_into_editor = function(inputValue)
                                local auxiliaryValue, candidateValue, resultValue = fflagProfiles.path(inputValue)
                                if not resultValue then
                                    return false, candidateValue
                                end
                                local errorValue, encodedValue = fflagProfiles.load_profile(resultValue)
                                if not errorValue then
                                    return false, encodedValue
                                end
                                config.fflag_profile = resultValue
                                config.fflag_json = encodedValue
                                profileNameInput:set(resultValue, false)
                                flagsJsonInput:set(encodedValue, false)
                                configStorage.save()
                                return true, resultValue
                            end
                            fflagProfiles.refresh_dropdown = function(inputValue)
                                local auxiliaryValue = fflagProfiles.options()
                                fflagProfiles.dropdown:Refresh(auxiliaryValue)
                                fflagProfiles.dropdown:Value(findInTable(auxiliaryValue, inputValue) and inputValue or auxiliaryValue[1])
                            end
                            do
                                local auxiliaryValue, candidateValue = fflagProfiles.options()
                                fflagProfiles.dropdown = profile:AddDropdown("saved profiles", auxiliaryValue, findInTable(auxiliaryValue, config.fflag_profile) and config.fflag_profile or auxiliaryValue[1], function(inputValue)
                                    if not fflagProfiles.is_option(inputValue) then
                                        return
                                    end
                                    local resultValue, errorValue = fflagProfiles.load_into_editor(inputValue)
                                    if not resultValue then
                                        fflagProfiles.notify_result(false, errorValue)
                                    end
                                end)
                                if candidateValue then
                                    deferTask(function()
                                        fflagProfiles.notify_result(false, candidateValue)
                                    end)
                                end
                            end
                        end
                        profile:AddButton("save profile", function()
                            local get = flagsJsonInput.get
                            local auxiliaryValue, candidateValue, resultValue = fflagProfiles.save_profile(configStorage.trim(profileNameInput:get()), get(flagsJsonInput))
                            if auxiliaryValue then
                                config.fflag_profile = resultValue
                                config.fflag_json = candidateValue
                                profileNameInput:set(resultValue, false)
                                flagsJsonInput:set(candidateValue, false)
                                configStorage.save()
                                fflagProfiles.refresh_dropdown(resultValue)
                                fflagProfiles.notify_result(true, formatString("saved profile '%s'", resultValue))
                            else
                                fflagProfiles.notify_result(false, candidateValue)
                            end
                        end)
                        profile:AddButton("load profile", function()
                            local loadIntoEditor = fflagProfiles.load_into_editor
                            local auxiliaryValue = table.pack(configStorage.trim(profileNameInput:get()))
                            auxiliaryValue.n = 1 + auxiliaryValue.n - 1
                            table.move(auxiliaryValue, 1, auxiliaryValue.n, 1, auxiliaryValue)
                            local candidateValue, resultValue = loadIntoEditor(table.unpack(auxiliaryValue, 1, auxiliaryValue.n))
                            if candidateValue then
                                if true then
                                    fflagProfiles.refresh_dropdown(resultValue)
                                    fflagProfiles.notify_result(true, formatString("loaded profile '%s'", resultValue))
                                else
                                    while true do

                                    end
                                end
                            else
                                fflagProfiles.notify_result(false, resultValue)
                            end
                        end)
                        do
                            local auxiliaryValue = profile:AddToggle("auto load", config.fflag_auto_load, function(fflagAutoLoad)
                                config.fflag_auto_load = fflagAutoLoad
                                configStorage.save()
                            end)
                            profile:AddButton("set selected as auto load", function()
                                local candidateValue = fflagProfiles.dropdown:Get()
                                if not fflagProfiles.is_option(candidateValue) then
                                    fflagProfiles.notify_result(false, "select a saved profile first")
                                    return
                                end
                                local resultValue, errorValue = fflagProfiles.load_into_editor(candidateValue)
                                if not resultValue then
                                    fflagProfiles.notify_result(false, errorValue)
                                    return
                                end
                                auxiliaryValue:Value(true)
                                fflagProfiles.notify_result(true, formatString("auto load set to '%s'", errorValue))
                            end)
                            profile:AddButton("delete selected profile", function()
                                local candidateValue = fflagProfiles.dropdown:Get()
                                if not fflagProfiles.is_option(candidateValue) then
                                    fflagProfiles.notify_result(false, "select a saved profile first")
                                    return
                                end
                                local resultValue, errorValue = fflagProfiles.delete(candidateValue)
                                if not resultValue then
                                    fflagProfiles.notify_result(false, errorValue)
                                    return
                                end
                                if config.fflag_profile == candidateValue then
                                    config.fflag_profile = configStorage.defaults.fflag_profile
                                    config.fflag_json = ""
                                    profileNameInput:set(configStorage.defaults.fflag_profile, false)
                                    flagsJsonInput:set("", false)
                                    auxiliaryValue:Value(false)
                                end
                                fflagProfiles.refresh_dropdown()
                                configStorage.save()
                                fflagProfiles.notify_result(true, formatString("deleted profile '%s'", candidateValue))
                            end)
                        end
                        fflagsSection:AddLabel("format: {\"FFlagName\":\"value\"}")
                        fflagsSection:AddButton("apply fflags", function()
                            config.fflag_profile = configStorage.trim(profileNameInput:get())
                            config.fflag_json = flagsJsonInput:get()
                            configStorage.save()
                            local auxiliaryValue, candidateValue = fflagProfiles.apply(config.fflag_json)
                            fflagProfiles.notify_result(auxiliaryValue, candidateValue)
                        end)
                        if runtimeConnections then
                            deferTask(function()
                                fflagProfiles.notify_result(runtimeConnections.ok, runtimeConnections.message)
                            end)
                        end
                    end
                    local runtimeConnections, ballState, touchEnabled, keyboardEnabled, gamepadEnabled, spamController, abilityEspState, triggerbotState
                    do
                        local inventoryUnlockManager, curveController, swordAnimationState, parryController, helperFunction
                        do
                            local eventCapture
                            do
                                runtimeConnections = {
                                }
                                inventoryUnlockManager = {
                                    current = nil,
                                    visited = {
                                    },
                                }
                                curveController = {
                                    methods = curveMethods,
                                    dropdown = nil,
                                    syncing = false,
                                }
                                swordAnimationState = {
                                    active = nil,
                                    cache = {
                                    },
                                    tracks = {
                                    },
                                    api = nil,
                                    generation = 0,
                                    last_spam = 0,
                                    cancel_delay = 0.12,
                                    cancel_fraction = 0.35,
                                }
                                parryController = {
                                    count = 0,
                                    first_signal = nil,
                                }
                                pcall(function()
                                    swordAnimationState.api = require(ReplicatedStorage.Shared.SwordAPI)
                                end)
                                localPlayer.CharacterAdded:Connect(function()
                                    clearTable(swordAnimationState.tracks)
                                    swordAnimationState.active = nil
                                    swordAnimationState.generation = swordAnimationState.generation + 1
                                    swordAnimationState.last_spam = 0
                                end)
                                ballState = {
                                    state = {
                                        AerodynamicTime = tick(),
                                        LastWarping = tick(),
                                        LerpRadians = 0,
                                        Curving = tick(),
                                    },
                                    positions = {
                                    },
                                    replicator = nil,
                                }
                                helperFunction = function(inputValue, secondaryInput, tertiaryInput)
                                    return inputValue + (secondaryInput - inputValue) * tertiaryInput
                                end
                                -- ================================================================
                                -- DELTA-NATIVE BYPASS: hookmetamethod replaces getgc/getconnections
                                -- No getgc, no debug.getupvalues, no getconnections needed
                                -- Strategy: hook FireServer at metatable level, capture parry args
                                -- on first real player parry, replay them verbatim on auto-fire
                                -- ================================================================
                                eventCapture = {
                                    captured = {},
                                    hooked   = false,
                                    remote   = nil,
                                    lastArgs = nil,
                                }

                                -- valid_args: same 8-arg shape blade ball uses for parry remote
                                eventCapture.valid_args = function(t)
                                    return #t == 8
                                        and type(t[2]) == "string"
                                        and type(t[3]) == "string"
                                        and type(t[4]) == "number"
                                        and typeof(t[5]) == "CFrame"
                                        and type(t[6]) == "table"
                                        and type(t[7]) == "table"
                                        and type(t[8]) == "boolean"
                                end

                                -- hookmetamethod is available in Delta
                                -- hook __namecall: fires for every :FireServer() / :InvokeServer() call
                                local _origNamecall
                                _origNamecall = hookmetamethod(game, "__namecall", function(self, ...)
                                    local method = getnamecallmethod()
                                    local args = {...}
                                    -- capture parry remote on first valid fire
                                    if not eventCapture.hooked then
                                        if (method == "FireServer" or method == "InvokeServer")
                                        and (self:IsA("RemoteEvent") or self:IsA("RemoteFunction"))
                                        and eventCapture.valid_args(args) then
                                            eventCapture.hooked  = true
                                            eventCapture.remote  = self
                                            eventCapture.lastArgs = args
                                            -- store in captured table (matches original shape)
                                            eventCapture.captured[self] = args
                                        end
                                    else
                                        -- keep lastArgs fresh: update on every parry-shaped fire
                                        if self == eventCapture.remote
                                        and (method == "FireServer" or method == "InvokeServer")
                                        and eventCapture.valid_args(args) then
                                            eventCapture.lastArgs = args
                                            eventCapture.captured[self] = args
                                        end
                                    end
                                    return _origNamecall(self, ...)
                                end)

                                -- polygon stub: not needed with replay approach, kept for compat
                                eventCapture.polygon = function() return "" end
                                -- unhook stub: hookmetamethod persists, nothing to undo mid-session
                                eventCapture.unhook = function() end
                                -- hook stub: already hooked globally above
                                eventCapture.hook   = function() end
                                ballState.get = function()
                                    for _, primaryValue in balls:GetChildren() do
                                        if primaryValue:GetAttribute("realBall") then
                                            return primaryValue
                                        end
                                    end
                                    return nil
                                end
                                ballState.get_all = function()
                                    local temporaryList = {
                                    }
                                    for _, primaryValue in balls:GetChildren() do
                                        if primaryValue:GetAttribute("realBall") then
                                            insertIntoTable(temporaryList, primaryValue)
                                        end
                                    end
                                    return temporaryList
                                end
                                do
                                    local net = ReplicatedStorage:FindFirstChild("Packages") and ReplicatedStorage.Packages:FindFirstChild("_Index") and ReplicatedStorage.Packages._Index:FindFirstChild("sleitnick_net@0.1.0") and ReplicatedStorage.Packages._Index["sleitnick_net@0.1.0"]:FindFirstChild("net")
                                    if net then
                                        if controlValueA <= 3223 then
                                            while true do

                                            end
                                        else
                                            for _, primaryValue in net:GetChildren() do
                                                if primaryValue:IsA("UnreliableRemoteEvent") and primaryValue.Name ~= "URE/ReplicateBallPosition" then
                                                    ballState.replicator = primaryValue
                                                    break
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                            if ballState.replicator then
                                ballState.replicator.OnClientEvent:Connect(function(inputValue, secondaryInput)
                                    if inputValue and inputValue.Parent == balls and inputValue:GetAttribute("realBall") == true then
                                        ballState.positions[inputValue] = secondaryInput
                                    end
                                end)
                            end
                            ballState.position = function(inputValue)
                                local primaryValue = inputValue or ballState.get()
                                if primaryValue then
                                    return ballState.positions[primaryValue] or primaryValue.Position
                                end
                                return Vector3.zero
                            end
                            inventoryUnlockManager.pick_random = function()
                                local temporaryList = {
                                }
                                for _, primaryValue in alive:GetChildren() do
                                    if primaryValue.Name ~= name and primaryValue.PrimaryPart then
                                        insertIntoTable(temporaryList, primaryValue)
                                    end
                                end
                                if #temporaryList == 0 then
                                    inventoryUnlockManager.current = nil
                                    return
                                end
                                if #temporaryList == 1 then
                                    inventoryUnlockManager.current = temporaryList[1]
                                    return
                                end
                                local temporaryMap = {
                                }
                                for _, primaryValue in temporaryList, nil, nil do
                                    if not inventoryUnlockManager.visited[primaryValue.Name] then
                                        insertIntoTable(temporaryMap, primaryValue)
                                    end
                                end
                                if #temporaryMap == 0 then
                                    inventoryUnlockManager.visited = {
                                    }
                                    for _, primaryValue in temporaryList, nil, nil do
                                        if not inventoryUnlockManager.current or primaryValue.Name ~= inventoryUnlockManager.current.Name then
                                            insertIntoTable(temporaryMap, primaryValue)
                                        end
                                    end
                                    if #temporaryMap == 0 then
                                        temporaryMap = temporaryList
                                    end
                                end
                                local primaryValue = temporaryMap[randomValue(1, #temporaryMap)]
                                inventoryUnlockManager.visited[primaryValue.Name] = true
                                inventoryUnlockManager.current = primaryValue
                            end
                            touchEnabled = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
                            do
                                local mouseEnabled = UserInputService.MouseEnabled or not touchEnabled
                                keyboardEnabled = UserInputService.KeyboardEnabled or not touchEnabled
                                gamepadEnabled = UserInputService.GamepadEnabled
                                inventoryUnlockManager.by_mouse = function()
                                    local temporaryList = {
                                    }
                                    for _, primaryValue in alive:GetChildren() do
                                        if primaryValue.Name ~= name and primaryValue.PrimaryPart then
                                            insertIntoTable(temporaryList, primaryValue)
                                        end
                                    end
                                    if #temporaryList == 0 then
                                        inventoryUnlockManager.current = nil
                                        return nil
                                    end
                                    local currentCamera2 = currentCamera or Workspace.CurrentCamera
                                    local cFrame = currentCamera2.CFrame
                                    local position = cFrame.Position
                                    local lookVector = cFrame.LookVector
                                    local direction
                                    if mouseEnabled then
                                        local mouseLocation = UserInputService:GetMouseLocation()
                                        direction = currentCamera2:ScreenPointToRay(mouseLocation.X, mouseLocation.Y).Direction
                                    else
                                        local viewportSize = currentCamera2.ViewportSize
                                        direction = currentCamera2:ViewportPointToRay(viewportSize.X * 0.5, viewportSize.Y * 0.5).Direction
                                    end
                                    local calculationA = -math.huge
                                    local primaryValue = nil
                                    for _, secondaryValue in temporaryList, nil, nil do
                                        local calculationB = secondaryValue.PrimaryPart.Position - position
                                        if calculationB.Magnitude > 0 then
                                            local unit = calculationB.Unit
                                            if lookVector:Dot(unit) > 0 then
                                                local tertiaryValue = direction:Dot(unit)
                                                if calculationA < tertiaryValue then
                                                    calculationA = tertiaryValue
                                                    primaryValue = secondaryValue
                          
