local objs = {}

function attachToPlayer(model, oss, x, y, z, rx, ry, rz, scale)
    if objs[source] then 
        destroyElement(objs[source])
        objs[source] = nil
    end
    objs[source] = createObject(model, 0, 0, 0)
    attachElements(objs[source], source, x, y, z, rx, ry, rz)
    setObjectScale(objs[source], scale)

end
addEvent("Vg:attachToPlayer", true)
addEventHandler("Vg:attachToPlayer", getRootElement(), attachToPlayer)


function triggerMakeAnim(player, cmd, name, number)
    if name and number then 
        triggerClientEvent(root, "Vg:tryToMakeCAnim", player, player, name, number)
    end
end
addCommandHandler("e", triggerMakeAnim) 

addEvent("Vg:tryAnimS", true)
addEventHandler("Vg:tryAnimS", getRootElement(), triggerMakeAnim)