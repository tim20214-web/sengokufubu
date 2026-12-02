local skillDescribe = {}
local ConfigData = require("game/ConfigData")
local Config = require("game/Config")

skillDescribe.target = {
	[-3] = _TEXT("敵方發動攻擊部隊"),
	[-2] = _TEXT("該部隊"),
	[-1] = _TEXT("被追擊部隊"),
	[44] = _TEXT("我方部隊每回合首次行動後"),
	[45] = _TEXT("敵方部隊每回合首次行動後"),
	[46] = _TEXT("自身獲得護盾時"),
	[47] = _TEXT("我方部隊每回合首次行動後"),
	[48] = _TEXT("敵方部隊每回合首次行動後"),
	[49] = _TEXT("敵方護盾被擊破時"),
	[50] = _TEXT("我方部隊兵力減少至50%後（每隻部隊僅觸發一次）"),
	[51] = _TEXT("我方普攻結束後"),
	[52] = _TEXT("我方失去一個正面狀態後（每回合最多觸發5次）"),
	[53] = _TEXT("我方失去一個負面狀態時（每回合最多觸發5次）"),
	[54] = _TEXT("敵方失去一個負面狀態時（每回合最多觸發5次）"),
	[55] = _TEXT("敵方失去一個正面狀態時（每回合最多觸發5次）"),
	[59] = _TEXT("自身技能暴擊後"),
	[60] = _TEXT("友軍部隊技能暴擊後"),
	[61] = _TEXT("敌方被施加醉意buff时"),
	[62] = _TEXT("敌方受到另一敌方傷害后"),
	[66] = _TEXT("己方普攻被招架後"),
	[67] = _TEXT("己方受到技能暴擊後"),
	[68] = _TEXT("自身獲得正面狀態時"),
	[69] = _TEXT("自身獲得負面狀態時"),
	[70] = _TEXT("友軍部隊普攻結束後（自身普攻不觸發）"),
	[71] = _TEXT("己方每受到10次傷害後"),
	[72] = _TEXT("敵方回復奧義後"),
	[73] = _TEXT("敵方每釋放5次突破技或覺醒技後"),
	[74] = _TEXT("敵方每釋放4次突破技或覺醒技後"),
	[77] = _TEXT("受到敵方覺醒技或突破技傷害後"),
	[81] = _TEXT("自身回復兵力時(武將自身觸發回復時不觸發)"),
	[82] = _TEXT("敵方回復兵力時"),
	[83] = _TEXT("受到非友軍傷害被擊破後"),
	[84] = _TEXT("己方或敵方部隊兵力減少至50%後（直接被擊破時不觸發）"),
	[85] = _TEXT("己方獲得護盾時"),
	[101] = _TEXT("敵方單體"),
	[102] = _TEXT("敵方豎排"),
	[103] = _TEXT("敵方前排"),
	[104] = _TEXT("敵方後排"),
	[105] = _TEXT("敵方全體"),
	[106] = _TEXT("敵方隨機1部隊"),
	[107] = _TEXT("敵方隨機2部隊"),
	[108] = _TEXT("敵方隨機3部隊"),
	[109] = _TEXT("敵方發動攻擊部隊"),
	[110] = _TEXT("敵方兵力高於90%的部隊"),
	[111] = _TEXT("敵方隨機4部隊"),
	[112] = _TEXT("敵方兵力最少的部隊"),
	[113] = _TEXT("敵方兵力最少的2部隊"),
	[114] = _TEXT("敵方橫排"),
	[115] = _TEXT("敵方该部队"),
	[116] = _TEXT("敵方發動攻擊部隊"),
	[117] = _TEXT("敵方單體所在橫排"),
	[118] = _TEXT("敵方計策攻擊最高的3部隊"),
	[119] = _TEXT("敵方兵力最少的3部隊"),
	[120] = _TEXT("敵方物理攻擊最高的3部隊"),
	[121] = _TEXT("敵方攻擊最高的部隊"),
	[122] = _TEXT("敵方攻擊最高的3部隊"),
	[123] = _TEXT("敵方計策攻擊最高的2部隊"),
	[124] = _TEXT("敵方攻擊最高的2部隊"),
	[125] = _TEXT("敵方正面狀態最多的部隊"),
	[126] = _TEXT("敵方兵力最多的部隊"),
	[127] = _TEXT("敵方兵力最多的2部隊"),
	[128] = _TEXT("敵方兵力最多的3部隊"),
	[129] = _TEXT("敵方正面狀態最多的2部隊"),
	[130] = _TEXT("敵方後排隨機2部隊"),
	[131] = _TEXT("敵方前排隨機2部隊"),
	[132] = _TEXT("敵方防禦最高的部隊"),
	[133] = _TEXT("敵方防禦最高的2部隊"),
	[134] = _TEXT("敵方防禦最高的3部隊"),
	[135] = _TEXT("敵方計策防禦最高的部隊"),
	[136] = _TEXT("敵方計策防禦最高的2部隊"),
	[137] = _TEXT("敵方計策防禦最高的3部隊"),
	[138] = _TEXT("敵方物理防禦最高的部隊"),
	[139] = _TEXT("敵方物理防禦最高的2部隊"),
	[140] = _TEXT("敵方物理防禦最高的3部隊"),
	[141] = _TEXT("敵方正面狀態最多的3部隊"),
	[142] = _TEXT("敵方奧義最多的部隊"),
	[143] = _TEXT("敵方奧義最多的2部隊"),
	[144] = _TEXT("敵方奧義最多的3部隊"),
	[145] = _TEXT("敵方本回合未行動的隨機1部隊"),
	[146] = _TEXT("敵方本回合未行動的隨機2部隊"),
	[147] = _TEXT("敵方本回合未行動的隨機3部隊"),
	[148] = _TEXT("敵方該部隊相鄰的部隊"),
	[149] = _TEXT("敵方物理攻擊最高的部隊"),
	[150] = _TEXT("敵方未擁有{1}的隨機1部隊"),
	[151] = _TEXT("敵方未擁有{1}的隨機2部隊"),
	[152] = _TEXT("敵方未擁有{1}的隨機3部隊"),
	[153] = _TEXT("敵方已擁有{1}的隨機1部隊"),
	[154] = _TEXT("敵方已擁有{1}的隨機2部隊"),
	[155] = _TEXT("敵方已擁有{1}的隨機3部隊"),
	[156] = _TEXT("敵方負面狀態最多的部隊"),
	[157] = _TEXT("敵方負面狀態最多的2部隊"),
	[158] = _TEXT("敵方負面狀態最多的3部隊"),
	[201] = _TEXT("自身"),
	[202] = _TEXT("我方豎排"),
	[203] = _TEXT("我方前排"),
	[204] = _TEXT("我方後排"),
	[205] = _TEXT("我方全體"),
	[206] = _TEXT("我方隨機1部隊"),
	[207] = _TEXT("我方隨機2部隊"),
	[208] = _TEXT("我方隨機3部隊"),
	[209] = _TEXT("我方兵力低於35%的部隊"),
	[210] = _TEXT("我方隨機4部隊"),
	[211] = _TEXT("豎排友方部隊"),
	[212] =	_TEXT("我方兵力最少的部隊"),
	[213] = _TEXT("我方兵力最少的2部隊"),
	[214] = _TEXT("我方橫排"),
	[215] = _TEXT("我方横排随机1部队"),
	[216] = _TEXT("友方該部隊"),
	[217] = _TEXT("我方計策攻擊最高的3部隊"),
	[218] = _TEXT("我方物理攻擊最高的3部队"),
	[219] = _TEXT("我方兵力最少的3部隊"),
	[220] = _TEXT("我方攻擊最高的3部隊"),
	[221] = _TEXT("我方物理攻擊最高的部隊"),
	[222] = _TEXT("我方計策攻擊最高的部隊"),
	[223] = _TEXT("我方攻擊最高的部隊"),
	[224] = _TEXT("自身相鄰的部隊"),
	[225] = _TEXT("我方橫排其餘部隊"),
	[226] = _TEXT("我方負面狀態最多的部隊"),
	[227] = _TEXT("我方物理攻擊最高的2部隊"),
	[228] =	_TEXT("我方計策攻擊最高的2部隊"),
	[229] =	_TEXT("我方攻擊最高的2部隊"),
	[230] =	_TEXT("我方負面狀態最多的2部隊"),
	[233] = _TEXT("我方除自身外兵力最少的部隊"),
	[234] = _TEXT("我方除自身外攻擊最高的部隊"),
	[235] = _TEXT("我方後排隨機兩部隊"),
	[236] =	_TEXT("我方前排隨機兩部隊"),
	[237] = _TEXT("我方負面狀態最多的3部隊"),
	[238] = _TEXT("我方除自身外隨機1部隊"),
	[239] = _TEXT("我方兵力最多的2部隊"),
	[240] = _TEXT("我方兵力最多的部隊"),
	[241] = _TEXT("我方兵力最多的3部隊"),
	[242] = _TEXT("我方兵力高於50%的部隊"),
	[243] = _TEXT("我方本回合未行動的隨機1部隊"),
	[244] = _TEXT("我方本回合未行動的隨機2部隊"),
	[245] = _TEXT("我方本回合未行動的隨機3部隊"),
	[246] = _TEXT("我方該部隊相鄰的部隊"),
	[247] = _TEXT("我方未擁有{1}的隨機1部隊"),
	[248] = _TEXT("我方未擁有{1}的隨機2部隊"),
	[249] = _TEXT("我方未擁有{1}的隨機3部隊"),
	[250] = _TEXT("我方已擁有{1}的隨機1部隊"),
	[251] = _TEXT("我方已擁有{1}的隨機2部隊"),
	[252] = _TEXT("我方已擁有{1}的隨機3部隊"),
	[253] = _TEXT("己方奧義最多的部隊"),
	[254] = _TEXT("己方奧義最多的2部隊"),
	[255] = _TEXT("己方奧義最多的3部隊"),
}

