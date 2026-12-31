WITH TEST AS (
    SELECT
        a.id,
        a.ukiyoe_ids,
        a.attri1,
        (
            SELECT GROUP_CONCAT(
                CASE
                    WHEN b.type = '1' and b.addType != 3 and b.addType != 4 THEN
                        CASE
                          WHEN j.value < 0 THEN CONCAT(b.name, j.value / 100.0)
                          WHEN j.value >= 0 THEN
                            CASE 
                              WHEN b.id = 915 THEN CONCAT('附加等級*', j.value / 1000.0,'的傷害')
                              WHEN b.id = 2009 THEN CONCAT('自身處於護盾狀態時，技能暴擊+35%，最終傷害減免+30%')
                              WHEN b.showAdd = 1 THEN CONCAT(b.name, '+', j.value / 100.0)
                              WHEN b.showAdd = 2 THEN CONCAT(b.name, j.value / 100.0, '點')
                              WHEN b.showAdd != 1 and b.showAdd != 2 THEN CONCAT(b.name)
                            END
                        END
                    WHEN b.type != '1' and b.addType = 6 THEN 
                        CASE
                          WHEN b.showAdd = 1 THEN
                            CASE 
                              WHEN b.type = '2' THEN CONCAT(b.name, '+', j.value, '%')
                              WHEN b.type != '2' THEN CONCAT(b.name, '+', j.value / 100.0)
                            END
                          WHEN b.showAdd != 1 THEN
                            CASE
                              WHEN b.type = '2' THEN CONCAT(b.name, j.value, '%')
                              WHEN b.type != '2' THEN CONCAT(b.name, j.value / 100.0)
                            END
                         END              
                    ELSE 
                      CASE 
                        WHEN b.id = 2003 THEN CONCAT('將自身造成實際傷害的', j.value, '%轉化為自身護盾值（無法觸發覺醒技/突破技）')
                        WHEN b.id = 2004 THEN CONCAT('單次受到直接傷害不會超過最大兵力的', j.value, '%（無法減免重創、混亂、潰散造成的傷害）')
                        WHEN b.id > 2000 and b.id <= 3000 THEN CONCAT(b.name, j.value)
                        WHEN j.value < 0 THEN CONCAT(b.name, j.value, '%') 
                        WHEN j.value >= 0 THEN
                          CASE
                            WHEN b.id in (76,77,78,79,83,84) THEN CONCAT(REPLACE(b.name, ',', '，'), '+', j.value / 100.0, '%')
                            WHEN b.id in (121,122) THEN CONCAT(format(SUBSTR(b.name, 1, 4) || '%1s' || '(' || SUBSTR(b.name, 6) || ')', CONCAT('+', j.value, '%')))
                            ELSE CONCAT(b.name, '+', j.value, '%') 
                          END 
                      END
                END, 
                ','
            )
            from json_each('["' || REPLACE(a.value1, ',', '","') || '"]') j
        ) AS 屬性1,
        a.attri2,
        (
            SELECT GROUP_CONCAT(
                CASE
                    WHEN c.type = '1' and c.addType != 3 and c.addType != 4 THEN
                        CASE
                          WHEN k.value < 0 THEN CONCAT(c.name, k.value / 100.0)
                          WHEN k.value >= 0 THEN
                            CASE 
                              WHEN c.id = 915 THEN CONCAT('附加等級*', k.value / 1000.0,'的傷害')
                              WHEN c.id = 2009 THEN CONCAT('自身處於護盾狀態時，技能暴擊+35%，最終傷害減免+30%')
                              WHEN c.showAdd = 1 THEN CONCAT(c.name, '+', k.value / 100.0)
                              WHEN c.showAdd = 2 THEN CONCAT(c.name, k.value / 100.0, '點')
                              WHEN c.showAdd != 1 and c.showAdd != 2 THEN CONCAT(c.name)
                            END
                        END
                    WHEN c.type != '1' and c.addType = 6 THEN 
                        CASE
                          WHEN c.showAdd = 1 THEN
                            CASE 
                              WHEN c.type = '2' THEN CONCAT(c.name, '+', k.value, '%')
                              WHEN c.type != '2' THEN CONCAT(c.name, '+', k.value / 100.0)
                            END
                          WHEN c.showAdd != 1 THEN
                            CASE 
                              WHEN c.id = 1006 THEN CONCAT(format(REPLACE(c.name, '{1}', '%1s'), CONCAT(k.value, '%')))
                              WHEN c.type = '2' THEN CONCAT(c.name, k.value, '%')
                              WHEN c.type != '2' THEN CONCAT(c.name, k.value / 100.0)
                            END
                         END              
                    ELSE 
                      CASE 
                        WHEN c.id = 2003 THEN CONCAT('將自身造成實際傷害的', k.value, '%轉化為自身護盾值（無法觸發覺醒技/突破技）')
                        WHEN c.id = 2004 THEN CONCAT('單次受到直接傷害不會超過最大兵力的', k.value, '%（無法減免重創、混亂、潰散造成的傷害）')
                        WHEN c.id > 2000 and c.id <= 3000 THEN CONCAT(c.name, k.value)
                        WHEN k.value < 0 THEN CONCAT(c.name, k.value, '%') 
                        WHEN k.value >= 0 THEN
                          CASE
                            WHEN c.id in (76,77,78,79,83,84) THEN CONCAT(REPLACE(c.name, ',', '，'), '+', k.value / 100.0, '%')
                            WHEN c.id in (121,122) THEN CONCAT(format(SUBSTR(c.name, 1, 4) || '%1s' || SUBSTR(c.name, 5), CONCAT('+', k.value, '%')))
                            ELSE CONCAT(c.name, '+', k.value, '%') 
                          END 
                      END
                END, 
                ','
            )
            from json_each('["' || REPLACE(a.value2, ',', '","') || '"]') k
        ) AS 屬性2
    FROM cfg_ukiyoe_combo as a
    LEFT JOIN cfg_attribute as b on a.attri1 = b.id
    LEFT JOIN cfg_attribute as c on a.attri2 = c.id
    group by a.id
),

