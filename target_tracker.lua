-- ArcXI: passive action observation; never sends, injects or modifies packets.
local wsDebuffs=require('data.ws_debuffs')
local rules=require('data.tracking_rules')
local spellDurations=require('data.spell_durations')
local buffDurations=require('data.buff_durations')
-- Phoenix mob skills: standard timed two-hour buffs (not player JA IDs).
local mobSP={
    [688]={effect=44,duration=45}, -- Mighty Strikes
    [690]={effect=46,duration=45}, -- Hundred Fists
    [691]={effect=47,duration=60}, -- Manafont
    [692]={effect=48,duration=60}, -- Chainspell
    [693]={effect=49,duration=30}, -- Perfect Dodge
    [694]={effect=50,duration=30}, -- Invincible
    [695]={effect=51,duration=30}, -- Blood Weapon
    [696]={effect=52,duration=180}, -- Soul Voice
}

local M = {statuses={}, targets={}, expires={}, uncertain={},pending={},specialSkin={},shadowCounts={}}
local lands = {[127]=true,[160]=true,[164]=true,[166]=true,[186]=true,[194]=true,[203]=true,[205]=true,[230]=true,[236]=true,[237]=true,[266]=true,[267]=true,[268]=true,[269]=true,[271]=true,[272]=true,[277]=true,[278]=true,[279]=true,[280]=true,[319]=true,[320]=true,[375]=true,[412]=true}
local off = {[64]=true,[159]=true,[168]=true,[204]=true,[206]=true,[321]=true,[322]=true,[341]=true,[342]=true,[343]=true,[344]=true,[350]=true,[378]=true,[531]=true}
local death = {[6]=true,[20]=true,[97]=true,[113]=true,[406]=true,[605]=true}
local damage = {[1]=true,[2]=true,[67]=true,[110]=true,[163]=true,[185]=true,[187]=true,[229]=true,[252]=true,[264]=true,[265]=true,[317]=true,[352]=true,[353]=true,[379]=true}
-- Base durations are estimates, not server-authoritative remaining time.
-- Keep unknown durations unknown instead of displaying a fabricated countdown.
local spellSeconds = {
    [23]=60,[33]=60,[24]=120,[230]=60,[231]=120,
    [58]=120,[80]=120,[56]=180,[79]=180,[216]=120,[254]=180,[276]=180,
    [112]=12,[59]=120,[253]=60,[273]=60,[259]=90,[274]=90,[258]=60,[252]=5,
    [220]=90,[221]=120,[225]=90,[226]=120,[341]=180,[344]=180,[347]=180,[350]=60,
    [235]=90,[236]=90,[237]=90,[238]=90,[239]=90,[240]=90,
    -- Common ally buffs; equipment, merits and server rules can modify these.
    [40]=1800,[41]=1800,[42]=1800,[43]=1800,[44]=1800,
    [45]=1800,[46]=1800,[47]=1800,[48]=1800,[49]=1800,
    [53]=300,[54]=300,[55]=600,[57]=180,[106]=180,[108]=75,[109]=150,
    [110]=60,[111]=60,

}
local dotBuff = {[23]=134,[24]=134,[25]=134,[33]=134,[230]=135,[231]=135,[232]=135}
local spellDamage = {[2]=true,[252]=true,[264]=true,[265]=true}
function M.reset() M.statuses={}; M.targets={};M.expires={};M.uncertain={};M.pending={};M.specialSkin={};M.shadowCounts={} end
-- Phoenix status rules: successful opposing effects replace these boosts/debuffs.
local replaces={[147]=91,[148]=92,[149]=93,[91]=147,[92]=148,[93]=149}
local shadowStatuses={[36]=true,[66]=true,[444]=true,[445]=true,[446]=true}
local shadowCountsByStatus={[36]=1,[66]=1,[444]=2,[445]=3,[446]=4}
local shadowStatusByCount={[1]=66,[2]=444,[3]=445,[4]=446}
local function clearShadowStatuses(id)
    if M.statuses[id]then for status in pairs(shadowStatuses)do M.statuses[id][status]=nil end end
    if M.expires[id]then for status in pairs(shadowStatuses)do M.expires[id][status]=nil end end
    if M.uncertain[id]then for status in pairs(shadowStatuses)do M.uncertain[id][status]=nil end end
    M.shadowCounts[id]=nil