skillDescribe.noBuffRound = {[0] = true,[50014] = true, [50015] = true,[50024] = true,[50025] = true}

skillDescribe.hurtType = {[1] = _TEXT("物理"), [2] = _TEXT("計策"),[3] = _TEXT("指定傷害值"),[4] = _TEXT("其當前兵力的"),[5] = _TEXT("其最大兵力的"),[6] = _TEXT("自身當前兵力的"),[7] = _TEXT("自身最大兵力的")}
skillDescribe.hurtTypeEnShilds = {[1] = _TEXT(" Physical"), [2] = _TEXT("_Stratagem")}

local descList_jp = {"getTarget", "getHurtType", "getPercentValue","getHurtTypeHurtSpeciesBuffId","getHurtSpeciesTarget","getBuffName","getBuffRound","getBuffIdTarget"}
local descList = {"getHurtSpecies", "getTarget","getPercentValue","getHurtType","getHurtSpeciesValue","getBuffName", "getBuffRound"}
local descList_th = {"getHurtSpecies","getHurtTypeAndSpeciesValue","getConnect","getTarget","getPercentValue","getBuffName", "getBuffRound"}
local descList_th_shilds = {"getHurtSpecies","getHurtTypeAndSpeciesValue","getPercentValue","getConnect","getTarget","getBuffName", "getBuffRound"}
local descList_en = {"getHurtSpecies","getPercentValue","getHurtType","getHurtSpeciesValue","getTarget","getBuffName","getTargetValueBuffId","getBuffRound"}
local descList_en_shilds = { "Shilds","getBuffName","getTargetValueBuffId","getBuffRound" }

