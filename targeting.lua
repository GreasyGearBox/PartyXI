local M={}
function M.select(member,core)
    if not member or not member.available then return false end
    local slot=member.slot
    if type(slot)~='number' or slot%1~=0 or slot<0 or slot>5 then return false end
    -- Recheck the slot so a roster change cannot target its new occupant.
    local party=core:GetMemoryManager():GetParty()
    if tonumber(party:GetMemberServerId(slot))~=member.id then return false end
    core:GetChatManager():QueueCommand(1,string.format('/target <p%d>',slot))
    return true
end
-- Resolve only the active main target and subtarget cursor, never scan entities.
function M.current(core)
    local ok, mainId, subId = pcall(function()
        local memory = core:GetMemoryManager()
        local targets = memory:GetTarget()
        local entities = memory:GetEntity()
        local active = targets:GetIsSubTargetActive()
        local subActive = active == true or active == 1
        local function serverId(slot)
            local index = targets:GetTargetIndex(slot)
            if type(index) ~= 'number' or index % 1 ~= 0 or index <= 0 or index >= 2304 then
                return nil
            end
            local id = entities:GetServerId(index)
            if type(id) == 'number' and id > 0 then return id end
        end
        if subActive then return serverId(1), serverId(0) end
        return serverId(0), nil
    end)
    if ok then return mainId, subId end
    return nil, nil
end
return M