end
local function put(id,status,now,duration,uncertain)
    local previous=replaces[status]
    if previous then
        if M.statuses[id] then M.statuses[id][previous]=nil end
        if M.expires[id] then M.expires[id][previous]=nil end
        if M.uncertain[id] then M.uncertain[id][previous]=nil end
    end
    M.statuses[id]=M.statuses[id] or {}
    M.expires[id]=M.expires[id] or {}
    M.uncertain[id]=M.uncertain[id] or {}
    if status==37 then M.specialSkin[id]=nil end
    if shadowStatuses[status]then
        for other in pairs(shadowStatuses)do
            if other~=status then
                M.statuses[id][other]=nil;M.expires[id][other]=nil;M.uncertain[id][other]=nil
            end
        end
        M.shadowCounts[id]=shadowCountsByStatus[status]
    end
    M.uncertain[id][status]=uncertain or nil
    M.statuses[id][status]=now
    M.expires[id][status]=duration and now+duration or nil
end
local function consumeShadows(id,count)
    if type(count)~='number'or count<=0 then return end
    local statuses=M.statuses[id]
    if not statuses then return end
    local current=M.shadowCounts[id]
    local currentStatus
    for status in pairs(shadowStatuses)do
        if statuses[status]then currentStatus=status;current=current or shadowCountsByStatus[status];break end
    end
    if not current then return end
    local remaining=current-count
    if remaining<=0 then clearShadowStatuses(id);return end
    M.shadowCounts[id]=remaining
    -- Copy Image has distinct effect IDs for 1, 2, 3, and 4+ images.
    -- Keep the target icon aligned with the number left after this hit.
    if currentStatus and currentStatus~=36 and remaining<=4 then
        local nextStatus=shadowStatusByCount[remaining]
        if nextStatus and nextStatus~=currentStatus then
            local started=statuses[currentStatus]
            local expires=M.expires[id] and M.expires[id][currentStatus]
            local uncertain=M.uncertain[id] and M.uncertain[id][currentStatus]
            statuses[currentStatus]=nil
            if M.expires[id]then M.expires[id][currentStatus]=nil end
            if M.uncertain[id]then M.uncertain[id][currentStatus]=nil end
            statuses[nextStatus]=started
            M.expires[id]=M.expires[id]or{}
            M.expires[id][nextStatus]=expires
            M.uncertain[id]=M.uncertain[id]or{}
            M.uncertain[id][nextStatus]=uncertain
        end
    end
end
function M.isUncertain(id,status) return M.uncertain[id] and M.uncertain[id][status] or false end
function M.remaining(id,status,now)
    local expires=M.expires[id] and M.expires[id][status]
    if expires and M.statuses[id] and M.statuses[id][status] then return math.max(0,expires-now),true end
