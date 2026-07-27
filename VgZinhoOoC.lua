function loadAllIfps()
    for i, v in pairs(Cfg["Ifp"]) do 
        engineLoadIFP("ifps/"..v..".ifp", v)
    end
end
addEventHandler("onClientResourceStart", getResourceRootElement(getThisResource()), loadAllIfps)

local bonesRotation = {}

function setAnimationTo(player, name, number)
    if name and number then 
        number = tonumber(number)
        if Cfg["Animations"][name] and Cfg["Animations"][name][number] then 
            local id = Cfg["Animations"][name][number]
            if not id["Custom"] then 
                setPedAnimation(player, id[1], id[2], id[3], id[4], id[5], id[6])
            else 
                id = Cfg["Animations"][name][number]["Custom"]
                if id["BonesRotation"] then 
                    bonesRotation[player] = {}
                    local bones = id["BonesRotation"]
                    
                    for i, v in pairs(bones) do
                        bonesRotation[player][i] = {}
                        moveVarsToComplete(player, i, v[1], v[2], v[3])
                    end
                end

                if id["Object"] then  
                    local obj = id["Object"] 

                    if obj["Model"] then 
                        if obj["Offset"] then 
                            local model = obj["Model"]
                            local osso = 0
                            local x, y, z = 0, 0, 0
                            local rx, ry, rz = 0, 0, 0
                            local scale = 1 

                            if obj["Offset"] then 
                                osso = obj["Offset"][1]
                                x, y, z = obj["Offset"][2], obj["Offset"][3], obj["Offset"][4]
                                rx, ry, rz = obj["Offset"][5], obj["Offset"][6], obj["Offset"][7]
                            end

                            if obj["Scale"] then 
                                scale = obj["Scale"]
                            end

                            triggerServerEvent("Vg:attachToPlayer", player, model, osso, x, y, z, rx, ry, rz, scale)
                        
                        end
                    end 
                end
            end
        else 
            setPedAnimation(player)
            bonesRotation[player] = {}
        end
    else 
        setPedAnimation(player)
        bonesRotation[player] = {}
    end
end
addEvent("Vg:tryToMakeCAnim", true)
addEventHandler("Vg:tryToMakeCAnim", getRootElement(), setAnimationTo)

function changeRotation()
    for i, v in pairs(getElementsByType("player")) do 
        if bonesRotation[v] then 
            for i2, v2 in pairs(bonesRotation[v]) do 
                setElementBoneRotation(getPlayerFromName(getPlayerName(v)), i2, v2["y"], v2["p"], v2["r"])
                updateElementRpHAnim(v)
            end
        end
    end
end
addEventHandler("onClientPedsProcessed", getRootElement(), changeRotation)

function moveVarsToComplete(player, b, yt, pt, rt)
    if bonesRotation[player][b] then 
        if not bonesRotation[player][b]["y"] then 
            bonesRotation[player][b]["y"] = 0
            bonesRotation[player][b]["p"] = 0
            bonesRotation[player][b]["r"] = 0
        end

        if bonesRotation[player][b]["y"] ~= yt then 
            if bonesRotation[player][b]["y"] < yt then 
                bonesRotation[player][b]["y"] = bonesRotation[player][b]["y"] + 1
            elseif bonesRotation[player][b]["y"] > yt then 
                bonesRotation[player][b]["y"] = bonesRotation[player][b]["y"] - 1 
            end
        end
        if bonesRotation[player][b]["p"] ~= pt then 
            if bonesRotation[player][b]["p"] < pt then 
                bonesRotation[player][b]["p"] = bonesRotation[player][b]["p"] + 1 
            elseif bonesRotation[player][b]["p"] > pt then 
                bonesRotation[player][b]["p"] = bonesRotation[player][b]["p"] - 1 
            end
        end
        if bonesRotation[player][b]["r"] ~= rt then 
            if bonesRotation[player][b]["r"] < rt then 
                bonesRotation[player][b]["r"] = bonesRotation[player][b]["r"] + 1 
            elseif bonesRotation[player][b]["r"] > rt then 
                bonesRotation[player][b]["r"] = bonesRotation[player][b]["r"] - 1 
            end
        end

        setTimer(function()
            moveVarsToComplete(player, b, yt, pt, rt)
        end, 10, 1)
    end
end

function loadAllNecessaryToAnimations()
    txdHelmets = engineLoadTXD("objs/367.txd")
    engineImportTXD(txdHelmets, 367)
    dffHelmets = engineLoadDFF("objs/367.dff", 367)
    engineReplaceModel(dffHelmets, 367)

    txdHelmets = engineLoadTXD("objs/1933.txd")
    engineImportTXD(txdHelmets, 1933)
    dffHelmets = engineLoadDFF("objs/1933.dff", 1933)
    engineReplaceModel(dffHelmets, 1933)

    txdHelmets = engineLoadTXD("objs/1934.txd")
    engineImportTXD(txdHelmets, 1934)
    dffHelmets = engineLoadDFF("objs/1934.dff", 1934)
    engineReplaceModel(dffHelmets, 1934)

    for i, v in pairs(Cfg["AnimR"]) do 
        bindKey(v[1], "down", function()
            triggerServerEvent("Vg:tryAnimS", localPlayer, localPlayer, _, v[2], v[3])
        end)
    end
end
addEventHandler("onClientResourceStart", getResourceRootElement(getThisResource()), loadAllNecessaryToAnimations)

