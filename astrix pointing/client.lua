-- Astrix Development | Pointing Script (B Key)

local pointing = false
local key = 29 -- B

CreateThread(function()
    while true do
        Wait(0)

        if IsControlPressed(0, key) and not pointing then
            startPointing()
        elseif not IsControlPressed(0, key) and pointing then
            stopPointing()
        end
    end
end)

function startPointing()
    local ped = PlayerPedId()

    RequestAnimDict("anim@mp_point")
    while not HasAnimDictLoaded("anim@mp_point") do Wait(0) end

    SetPedCurrentWeaponVisible(ped, false, true, true, true)
    SetPedConfigFlag(ped, 36, true)

    TaskMoveNetworkByName(
        ped,
        "task_mp_pointing",
        0.5,
        false,
        "anim@mp_point",
        24
    )

    pointing = true
end

function stopPointing()
    local ped = PlayerPedId()

    StopAnimTask(ped, "anim@mp_point", "task_mp_pointing", 1.0)
    SetPedConfigFlag(ped, 36, false)
    pointing = false
end