local prefixList = {"getAwakenSkillVertigoFlag","getAwakenSkillState"}

--技能描述的前缀
function skillDescribe:getSkillPrefix(skill_entry)
	local string_obj = ""
	for i, func in ipairs(prefixList) do
		local desc = skillDescribe[func](skill_entry)
		if desc~=nil then
			string_obj = string.format("%s%s",string_obj,desc)
		end
	end
	if "" ~= string_obj then
		return string.format("<1>%s",string_obj)
	end
	return ""
end

--获取技能描述
function skillDescribe.getskillDescribe(skill)
	local descs,buffInfo = skillDescribe.handleSkillDescribe(skill)
	return skillDescribe.createSkillDescribe(descs),buffInfo
end

--根据不同的语言处理
function skillDescribe.handleSkillDescribe(skill)
	local descs = {}
	local list

	if Config.LANGUAGE == "ja_jp" then
		list = descList_jp
	elseif Config.LANGUAGE == "en_us" then
		if skill.hurtSpecies == 4 then
			list = descList_en_shilds
		else
			list = descList_en
		end
	elseif Config.LANGUAGE == "th_th" then
		if skill.hurtSpecies == 3 or skill.hurtSpecies == 4 then
			list = descList_th_shilds
		else
			list = descList_th	
		end
	else
		list = descList
	end
	for i, func in ipairs(list) do
		local desc = skillDescribe[func](skill)
		print(desc)
		skillDescribe.insert(descs,desc)
	end
	local buffInfo = nil
	if skill.buffId > 0 then
		local cfgBuffs = ConfigData:getCfgBuff()
		buffInfo = cfgBuffs[skill.buffId]
	end
	return descs, buffInfo