Matched AS (
    SELECT
        a.id,
        b.attri1,
        b.屬性1 as value1,
        b.attri2,
        b.屬性2 as value2,
        ROW_NUMBER() OVER (
            PARTITION BY a.id 
            ORDER BY INSTR(a.ukiyoe_ids, b.ukiyoe_ids) -- 依關鍵字出現的先後順序排，也可改用 B.id 排
        ) AS rn
    FROM cfg_ukiyoe_combo_skill as a
    LEFT JOIN TEST as b ON INSTR(a.ukiyoe_ids, b.ukiyoe_ids) > 0
)

select 
  --浮世繪ID
  a.id, 
  --浮世繪名稱
  a.name,
  --浮世繪等級
  c.level, 
  --技能描述
  CONCAT(
    CASE
      WHEN a.vertigoFlag = 0 THEN '(不受動搖影響)'
      WHEN a.vertigoFlag = 2 THEN '(不受動搖、静默影響)'
      WHEN a.vertigoFlag = 3 THEN '(不受静默影響)'
      ELSE ''
    END, 
    d.des, 
    ',',
    GROUP_CONCAT(
      DISTINCT CONCAT(
        CASE
          WHEN c.value > 0 and c.hurtSpecies = 1 or c.hurtSpecies = 3 THEN '造成'
          WHEN c.value > 0 and c.hurtSpecies = 2 THEN '回復'
          WHEN c.value > 0 and c.hurtSpecies = 4 THEN '提供'
          WHEN c.value = 0 and c.rate < 100 THEN CONCAT(c.rate, '%概率賦予')
          WHEN c.value = 0 and c.buffRate < 100 THEN CONCAT('(', c.buffRate, '%概率)賦予')
          ELSE '賦予'
        END,
        CASE
          WHEN c.target = 101 THEN '敵方單體'
          WHEN c.target = 102 THEN '敵方豎排'
          WHEN c.target = 103 THEN '敵方前排'
          WHEN c.target = 104 THEN '敵方後排'
          WHEN c.target = 105 THEN '敵方全體'
          WHEN c.target = 106 THEN '敵方隨機1部隊'
          WHEN c.target = 107 THEN '敵方隨機2部隊'
          WHEN c.target = 108 THEN '敵方隨機3部隊'
          WHEN c.target = 109 THEN '敵方發動攻擊部隊'
          WHEN c.target = 110 THEN '敵方兵力高於90%的部隊'
          WHEN c.target = 111 THEN '敵方隨機4部隊'
          WHEN c.target = 112 THEN '敵方兵力最少的部隊'
          WHEN c.target = 113 THEN '敵方兵力最少的2部隊'
          WHEN c.target = 114 THEN '敵方橫排'
          WHEN c.target = 115 THEN '敵方该部队'
          WHEN c.target = 116 THEN '敵方發動攻擊部隊'
          WHEN c.target = 117 THEN '敵方單體所在橫排'
          WHEN c.target = 118 THEN '敵方計策攻擊最高的3部隊'
          WHEN c.target = 119 THEN '敵方兵力最少的3部隊'
          WHEN c.target = 120 THEN '敵方物理攻擊最高的3部隊'
          WHEN c.target = 121 THEN '敵方攻擊最高的部隊'
          WHEN c.target = 122 THEN '敵方攻擊最高的3部隊'
          WHEN c.target = 123 THEN '敵方計策攻擊最高的2部隊'
          WHEN c.target = 124 THEN '敵方攻擊最高的2部隊'
          WHEN c.target = 125 THEN '敵方正面狀態最多的部隊'
          WHEN c.target = 126 THEN '敵方兵力最多的部隊'
          WHEN c.target = 127 THEN '敵方兵力最多的2部隊'
          WHEN c.target = 128 THEN '敵方兵力最多的3部隊'
          WHEN c.target = 129 THEN '敵方正面狀態最多的2部隊'
          WHEN c.target = 130 THEN '敵方後排隨機2部隊'
          WHEN c.target = 131 THEN '敵方前排隨機2部隊'
          WHEN c.target = 132 THEN '敵方防禦最高的部隊'
          WHEN c.target = 133 THEN '敵方防禦最高的2部隊'
          WHEN c.target = 134 THEN '敵方防禦最高的3部隊'
          WHEN c.target = 135 THEN '敵方計策防禦最高的部隊'
          WHEN c.target = 136 THEN '敵方計策防禦最高的2部隊'
          WHEN c.target = 137 THEN '敵方計策防禦最高的3部隊'
          WHEN c.target = 138 THEN '敵方物理防禦最高的部隊'
          WHEN c.target = 139 THEN '敵方物理防禦最高的2部隊'
          WHEN c.target = 140 THEN '敵方物理防禦最高的3部隊'
          WHEN c.target = 141 THEN '敵方正面狀態最多的3部隊'
          WHEN c.target = 142 THEN '敵方奧義最多的部隊'
          WHEN c.target = 143 THEN '敵方奧義最多的2部隊'
          WHEN c.target = 144 THEN '敵方奧義最多的3部隊'
          WHEN c.target = 145 THEN '敵方本回合未行動的隨機1部隊'
          WHEN c.target = 146 THEN '敵方本回合未行動的隨機2部隊'
          WHEN c.target = 147 THEN '敵方本回合未行動的隨機3部隊'
          WHEN c.target = 148 THEN '敵方該部隊相鄰的部隊'
          WHEN c.target = 149 THEN '敵方物理攻擊最高的部隊'
          WHEN c.target = 150 THEN  CONCAT('敵方未擁有', e.name, '的隨機1部隊')
          WHEN c.target = 151 THEN  CONCAT('敵方未擁有', e.name, '的隨機2部隊')
          WHEN c.target = 152 THEN  CONCAT('敵方未擁有', e.name, '的隨機3部隊')
          WHEN c.target = 153 THEN  CONCAT('敵方已擁有', e.name, '的隨機1部隊')
          WHEN c.target = 154 THEN  CONCAT('敵方已擁有', e.name, '的隨機2部隊')
          WHEN c.target = 155 THEN  CONCAT('敵方已擁有', e.name, '的隨機3部隊')
          WHEN c.target = 156 THEN '敵方負面狀態最多的部隊'
          WHEN c.target = 157 THEN '敵方負面狀態最多的2部隊'
          WHEN c.target = 158 THEN '敵方負面狀態最多的3部隊'
          WHEN c.target = 159 THEN '敵方後排隨機1部隊'
          WHEN c.target = 160 THEN '敵方前排隨機1部隊'
          WHEN c.target = 202 THEN '我方豎排'
          WHEN c.target = 203 THEN '我方前排'
          WHEN c.target = 204 THEN '我方後排'
          WHEN c.target = 205 THEN '我方全體'
          WHEN c.target = 206 THEN '我方隨機1部隊'
          WHEN c.target = 207 THEN '我方隨機2部隊'
          WHEN c.target = 208 THEN '我方隨機3部隊'
          WHEN c.target = 209 THEN '我方兵力低於35%的部隊'
          WHEN c.target = 210 THEN '我方隨機4部隊'
          WHEN c.target = 211 THEN '豎排友方部隊'
          WHEN c.target = 212 THEN '我方兵力最少的部隊'
          WHEN c.target = 213 THEN '我方兵力最少的2部隊'
          WHEN c.target = 214 THEN '我方橫排'
          WHEN c.target = 215 THEN '我方横排随机1部队'
          WHEN c.target = 216 THEN '友方該部隊'
          WHEN c.target = 217 THEN '我方計策攻擊最高的3部隊'
          WHEN c.target = 218 THEN '我方物理攻擊最高的3部隊'
          WHEN c.target = 219 THEN '我方兵力最少的3部隊'
          WHEN c.target = 220 THEN '我方攻擊最高的3部隊'
          WHEN c.target = 221 THEN '我方物理攻擊最高的部隊'
          WHEN c.target = 222 THEN '我方計策攻擊最高的部隊'
          WHEN c.target = 223 THEN '我方攻擊最高的部隊'
          WHEN c.target = 224 THEN '自身相鄰的部隊'
          WHEN c.target = 225 THEN '我方橫排其餘部隊'
          WHEN c.target = 226 THEN '負面狀態最多的部隊'
          WHEN c.target = 227 THEN '我方物理攻擊最高的2部隊'
          WHEN c.target = 228 THEN '我方計策攻擊最高的2部隊'
          WHEN c.target = 229 THEN '我方攻擊最高的2部隊'
          WHEN c.target = 230 THEN '我方負面狀態最多的2部隊'
          WHEN c.target = 233 THEN '我方除自身外兵力最少的部隊'
          WHEN c.target = 234 THEN '我方除自身外攻擊最高的部隊'
          WHEN c.target = 235 THEN '我方後排隨機兩部隊'
          WHEN c.target = 236 THEN '我方前排隨機兩部隊'
          WHEN c.target = 237 THEN '我方負面狀態最多的3部隊'
          WHEN c.target = 238 THEN '我方除自身外隨機1部隊'
          WHEN c.target = 239 THEN '我方兵力最多的2部隊'
          WHEN c.target = 240 THEN '我方兵力最多的部隊'
          WHEN c.target = 241 THEN '我方兵力最多的3部隊'
          WHEN c.target = 242 THEN '我方兵力高於50%的部隊'
          WHEN c.target = 243 THEN '我方本回合未行動的隨機1部隊'
          WHEN c.target = 244 THEN '我方本回合未行動的隨機2部隊'
          WHEN c.target = 245 THEN '我方本回合未行動的隨機3部隊'
          WHEN c.target = 246 THEN '我方該部隊相鄰的部隊'
          WHEN c.target = 247 THEN CONCAT('我方未擁有', e.name,'的隨機1部隊')
          WHEN c.target = 248 THEN CONCAT('我方未擁有', e.name,'的隨機2部隊')
          WHEN c.target = 249 THEN CONCAT('我方未擁有', e.name,'的隨機3部隊')
          WHEN c.target = 250 THEN CONCAT('我方已擁有', e.name,'的隨機1部隊')
          WHEN c.target = 251 THEN CONCAT('我方已擁有', e.name,'的隨機2部隊')
          WHEN c.target = 252 THEN CONCAT('我方已擁有', e.name,'的隨機3部隊')
          WHEN c.target = 253 THEN '己方奧義最多的部隊'
          WHEN c.target = 254 THEN '己方奧義最多的2部隊'
          WHEN c.target = 255 THEN '己方奧義最多的3部隊'
          WHEN c.target = 256 THEN '我方後排隨機1部隊'
          WHEN c.target = 257 THEN '我方前排隨機1部隊'
          ELSE ''
        END,
        e.name,
        CASE
          WHEN c.layer > 1 THEN CONCAT('(', c.layer, '層)')
          ELSE ''
        END,
        CASE
          WHEN c.step > 0 THEN CONCAT('(', c.step, '回合)')
          ELSE ''
        END ) ORDER BY c.id ASC )) as 技能,
  --組合屬性1      
  MAX(CASE WHEN f.rn = 1 THEN CONCAT(
                                json_extract(
                                  '["' || REPLACE(f.value1, ',', '","') || '"]', 
                                  '$[' || (c.level) || ']'),
                                CASE WHEN f.attri2 = 0 THEN '' ELSE ' ; ' END,
                                json_extract(
                                  '["' || REPLACE(f.value2, ',', '","') || '"]', 
                                  '$[' || (c.level) || ']')) END) AS 組合屬性1,
  --組合屬性2
  MAX(CASE WHEN f.rn = 2 THEN CONCAT(
                                json_extract(
                                  '["' || REPLACE(f.value1, ',', '","') || '"]', 
                                  '$[' || (c.level) || ']'),
                                 CASE WHEN f.attri2 = 0 THEN '' ELSE ' ; ' END,
                                json_extract(
                                  '["' || REPLACE(f.value2, ',', '","') || '"]', 
                                  '$[' || (c.level) || ']')) END) AS 組合屬性2
from cfg_ukiyoe_combo_skill as a
left join cfg_ukiyoe_combo_skill_result as c on a.id = c.skillid
left join cfg_awaken_skill_state as d on a.state = d.state
left join cfg_buff as e on c.buffid = e.buffid
left join Matched as f on a.id = f.id
group by a.id, c.level