end
function M.parse(e, unpackBits)
    local offset, limit = 40, e.size*8
    local function read(n)
        if offset+n > limit then error('truncated action packet') end
        local v=unpackBits(e.data_raw,0,offset,n); offset=offset+n; return v
    end
    local a={actor=read(32), targets={}}
    local count=read(6); read(4); a.kind=read(4); a.param=read(32)%65536; read(32)
    for _=1,count do
        local t={id=read(32), actions={}}
        local ac=read(4)
        for _=1,ac do
            read(5);read(12);read(7);read(3)
            local v={param=read(17),message=read(10)}; read(31)
            if read(1)==1 then read(10);v.extra={param=read(17),message=read(10)} end
            if read(1)==1 then read(10);v.spikes={param=read(14),message=read(10)} end
            t.actions[#t.actions+1]=v
        end
        a.targets[#a.targets+1]=t
    end
    return a
end
local function clearDamageEffects(id,message,amount,now)
    if not damage[message] or type(amount)~='number' or amount<=0 then return end
    -- Deliberate display heuristic: positive damage ends tracked Utsusemi,
    -- including attacks that can bypass shadows on the server.
    for _, status in ipairs{66,444,445,446} do
        if M.statuses[id] then M.statuses[id][status]=nil end
        if M.expires[id] then M.expires[id][status]=nil end
        if M.uncertain[id] then M.uncertain[id][status]=nil end
    end
    if not (M.statuses[id] and M.statuses[id][36]) then M.shadowCounts[id]=nil end
    if M.specialSkin[id] and M.specialSkin[id]>now then return end
    if M.statuses[id]then M.statuses[id][37]=nil end
    if M.expires[id]then M.expires[id][37]=nil end
    if M.uncertain[id]then M.uncertain[id][37]=nil end
end
function M.observe(a, now)
    local ja=a.param
    if ja and ja>=512 and ja<1024 then ja=ja-512 end
    if (a.kind==6 or a.kind==14) and ja==156 then
        for _,t in ipairs(a.targets)do for _,v in ipairs(t.actions)do
            if v.message==100 or v.message==101 or lands[v.message]then M.pending[a.actor]=now+60 end
        end end
    end
    if (a.kind==1 or a.kind==4 or a.kind==6 or a.kind==7 or a.kind==11) and a.targets[1] then
        M.targets[a.actor]={id=a.targets[1].id,time=now}
    end
    for _,t in ipairs(a.targets) do
        local statuses=M.statuses[t.id] or {}; M.statuses[t.id]=statuses
        for _,v in ipairs(t.actions) do
            if v.message==31 then consumeShadows(t.id,v.param) end
            clearDamageEffects(t.id,v.message,v.param,now)
            if damage[v.message] then statuses[2]=nil; statuses[19]=nil; statuses[193]=nil end
            -- Ruszor shields are damage-type-specific, so exclude them from inference.
            if a.kind==11 and (a.param==2438 or a.param==2439) and damage[v.message]then
                M.specialSkin[a.actor]=now+180
            end
            local function apply(message,param)
                if lands[message] and param>0 and param<1024 and param~=255 then
                    local spell=a.kind==4 and spellDurations[a.param]
                    local duration=a.kind==4 and ((spell and spell[param]) or spellSeconds[a.param])
                    local mob=a.kind==11 and rules.mob[a.param]
                    local item=a.kind==5 and rules.items[a.param]
                    local ability=(a.kind==6 or a.kind==14) and rules.abilities[ja]
                    if not duration and mob and mob.effect==param then duration=mob.duration end
                    if not duration and item then duration=item[param] end
                    if not duration and ability then duration=ability.effects[param] end
                    local buffAbility=(a.kind==6 or a.kind==14) and buffDurations.abilities[ja]
                    if not duration and buffAbility then duration=buffAbility[param] end
                    if not duration and a.kind==3 and wsDebuffs[a.param] then duration=wsDebuffs[a.param].duration end
                    put(t.id,param,now,duration or rules.status[param])
                    if param==36 then M.shadowCounts[t.id]=1
                    elseif shadowStatuses[param] and a.kind==4 then
                        if a.param==338 then M.shadowCounts[t.id]=3
                        elseif a.param==339 then M.shadowCounts[t.id]=4 end
                    end
                elseif off[message] then
                    if shadowStatuses[param]then clearShadowStatuses(t.id)
                    else statuses[param]=nil;if M.expires[t.id]then M.expires[t.id][param]=nil end;if M.uncertain[t.id]then M.uncertain[t.id][param]=nil end end
                elseif death[message] then M.statuses[t.id]=nil; M.targets[t.id]=nil;M.expires[t.id]=nil;M.uncertain[t.id]=nil;M.pending[t.id]=nil;M.specialSkin[t.id]=nil;M.shadowCounts[t.id]=nil end
            end
            if a.kind==4 and dotBuff[a.param] and spellDamage[v.message] then
                -- Dia/Bio deliver a damage result, not a status-on message.
                local buff=dotBuff[a.param]
                local spell=spellDurations[a.param]
                put(t.id,buff,now,(spell and spell[buff]) or spellSeconds[a.param])
            end
            -- Phoenix's hidden WS secondaries do not emit a status-on result.
            -- Infer only a positive-damage WS hit, and never refresh an active
            -- effect: the server helper refuses to overwrite an existing status.
            local ws=a.kind==3 and wsDebuffs[a.param]
            if ws and (v.message==185 or v.message==187 or v.message==264) and v.param>0 then
                for _,status in ipairs(ws.effects)do
                    local expiry=M.expires[t.id] and M.expires[t.id][status]
                    if not statuses[status] or (expiry and expiry<=now) then
                        put(t.id,status,now,ws.duration,true)
                    end
                end
            end
            -- Mob SP scripts return the buff ID with USES (101), not status-on.
            -- Require a known mob skill and its expected returned status.
            local sp=a.kind==11 and (mobSP[a.param] or rules.mob[a.param])
            if sp and v.message==101 and v.param==sp.effect then
                put(a.actor,sp.effect,now,sp.duration)
            end
            local ability=(a.kind==6 or a.kind==14 or (a.kind==3 and a.param>=512)) and rules.abilities[ja]
            if ability then
                local hit=(v.message==110 or v.message==317) and v.param>0
                local used=v.message==100 or v.message==101
                if hit or (not ability.hit and used)then
                    for status,duration in pairs(ability.effects)do put(t.id,status,now,duration,true)end
                end
            end
            if a.kind==1 and damage[v.message] and M.pending[a.actor] and M.pending[a.actor]>now then
                put(t.id,148,now,30,true);M.pending[a.actor]=nil
            end
            local jobAbility=a.kind==6 or a.kind==14
            local roll=jobAbility and buffDurations.rolls[ja]
            if roll then
                local success=v.message==420 or v.message==421 or v.message==424
                if success and v.param>=1 and v.param<=11 then
                    local expiry=M.expires[t.id] and M.expires[t.id][roll]
                    -- Double-Up changes potency while preserving the roll's expiry.
                    if not statuses[roll] or (expiry and expiry<=now) then
                        put(t.id,roll,now,300,true)
                    end
                elseif v.message==426 or v.message==427 then
                    statuses[roll]=nil
                    if M.expires[t.id] then M.expires[t.id][roll]=nil end
                    if M.uncertain[t.id] then M.uncertain[t.id][roll]=nil end
                end
            end
            local buffAbility=jobAbility and buffDurations.abilities[ja]
            if buffAbility and (v.message==100 or v.message==101) then
                local duration=buffAbility[v.param]
                if duration then put(t.id,v.param,now,duration) end
            end
            apply(v.message,v.param)
            if v.extra then
                clearDamageEffects(t.id,v.extra.message,v.extra.param,now)
                if v.extra.message==166 then
                    put(a.actor,v.extra.param,now,rules.proc[v.extra.param] or rules.status[v.extra.param])
                else apply(v.extra.message,v.extra.param) end
            end
            if v.spikes then
                -- Reactive effects strike the original attacker, not the defender.
                if v.spikes.message==374 and v.spikes.param>0 and v.spikes.param<1024 then
                    put(a.actor,v.spikes.param,now,rules.proc[v.spikes.param] or rules.status[v.spikes.param])
                elseif v.spikes.message==44 or v.spikes.message==132 then
                    clearDamageEffects(a.actor,1,v.spikes.param,now)
                    for _,status in ipairs{2,19,193}do
                        if M.statuses[a.actor]then M.statuses[a.actor][status]=nil end
                    end
                end
            end
        end
    end
end
function M.message(id,status,message)
    if death[message] then M.statuses[id]=nil; M.targets[id]=nil;M.expires[id]=nil;M.uncertain[id]=nil;M.pending[id]=nil;M.specialSkin[id]=nil;M.shadowCounts[id]=nil
    elseif off[message] and M.statuses[id] then
        if shadowStatuses[status]then clearShadowStatuses(id)
        else
            M.statuses[id][status]=nil
            if M.expires[id]then M.expires[id][status]=nil end
            if M.uncertain[id]then M.uncertain[id][status]=nil end
            if status==2 then M.statuses[id][19]=nil; M.statuses[id][193]=nil end
        end
    end
end
function M.list(id,now)
    local out={}
    for status,time in pairs(M.statuses[id] or {}) do
        -- Observation timeout, NOT a claimed duration. Prevent stale indefinite icons.
        local expiry=M.expires[id] and M.expires[id][status]
        if (expiry and now<expiry) or (not expiry and now-time<300) then out[#out+1]=status
        else M.statuses[id][status]=nil;if M.expires[id] then M.expires[id][status]=nil end end
    end
    table.sort(out); return out
end
function M.prune(now)
    for id,expiry in pairs(M.specialSkin)do if expiry<=now then M.specialSkin[id]=nil end end
    for actor,expiry in pairs(M.pending)do if expiry<=now then M.pending[actor]=nil end end
    for id,entries in pairs(M.statuses) do
        for status,time in pairs(entries) do
            local expiry=M.expires[id] and M.expires[id][status]
            if (expiry and now>=expiry) or (not expiry and now-time>=300) then
                entries[status]=nil;if M.expires[id] then M.expires[id][status]=nil end
            end
        end
        if next(entries)==nil then M.statuses[id]=nil;M.expires[id]=nil;M.uncertain[id]=nil;M.shadowCounts[id]=nil end
    end
    for id,v in pairs(M.targets) do if now-v.time>30 then M.targets[id]=nil end end
end
return M