end

function skillDescribe.insert(descs,string_obj)
	if string_obj~=nil then
		table.insert(descs, string_obj)
	end
end

function skillDescribe.createSkillDescribe(descs)
	local desc_string = "<1>"
	for i,desc in ipairs(descs) do
		desc_string = string.format("%s%s", desc_string, desc)
	end
	return desc_string
end

function skillDescribe.getAwakenSkillVertigoFlag(skill_entry)
	local vertigoFlag = skill_entry.vertigoFlag
	if vertigoFlag ~= nil and vertigoFlag == 0 then
		return string.format("(%s)",_TEXT("不受動搖影響"))
	elseif vertigoFlag ~= nil and vertigoFlag == 2 then
		return string.format("(%s)",_TEXT("不受動搖、靜默影響"))
	elseif vertigoFlag ~= nil and vertigoFlag == 3 then
		return string.format("(%s)",_TEXT("不受靜默影響"))
	end
	return ;
end

function skillDescribe.getAwakenSkillState( skill_entry )
	local state = skill_entry.state
	return ConfigData:getCfgAwakenSkillStateByState(state).des
end

function skillDescribe.getHurtSpecies(skill)
	local value,hurtSpecies = skill.value,skill.hurtSpecies
	if value > 0 and hurtSpecies == 1 or hurtSpecies == 3 then
		return _TEXT("造成")
		
	elseif value > 0 and hurtSpecies == 2 then
		return _TEXT("回復")

	elseif value > 0 and hurtSpecies == 4 then
		return _TEXT("提供")
	
	elseif value == 0 then
		if skill.rate < 100 then
			return _TEXT("{1}%概率賦予",skill.rate)
		elseif skill.buffRate < 100 then
			return _TEXT("({1}%概率)賦予",skill.buffRate)
		else
			return _TEXT("賦予")
		end		
	end
end

function skillDescribe.getTargetDesc(skill)
	local target = skill.target
	local buffTargetIds = {150,151,152,153,154,155,247,248,249,250,251,252}--特殊要動態顯示buff名的技能目標描述
	local targetDesc = skillDescribe.target[target]
	for key, value in pairs(buffTargetIds) do
		if target == value then
			if skill.buffId > 0 then
				local cfgBuffs = ConfigData:getCfgBuff()
				local buffInfo = cfgBuffs[skill.buffId]
				targetDesc = _TEXT(skillDescribe.target[target],buffInfo.name) 
			end
		end
	end
	return targetDesc
end
function skillDescribe.getTarget(skill)
	local targetDesc = skillDescribe.getTargetDesc(skill)
	if Config.LANGUAGE == "en_us" then
		local hurtSpecies = skill.hurtSpecies
		local value = skill.value
		if value == 0 then
			return
		end
		if hurtSpecies == 1 then
			return " to "..targetDesc
		elseif hurtSpecies == 2 then
			return " for "..targetDesc
		end
	end

	if Config.LANGUAGE == "ja_jp" then
		if skill.rate < 100 and skill.value == 0 then
			return _TEXT("{1}%の確率で",skill.rate) .. targetDesc
		elseif skill.buffRate < 100 and skill.value == 0 then
			return _TEXT("({1}%の確率)で",skill.buffRate) .. targetDesc
		end
	end

	return targetDesc
end

function skillDescribe.getPercentValue(skill)
	local value = skill.value
	if value == 0 then
		return;
	else
		return string.format("<2>%s%%<1>",value);
	end
end

