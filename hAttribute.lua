local hAttribute = {}
local ConfigData = require("game/ConfigData")

function hAttribute:getName(id)
    return ConfigData:getAttributeById(id).name
end

function hAttribute:getDesc(id,value)
    local attr = ConfigData:getAttributeById(id)
    -- dump(attr)
    if (tonum(attr.type) == 1 and tonum(attr.addType) ~= 3 and tonum(attr.addType) ~= 4) then
        if value < 0 then
            return _TEXT("{1}{2}",attr.des,value / 100)
        else
            if id == 915 then
                return _TEXT("附加等級*{1}的傷害",value / 1000)
            elseif id == 2009 then
                return _TEXT("自身處於護盾狀態時，技能暴擊+35%，最終傷害減免+30%")
            end
            if attr.showAdd == 1 then
                return _TEXT("{1}+{2}",attr.des,value / 100)
            elseif attr.showAdd == 2 then--怒意值奥义值相關
                return _TEXT("{1}{2}點",attr.des,value / 100)
            else
                return _TEXT("{1}",attr.des)    
            end
        end        
    elseif(tonum(attr.addType) == 3) then
        local buff = ConfigData:getCfgBuff()[value / 100]
        if buff then
            return _TEXT("免疫{1}",buff.name)
        end
        return ""
    elseif( tonum(attr.addType) == 4) then
        local buff = ConfigData:getCfgBuff()[value/100]
        if buff then
            return _TEXT(attr.des,buff.name)
        end
    elseif(tonum(attr.addType) == 5) then
        local buff = ConfigData:getCfgBuff()[value]
        if buff then
            -- subType == 3 的 buff 不加回合数显示
            if buff.subType == 3 then
                return _TEXT("進入戰場時，賦予自身{1}",buff.name)
            else
                return _TEXT(attr.des,buff.name)
            end
        end
    elseif(tonum(attr.addType) == 6) then
        local desc
        if (attr.showAdd == 1) then
            if (tonum(attr.type) == 2) then
                desc = _TEXT(attr.des,'+'..value..'%')
            else
                desc = _TEXT(attr.des,'+'..(value/100))
            end
        else
            if (tonum(attr.type) == 2) then
                desc = _TEXT(attr.des,value..'%')
            else
                desc = _TEXT(attr.des,value/100)
            end
        end
        return desc
    else
        if id == 2003 then
            return _TEXT("將自身造成實際傷害的{1}%轉化為自身護盾值（無法觸發覺醒技/突破技）",value)
        elseif id == 2004 then
            return _TEXT("單次受到直接傷害不會超過最大兵力的{1}%（無法減免重創、混亂、潰散造成的傷害）",value)
        elseif id > 2000 and id <= 3000 then
            return _TEXT(attr.des,value)
        end
        if value < 0 then
            return _TEXT("{1}{2}%",attr.des,value)
        else
            return _TEXT("{1}+{2}%",attr.des,value)
        end
    end
end


-- hAttribute

function hAttribute:getRtDescAndBuff(id,value)
    local attr = ConfigData:getAttributeById(id)
    -- dump(attr)
    -- dump(value)
    if (tonum(attr.type) == 1 and tonum(attr.addType) ~= 3 and tonum(attr.addType) ~= 4) then
        if value < 0 then
            return _TEXT("<1>{1}<2>{2}<1>",attr.des,value / 100)
        else
            if id == 915 then
                return _TEXT("<1>附加等級<2>*{1}<1>的傷害",value / 1000)
            elseif id == 2009 then
                return _TEXT("<1>自身處於護盾狀態時，技能暴擊<2>+35%<1>，最終傷害減免<2>+30%<1>")
            end
            if attr.showAdd == 1 then
                return _TEXT("<1>{1}<2>+{2}<1>",attr.des,value / 100)
            elseif attr.showAdd == 2 then--怒意值奥义值相關
                return _TEXT("<1>{1}<2>{2}<1>點",attr.des,value / 100)
            else
                return _TEXT("<1>{1}<1>",attr.des)
            end
        end        
    elseif(tonum(attr.addType) == 3) then
        local buff = ConfigData:getCfgBuff()[value / 100]
        if buff then
            return _TEXT("<1>免疫<2>{1}<1>",buff.name),buff
        end
        return ""
    elseif(tonum(attr.addType) == 4) then
        local buff = ConfigData:getCfgBuff()[value/100]
        if buff then
            -- subType == 3 的 buff 不加回合数显示
            if buff.subType == 3 then
                if (attr.id == 933) then
                    return "<1>".._TEXT("進入戰場時，賦予自身{1}","<2>"..buff.name.. _TEXT("({1}層)", 2) .."<1>"),buff
                elseif (attr.id == 934) then
                    return "<1>".._TEXT("進入戰場時，賦予自身{1}","<2>"..buff.name.. _TEXT("({1}層)", 3) .."<1>"),buff
                end
                return "<1>".._TEXT("進入戰場時，賦予自身{1}","<2>"..buff.name.."<1>"),buff
            else
                return "<1>".._TEXT(attr.des,"<2>"..buff.name.."<1>"),buff
            end
        end
    elseif(tonum(attr.addType) == 5) then
        local buff = ConfigData:getCfgBuff()[value]
        if buff then
            return "<1>".._TEXT(attr.des,"<2>"..buff.name.."<1>"),buff
        end
    elseif(tonum(attr.addType) == 6) then
        local desc
        if (attr.showAdd == 1) then
            if (tonum(attr.type) == 2) then
                desc = _TEXT('<1>'..attr.des,'<2>+'..value..'%<1>')
            else
                desc = _TEXT('<1>'..attr.des,'<2>+'..(value/100)..'<1>')
            end
        else
            if (tonum(attr.type) == 2) then
                desc = _TEXT('<1>'..attr.des,'<2>'..value..'%<1>')
            else
                desc = _TEXT('<1>'..attr.des,'<2>'..(value/100)..'<1>')
            end
        end
        return desc
    else
        if id == 2003 then
            return _TEXT("<1>將自身造成實際傷害的<2>{1}%<1>轉化為自身護盾值（無法觸發覺醒技/突破技）<1>",value)
        elseif id == 2004 then
            return _TEXT("<1>單次受到直接傷害不會超過最大兵力的<2>{1}%<1>（無法減免重創、混亂、潰散造成的傷害）<1>",value)
        elseif id > 2000 and id <= 3000 then --兵装觉醒技能
            return "<1>" .. _TEXT(attr.des,"<2>" .. value .. "<1>")
        end
        if value < 0 then
            return _TEXT("<1>{1}<2>{2}%<1>",attr.des,value)
        else
            return _TEXT("<1>{1}<2>+{2}%<1>",attr.des,value)
        end
    end
end

return hAttribute