-- Phoenix snapshot lookup. No network calls or retail fallback.
local M={zone=nil,data=nil,loadState='not loaded'}
local function normalize(name) return (name or ''):gsub('_',' ') end
function M.reset() M.zone=nil;M.data=nil;M.loadState='not loaded' end
function M.get(zone,id,name)
    if not zone or zone<=0 then return nil,'Mob data: zone unavailable' end
    if M.zone~=zone then
        M.zone=zone;M.data=nil;M.loadState='file missing'
        local path=(addon.path or '')..'data/mobs/'..tostring(zone)..'.lua'
        local chunk,err=loadfile(path)
        if chunk then
            local ok,data=pcall(chunk)
            if not ok then M.loadState='file run error'
            elseif type(data)=='table' and data.rows and data.ids and data.names then
                M.data=data;M.loadState='loaded'
            else M.loadState='invalid file' end
        elseif err and not err:find('cannot open',1,true) then M.loadState='file error' end
    end
    local data=M.data
    if not data then return nil,'Mob data: z='..tostring(zone)..' file='..M.loadState end
    name=normalize(name)
    local index=data.ids[id]
    if index then
        local row=data.rows[index]
        if not row then return nil,'Mob data: z='..tostring(zone)..' file=OK id index invalid' end
        if row.name==name then return row end
        -- Only explicit names from this Phoenix template are valid aliases.
        for _,alias in ipairs(row.aliases or {})do if alias==name then return row end end
        return nil,'Mob data: z='..tostring(zone)..' file=OK id=hit name mismatch ('..tostring(row.name)..')'
    end
    -- Unmapped IDs may be dynamic or stale spawns; never guess their facts by name.
    return nil,'Mob data: z='..tostring(zone)..' file=OK id=miss #'..tostring(id)
end
function M.label(info)
    if not info then return nil end
    local level=info.min==info.max and tostring(info.min) or tostring(info.min)..'-'..tostring(info.max)
    local parts={'Lv '..level,info.aggro and 'Aggro' or 'Passive'}
    if info.link then parts[#parts+1]='Link' end
    for _,method in ipairs(info.methods or {}) do parts[#parts+1]=method end
    return table.concat(parts,'  |  ')
end
return M