function skillDescribe.getConnect(skill)
	if skill.value > 0 and (skill.hurtSpecies == 1 or skill.hurtSpecies == 3) then
		return "ต่อ"
	end
end

function skillDescribe.getHurtType(skill)
	if Config.LANGUAGE == "ja_jp" then
		local hurtType,value,hurtSpecies = skill.hurtType,skill.value,skill.hurtSpecies
		if(value > 0 and ((hurtSpecies == 2 or hurtSpecies == 3 or hurtSpecies == 4) or (hurtType >=4 and hurtType <= 7)))then
			return skillDescribe.hurtType[hurtType]
		else
			return;
		end
	end
	local value = skill.value
	if value == 0 then
		return;
	end

	if Config.LANGUAGE == "en_us" and skill.hurtSpecies == 3 then
		local hurtType = skill.hurtType
	return skillDescribe.hurtTypeEnShilds[hurtType]
	end

	local hurtType = skill.hurtType
	return skillDescribe.hurtType[hurtType]
end

function skillDescribe.getHurtSpeciesValue(skill)
	local value = skill.value
	if value == 0 then
		return;
	end
	local hurtSpecies = skill.hurtSpecies
	if hurtSpecies == 1 then
		return _TEXT("傷害")

	elseif hurtSpecies == 2 then
		if skill.hurtType >= 4 and skill.hurtType <= 7 then
			if Config.LANGUAGE ~= "en_us" then
				return _TEXT("兵力")
			else
				return
			end
		end
		return _TEXT("攻擊的兵力")

	elseif hurtSpecies == 3 then
		if skill.hurtType >= 4 and skill.hurtType <= 7 then
			return _TEXT("破盾傷害")
		end
		return _TEXT("傷害的破盾傷害")

	elseif hurtSpecies == 4 then
		if skill.hurtType >= 4 and skill.hurtType <= 7 then
			return _TEXT("護盾值")
		end
		return _TEXT("攻擊的護盾值")
		
	end
	return;
end

function skillDescribe.getHurtTypeAndSpeciesValue(skill)
	local value = skill.value
	if value == 0 then
		return;
	end
	
	if skill.hurtSpecies == 1 then
		return skillDescribe.getHurtSpeciesValue(skill) .. skillDescribe.getHurtType(skill)
	elseif skill.hurtSpecies == 2 then
		return skillDescribe.getHurtType(skill) .. skillDescribe.getHurtSpeciesValue(skill)
	elseif skill.hurtSpecies == 3 then
		return string.format("ดาเมจโล่แตกของ%sดาเมจ",skillDescribe.getHurtType(skill))
	elseif skill.hurtSpecies == 4 then
		return string.format("ค่าโล่ป้องกันของ%sโจมตี",skillDescribe.getHurtType(skill))
	end
end

function skillDescribe.getHurtTypeHurtSpeciesBuffId(skill)
	local hurtType,hurtSpecies,buffId,value = skill.hurtType,skill.hurtSpecies,skill.buffId,skill.value
	if Config.LANGUAGE == "ja_jp" then
		if value == 0 then
			return;
		end

		if hurtSpecies == 2 then
			if buffId == 0 then
				return "ほどの兵力を回復する"
			else
				return "ほどの兵力を回復し"
			end
		elseif hurtSpecies == 1 then
			local str
			if hurtType == 1 then
				str = "の物理ダメージを与え"
			elseif hurtType == 2 then
				str = "の計略ダメージを与え"
			else
				if hurtType >= 4 and hurtType <=7 then
					if buffId == 0 then
						return "ほどのダメージを与える"
					else
						return "ほどのダメージを与え"
					end
					
				else
					return 
				end
			end
			if buffId == 0 then
				str = str.."る"
			end
			return str

		elseif hurtSpecies == 3 then
			local str = "ほどの防壁ダメージを与え"
			if buffId == 0 then
				str = str.."る"
			end

			return str
		elseif hurtSpecies == 4 then
			local str = "ほどの防壁効果を与え"
			if buffId == 0 then
				str = str.."る"
			end

			return str
		end
	end
	return;
end

