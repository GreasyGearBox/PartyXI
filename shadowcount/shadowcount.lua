addon.name = 'shadowcount'
addon.author = 'Mr.Bear'
addon.version = '0.2.0'
addon.desc = 'A compact Utsusemi shadow and recast tracker.'

require('common')
local imgui = require('imgui')
local settings = require('settings')

local defaults = T{
    x = 500,
    y = 300,
    scale = 1.0,
    locked = true,
}

local cfg = settings.load(defaults)
local seenUtsusemi = false
local waitForFreshClear = false
local positionDirty = false

local shadowEffects = {
    [66] = 1, -- Copy Image
    [444] = 2, -- Copy Image (2)
    [445] = 3, -- Copy Image (3)
    [446] = 4, -- Copy Image (4+)
}

local function sanitize()
    cfg.x = math.max(0, tonumber(cfg.x) or defaults.x)
    cfg.y = math.max(0, tonumber(cfg.y) or defaults.y)
    cfg.scale = math.max(0.65, math.min(2.0, tonumber(cfg.scale) or defaults.scale))
    cfg.locked = cfg.locked ~= false
end

local function save()
    settings.save()
end

sanitize()
settings.register('settings', 'shadowcount_settings', function(s)
    if s then
        cfg = s
        sanitize()
    end
end)

local function readShadowCount()
    local ok, player = pcall(function()
        return AshitaCore:GetMemoryManager():GetPlayer()
    end)
    if not ok or not player then
        return nil
    end

    local buffsOk, buffs = pcall(function()
        return player:GetBuffs()
    end)
    if not buffsOk or buffs == nil then
        return nil
    end

    local highest = nil
    local function consider(value)
        local count = shadowEffects[tonumber(value)]
        if count and (not highest or count > highest) then
            highest = count
        end
    end

    local kind = type(buffs)
    if kind == 'table' then
        for _, id in pairs(buffs) do
            consider(id)
        end
    elseif kind == 'userdata' or kind == 'cdata' then
        local first = kind == 'cdata' and 0 or 1
        for i = first, first + 31 do
            local readOk, id = pcall(function()
                return buffs[i]
            end)
            if readOk then
                consider(id)
            end
        end
    end

    return highest
end

local function knowsSpell(player, spellId)
    local ok, known = pcall(function()
        return player:HasSpell(spellId)
    end)
    if not ok or known == nil then
        return true
    end
    return known == true or tonumber(known) == 1
end

local function readRecast(spellId)
    local ok, ticks = pcall(function()
        return AshitaCore:GetMemoryManager():GetRecast():GetSpellTimer(spellId)
    end)
    if not ok then
        return 0
    end
    return math.max(0, tonumber(ticks) or 0)
end

local function formatRecast(ticks)
    if ticks <= 0 then
        return 'Ready'
    end
    local seconds = math.ceil(ticks / 60)
    return string.format('%d:%02d', math.floor(seconds / 60), seconds % 60)
end

local function drawShadowIcon(drawList, left, top, size, active)
    local right = left + size
    local bottom = top + size
    local fill = active and 0xFF58E64C or 0xFF747A7E
    local echo = active and 0xFFFF60C2 or 0xFF555A5E

    -- Inset icon well on the metal bar.
    drawList:AddRectFilled(
        { left, top }, { right, bottom },
        active and 0xFF303A40 or 0xFF3D4245,
        size * 0.12
    )
    drawList:AddRect(
        { left, top }, { right, bottom },
        active and 0xFFFF60C2 or 0xFF666C70,
        size * 0.12,
        0,
        math.max(1, size * 0.035)
    )

    local cx = left + size * 0.5
    local cy = top + size * 0.5

    -- A small afterimage silhouette, bright while the shadow remains.
    drawList:AddLine(
        { cx - size * 0.25, cy + size * 0.27 },
        { cx - size * 0.16, cy - size * 0.08 },
        echo,
        math.max(1, size * 0.07)
    )
    drawList:AddLine(
        { cx + size * 0.24, cy + size * 0.22 },
        { cx + size * 0.16, cy - size * 0.08 },
        echo,
        math.max(1, size * 0.07)
    )
    drawList:AddCircleFilled({ cx, top + size * 0.31 }, size * 0.105, fill, 16)
    drawList:AddRectFilled(
        { cx - size * 0.12, top + size * 0.43 },
        { cx + size * 0.12, top + size * 0.76 },
        fill,
        size * 0.07
    )
    drawList:AddLine(
        { cx - size * 0.2, top + size * 0.82 },
        { cx + size * 0.2, top + size * 0.82 },
        fill,
        math.max(1, size * 0.06)
    )
end

