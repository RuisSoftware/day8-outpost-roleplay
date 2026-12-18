local isOpen = false

local function enrich(p)
    if type(p) ~= 'table' then return p end
    for _, day in ipairs(p.days or {}) do
        for _, it in ipairs(day.items or {}) do
            local info = GetItemInfo(it.name)
            it.label = (info and info.label) or it.name
            it.icon = (info and info.icon) or it.name
        end
    end
    return p
end

local function closeUi()
    if not isOpen then return end
    isOpen = false
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'close' })
end

RegisterNetEvent('orp-daily:open', function(p)
    isOpen = true
    SetNuiFocus(true, true)
    SendNUIMessage({ action = 'open', data = enrich(p) })
end)

RegisterNetEvent('orp-daily:refresh', function(p)
    if isOpen then SendNUIMessage({ action = 'refresh', data = enrich(p) }) end
end)

RegisterNUICallback('claim', function(_, cb)
    TriggerServerEvent('orp-daily:claim')
    if cb then cb({ ok = true }) end
end)

RegisterNUICallback('close', function(_, cb)
    closeUi()
    if cb then cb({ ok = true }) end
end)