function skillDescribe.getHurtSpeciesTarget(skill)
	local hurtSpecies, target,value = skill.hurtSpecies, skill.target,skill.value
	if Config.LANGUAGE == "ja_jp" then
		if value == 0 then
			return;
		end
		if ((hurtSpecies == 1 or hurtSpecies == 3) and target > 200) or ((hurtSpecies == 2 or hurtSpecies == 4) and target < 200)then
			return "(デメリット)"
		end
	end
end

function skillDescribe.getBuffName(skill)
	local buffId, value = skill.buffId, skill.value
	if Config.LANGUAGE == "ja_jp" then
		if buffId > 0 then
			local cfgBuffs = ConfigData:getCfgBuff()
			local buffInfo = cfgBuffs[buffId]
			if value > 0 then
				if skill.rate < 100 then
					return _TEXT("、{2}%の確率で<2N>{1}{3}<1>",buffInfo.name,skill.rate,skillDescribe.getBuffLayer(skill))
				elseif skill.buffRate < 100 then
					return _TEXT("、({2}%の確率で)<2N>{1}{3}<1>",buffInfo.name,skill.buffRate,skillDescribe.getBuffLayer(skill))
				else
					return _TEXT("、<2N>{1}{2}<1>",buffInfo.name,skillDescribe.getBuffLayer(skill))
				end
			else
				return _TEXT("<2N>{1}{2}<1>",buffInfo.name,skillDescribe.getBuffLayer(skill))
			end
		else
			return
		end
	end
	if buffId == 0 then
		return;
	else
		local cfgBuffs = ConfigData:getCfgBuff()
		local buffInfo = cfgBuffs[buffId]
		if value > 0 then
			if skill.rate < 100 then
				return _TEXT("並有{1}%概率賦予<2N>{2}{3}<1>",skill.rate,buffInfo.name,skillDescribe.getBuffLayer(skill))
			elseif skill.buffRate < 100 then
				return _TEXT("並有({1}%概率)賦予<2N>{2}{3}<1>",skill.buffRate,buffInfo.name,skillDescribe.getBuffLayer(skill))
			else
				return _TEXT("並賦予<2N>{1}{2}<1>",buffInfo.name,skillDescribe.getBuffLayer(skill))
			end
		else
			return _TEXT("<2N>{1}{2}<1>",buffInfo.name,skillDescribe.getBuffLayer(skill))
		end
	end
end

function skillDescribe.getBuffLayer(skill)
	return skill.layer > 1 and _TEXT("({1}層)",skill.layer) or ""
end

function skillDescribe.getTargetValueBuffId(skill)
	local buffId,value,target = skill.buffId,skill.value,skill.target

	local targetDesc = skillDescribe.getTargetDesc(skill)

	if buffId == 0 then
		return
	else
		return " on "..targetDesc
	end
end

function skillDescribe.getBuffRound(skill)
	local buffId, step = skill.buffId, skill.step
	if Config.LANGUAGE == "ja_jp" then
		if buffId > 0 then
			if step == 0 then
				return "効果を発動"
			else
				return _TEXT("(<2>{1}<1>回合)",step)
			end
		else
			return ;
		end
	end
	if skillDescribe.noBuffRound[buffId] then
		return;
	else
		if Config.LANGUAGE == "en_us" and step>1 then
			return _TEXT("(<2>{1}<1>回合)s",step)
		else
			if step > 0 then
				return _TEXT("(<2>{1}<1>回合)",step)
			else
				return ""
			end
		end
	end
end

function skillDescribe.getBuffIdTarget(skill)
	local buffId, target = skill.buffId, skill.target
	if (buffId> 0 and (target < 200 and target > 0 and (buffId < 50022 or buffId > 50100)))
		or (buffId>=50022 and buffId<=50100	and target >200) then
		return "(デメリット)"
	else
		return;
	end
end

function skillDescribe.Shilds(skill)
	if skill.hurtType >= 4 and skill.hurtType <= 7 then
		return string.format("Shields %s, absorbing damage by %s %s",skillDescribe.getTarget(skill) or "",skillDescribe.getPercentValue(skill) or "",skillDescribe.getHurtType(skill) or "")
	else
		return string.format("Shields %s, absorbing damage by %s of your %s Attack",skillDescribe.getTarget(skill) or "",skillDescribe.getPercentValue(skill) or "",skillDescribe.getHurtType(skill) or "")
	end
end

return skillDescribe