local function drawWidget(count)
    local s = cfg.scale
    local pad = 8 * s
    local icon = 28 * s
    local gap = 5 * s
    local barHeight = 46 * s
    local timerColumnWidth = 88 * s
    local width = timerColumnWidth + pad * 2 + icon * 4 + gap * 3
    local height = barHeight
    local x, y = cfg.x, cfg.y
    local iconsX = x + timerColumnWidth

    local flags = bit.bor(
        ImGuiWindowFlags_NoDecoration,
        ImGuiWindowFlags_NoBackground,
        ImGuiWindowFlags_NoMove,
        ImGuiWindowFlags_NoResize,
        ImGuiWindowFlags_NoSavedSettings,
        ImGuiWindowFlags_NoScrollbar,
        ImGuiWindowFlags_NoScrollWithMouse
    )
    if cfg.locked then
        flags = bit.bor(flags, ImGuiWindowFlags_NoInputs)
    end

    imgui.SetNextWindowPos({ x, y }, ImGuiCond_Always)
    imgui.SetNextWindowSize({ width, height }, ImGuiCond_Always)
    imgui.PushStyleVar(ImGuiStyleVar_WindowPadding, { 0, 0 })
    local visible = imgui.Begin('##shadowcount', { true }, flags)
    if visible then
        if not cfg.locked then
            imgui.SetCursorScreenPos({ x, y })
            imgui.InvisibleButton('##shadowcount_drag', { width, height })
            if imgui.IsItemActive() and imgui.IsMouseDragging(0) then
                local delta = imgui.GetIO().MouseDelta
                cfg.x = math.max(0, cfg.x + (delta.x or delta[1]))
                cfg.y = math.max(0, cfg.y + (delta.y or delta[2]))
                positionDirty = true
            end
            if positionDirty and not imgui.IsMouseDown(0) then
                positionDirty = false
                save()
            end
        end

        local drawList = imgui.GetWindowDrawList()
        local panelBottom = y + barHeight

        -- One continuous brushed-metal bar contains the timers and all four shadows.
        drawList:AddRectFilled({ x, y }, { x + width, panelBottom }, 0xFF454B4F, 5 * s)
        drawList:AddRectFilled({ x + 3 * s, y + 2 * s }, { x + width - 3 * s, y + 5 * s }, 0xFFBFC5C8, 2 * s)
        drawList:AddRectFilled({ x + 3 * s, panelBottom - 5 * s }, { x + width - 3 * s, panelBottom - 2 * s }, 0xFF292E31, 2 * s)
        drawList:AddRect({ x, y }, { x + width, panelBottom }, 0xFFB0B6B9, 5 * s, 0, math.max(1, s))

        for i = 1, 4 do
            local left = iconsX + pad + (i - 1) * (icon + gap)
            local top = y + (barHeight - icon) * 0.5
            drawShadowIcon(drawList, left, top, icon, count ~= nil and i <= count)
        end

        local player = AshitaCore:GetMemoryManager():GetPlayer()
        local ichi = player and knowsSpell(player, 338) and formatRecast(readRecast(338)) or '--'
        local ni = player and knowsSpell(player, 339) and formatRecast(readRecast(339)) or '--'
        local timerFontSize = 11 * s
        local font = imgui.GetFont()
        drawList:AddText(font, timerFontSize, { x + 7 * s, y + 8 * s }, 0xFFE9EDF0, 'Ni ' .. ni)
        drawList:AddText(font, timerFontSize, { x + 7 * s, y + 25 * s }, 0xFFE9EDF0, 'Ichi ' .. ichi)
    end
    imgui.End()
    imgui.PopStyleVar()
end

ashita.events.register('d3d_present', 'shadowcount_present', function()
    local playerOk, player = pcall(function()
        return AshitaCore:GetMemoryManager():GetPlayer()
    end)
    if not playerOk then
        return
    end
    local zoning = false
    if player then
        local ok, value = pcall(function()
            return player:GetIsZoning()
        end)
        zoning = ok and value ~= nil and value ~= 0 and value ~= false
    end

    if zoning then
        seenUtsusemi = false
        waitForFreshClear = true
        return
    end

    local count = readShadowCount()
    if waitForFreshClear then
        if not count then
            waitForFreshClear = false
        end
        return
    end
    if count then
        seenUtsusemi = true
    end
    if seenUtsusemi then
        drawWidget(count)
    end
end)

ashita.events.register('packet_in', 'shadowcount_zone_reset', function(e)
    if e.id == 0x00A or e.id == 0x00B then
        seenUtsusemi = false
        waitForFreshClear = true
    end
end)

ashita.events.register('command', 'shadowcount_command', function(e)
    local args = e.command:args()
    local command = args[1] and args[1]:lower()
    if command ~= '/shadowcount' and command ~= '/sc' then
        return
    end

    e.blocked = true
    local action = (args[2] or 'help'):lower()
    if action == 'lock' or action == 'unlock' then
        cfg.locked = action == 'lock'
        save()
    elseif action == 'scale' and tonumber(args[3]) then
        cfg.scale = math.max(0.65, math.min(2.0, tonumber(args[3]) / 100))
        save()
    elseif action == 'position' and tonumber(args[3]) and tonumber(args[4]) then
        cfg.x = math.max(0, tonumber(args[3]))
        cfg.y = math.max(0, tonumber(args[4]))
        save()
    else
        print('[ShadowCount] /sc lock | unlock | scale 100 | position X Y')
    end
end)

