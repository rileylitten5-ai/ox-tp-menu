local locations = {
    {
        title = 'Legion Square',
        description = 'Teleport to Legion Square',
        coords = vec3(215.76, -810.12, 30.73)
    },
    {
        title = 'Los Santos Airport',
        description = 'Teleport to LSIA',
        coords = vec3(-1034.6, -2733.6, 13.8)
    },
    {
        title = 'Grove Street',
        description = 'Grove Clubby',
        coords = vec3(-54.5325, -1830.8578, 26.6729)
    },
    {
        title = 'Paleto Bay',
        description = 'Teleport to Paleto Bay',
        coords = vec3(-447.1, 6012.3, 31.7)
    },
    {
        title = 'Vinewood',
        description = 'Vinewood Clubby',
        coords = vec3(100.5806, 165.7019, 104.5339)
    }
}

local function openTpMenu()
    local options = {}

    for _, loc in ipairs(locations) do
        options[#options + 1] = {
            title = loc.title,
            description = loc.description,
            icon = 'location-dot',
            onSelect = function()
                local ped = PlayerPedId()
                SetEntityCoords(ped, loc.coords.x, loc.coords.y, loc.coords.z, false, false, false, true)
            end
        }
    end

    lib.registerContext({
        id = 'tp_menu',
        title = 'Teleport Menu',
        options = options
    })

    lib.showContext('tp_menu')
end

RegisterCommand('tp', function()
    openTpMenu()
end, false)
