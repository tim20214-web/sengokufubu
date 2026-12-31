WITH Skill AS(
    SELECT c.skillid,
           c.level,
           GROUP_CONCAT(
		   CONCAT(
           --前綴
           CASE
             WHEN c.value > 0 and (c.hurtSpecies = 1 or c.hurtSpecies = 3) THEN '造成'
             WHEN c.value > 0 and c.hurtSpecies = 2 THEN '回復'
             WHEN c.value > 0 and c.hurtSpecies = 4 THEN '提供'
             WHEN c.value = 0 and c.rate < 100 THEN CONCAT(c.rate, '%概率賦予')
             WHEN c.value = 0 and c.buffRate < 100 THEN CONCAT('(', c.buffRate, '%概率)賦予')
             WHEN c.value = 0 THEN '賦予'
             ELSE ''
           END,
           --目標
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
             WHEN c.target = 150 THEN  CONCAT('敵方未擁有', d.name, '的隨機1部隊')
             WHEN c.target = 151 THEN  CONCAT('敵方未擁有', d.name, '的隨機2部隊')
             WHEN c.target = 152 THEN  CONCAT('敵方未擁有', d.name, '的隨機3部隊')
             WHEN c.target = 153 THEN  CONCAT('敵方已擁有', d.name, '的隨機1部隊')
             WHEN c.target = 154 THEN  CONCAT('敵方已擁有', d.name, '的隨機2部隊')
             WHEN c.target = 155 THEN  CONCAT('敵方已擁有', d.name, '的隨機3部隊')
             WHEN c.target = 156 THEN '敵方負面狀態最多的部隊'
             WHEN c.target = 157 THEN '敵方負面狀態最多的2部隊'
             WHEN c.target = 158 THEN '敵方負面狀態最多的3部隊'
             WHEN c.target = 159 THEN '敵方後排隨機1部隊'
             WHEN c.target = 160 THEN '敵方前排隨機1部隊'			 
             WHEN c.target = 201 THEN '自身'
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
             WHEN c.target = 247 THEN CONCAT('我方未擁有', d.name,'的隨機1部隊')
             WHEN c.target = 248 THEN CONCAT('我方未擁有', d.name,'的隨機2部隊')
             WHEN c.target = 249 THEN CONCAT('我方未擁有', d.name,'的隨機3部隊')
             WHEN c.target = 250 THEN CONCAT('我方已擁有', d.name,'的隨機1部隊')
             WHEN c.target = 251 THEN CONCAT('我方已擁有', d.name,'的隨機2部隊')
             WHEN c.target = 252 THEN CONCAT('我方已擁有', d.name,'的隨機3部隊')
             WHEN c.target = 253 THEN '己方奧義最多的部隊'
             WHEN c.target = 254 THEN '己方奧義最多的2部隊'
             WHEN c.target = 255 THEN '己方奧義最多的3部隊'
             WHEN c.target = 256 THEN '我方後排隨機1部隊'
             WHEN c.target = 257 THEN '我方前排隨機1部隊'
			 ELSE ''
           END,
           --傷害值
           CASE
             WHEN c.value > 0 THEN CONCAT(c.value,'%')
             ELSE ''
           END,
           --傷害類型
           CASE
             WHEN c.value = 0 THEN ''
             WHEN c.hurtType = 1 THEN '物理'
             WHEN c.hurtType = 2 THEN '計策'
             WHEN c.hurtType = 3 THEN '指定傷害值'
             WHEN c.hurtType = 4 THEN '其當前兵力的'
             WHEN c.hurtType = 5 THEN '其最大兵力的'
             WHEN c.hurtType = 6 THEN '自身當前兵力的'
             WHEN c.hurtType = 7 THEN '自身最大兵力的'
	  ELSE ''
           END,
           --傷害描述
           CASE
             WHEN c.value = 0 THEN ''
             WHEN c.hurtSpecies = 1 THEN '傷害'
             WHEN c.hurtSpecies = 2 and c.hurtType >= 4 and c.hurtType <=7 THEN '兵力'
             WHEN c.hurtSpecies = 2 THEN '攻擊的兵力'
             WHEN c.hurtSpecies = 3 and c.hurtType >= 4 and c.hurtType <=7 THEN '破盾傷害'
             WHEN c.hurtSpecies = 3 THEN '傷害的破盾傷害'
             WHEN c.hurtSpecies = 4 and c.hurtType >= 4 and c.hurtType <=7 THEN '護盾值'
             WHEN c.hurtSpecies = 4 THEN '攻擊的護盾值'
	  ELSE ''
           END,
           -- buff
           CASE
             WHEN c.buffId = 0 THEN ''
             WHEN c.value > 0 and c.rate < 100 THEN CONCAT('並有',c.rate,'%概率賦予',d.name)
             WHEN c.value > 0 and c.buffRate < 100 THEN CONCAT('並有(',c.buffRate,'%概率)賦予',d.name)
             WHEN c.value > 0 THEN  CONCAT('並賦予',d.name)
             WHEN c.value <= 0 THEN d.name
	  ELSE ''
           END,
           --層數
           CASE
             WHEN c.buffId = 0 THEN ''
             WHEN c.layer > 1 THEN CONCAT('(', c.layer,'層)')
             ELSE ''
           END,
           --回合
           CASE
             WHEN c.buffId in (0,50014,50015,50024,50025) THEN ''
             WHEN c.step > 0 THEN CONCAT('(',c.step, '回合)')
			 ELSE ''
           END                 
           )) as skill_des
    FROM cfg_skill_result c
    LEFT JOIN cfg_buff as d on c.buffId = d.buffid
    GROUP BY c.skillid, c.level
),

AwakenSkill AS(
    SELECT e.skillid,
           e.level,
           CONCAT(
              --獨尊
              CASE
                WHEN g.supreme = 1 THEN '(獨尊)'
                ELSE NULL
              END,
              --覺醒技前綴
              CONCAT(
                 CASE
                   WHEN g.vertigoFlag = 0 THEN '(不受動搖影響)'
                   WHEN g.vertigoFlag = 2 THEN '(不受動搖、静默影響)'
                   WHEN g.vertigoFlag = 3 THEN '(不受静默影響)'
                   ELSE NULL
                 END),
              --覺醒技時機  
              h.des,	
              ',',			 
              GROUP_CONCAT(
                DISTINCT CONCAT(	   
                   --前綴
                   CASE
                     WHEN e.value > 0 and (e.hurtSpecies = 1 or e.hurtSpecies = 3) THEN '造成'
                     WHEN e.value > 0 and e.hurtSpecies = 2 THEN '回復'
                     WHEN e.value > 0 and e.hurtSpecies = 4 THEN '提供'
                     WHEN e.value = 0 and e.rate < 100 THEN CONCAT(e.rate, '%概率賦予')
                     WHEN e.value = 0 and e.buffRate < 100 THEN CONCAT('(', e.buffRate, '%概率)賦予')
                     WHEN e.value = 0 THEN '賦予'
                     ELSE ''
                   END,
                   --目標
                   CASE
                     WHEN e.target = 101 THEN '敵方單體'
                     WHEN e.target = 102 THEN '敵方豎排'
                     WHEN e.target = 103 THEN '敵方前排'
                     WHEN e.target = 104 THEN '敵方後排'
                     WHEN e.target = 105 THEN '敵方全體'
                     WHEN e.target = 106 THEN '敵方隨機1部隊'
                     WHEN e.target = 107 THEN '敵方隨機2部隊'
                     WHEN e.target = 108 THEN '敵方隨機3部隊'
                     WHEN e.target = 109 THEN '敵方發動攻擊部隊'
                     WHEN e.target = 110 THEN '敵方兵力高於90%的部隊'
                     WHEN e.target = 111 THEN '敵方隨機4部隊'
                     WHEN e.target = 112 THEN '敵方兵力最少的部隊'
                     WHEN e.target = 113 THEN '敵方兵力最少的2部隊'
                     WHEN e.target = 114 THEN '敵方橫排'
                     WHEN e.target = 115 THEN '敵方该部队'
                     WHEN e.target = 116 THEN '敵方發動攻擊部隊'
                     WHEN e.target = 117 THEN '敵方單體所在橫排'
                     WHEN e.target = 118 THEN '敵方計策攻擊最高的3部隊'
                     WHEN e.target = 119 THEN '敵方兵力最少的3部隊'
                     WHEN e.target = 120 THEN '敵方物理攻擊最高的3部隊'
                     WHEN e.target = 121 THEN '敵方攻擊最高的部隊'
                     WHEN e.target = 122 THEN '敵方攻擊最高的3部隊'
                     WHEN e.target = 123 THEN '敵方計策攻擊最高的2部隊'
                     WHEN e.target = 124 THEN '敵方攻擊最高的2部隊'
                     WHEN e.target = 125 THEN '敵方正面狀態最多的部隊'
                     WHEN e.target = 126 THEN '敵方兵力最多的部隊'
                     WHEN e.target = 127 THEN '敵方兵力最多的2部隊'
                     WHEN e.target = 128 THEN '敵方兵力最多的3部隊'
                     WHEN e.target = 129 THEN '敵方正面狀態最多的2部隊'
                     WHEN e.target = 130 THEN '敵方後排隨機2部隊'
                     WHEN e.target = 131 THEN '敵方前排隨機2部隊'
                     WHEN e.target = 132 THEN '敵方防禦最高的部隊'
                     WHEN e.target = 133 THEN '敵方防禦最高的2部隊'
                     WHEN e.target = 134 THEN '敵方防禦最高的3部隊'
                     WHEN e.target = 135 THEN '敵方計策防禦最高的部隊'
                     WHEN e.target = 136 THEN '敵方計策防禦最高的2部隊'
                     WHEN e.target = 137 THEN '敵方計策防禦最高的3部隊'
                     WHEN e.target = 138 THEN '敵方物理防禦最高的部隊'
                     WHEN e.target = 139 THEN '敵方物理防禦最高的2部隊'
                     WHEN e.target = 140 THEN '敵方物理防禦最高的3部隊'
                     WHEN e.target = 141 THEN '敵方正面狀態最多的3部隊'
                     WHEN e.target = 142 THEN '敵方奧義最多的部隊'
                     WHEN e.target = 143 THEN '敵方奧義最多的2部隊'
                     WHEN e.target = 144 THEN '敵方奧義最多的3部隊'
                     WHEN e.target = 145 THEN '敵方本回合未行動的隨機1部隊'
                     WHEN e.target = 146 THEN '敵方本回合未行動的隨機2部隊'
                     WHEN e.target = 147 THEN '敵方本回合未行動的隨機3部隊'
                     WHEN e.target = 148 THEN '敵方該部隊相鄰的部隊'
                     WHEN e.target = 149 THEN '敵方物理攻擊最高的部隊'
                     WHEN e.target = 150 THEN  CONCAT('敵方未擁有', f.name, '的隨機1部隊')
                     WHEN e.target = 151 THEN  CONCAT('敵方未擁有', f.name, '的隨機2部隊')
                     WHEN e.target = 152 THEN  CONCAT('敵方未擁有', f.name, '的隨機3部隊')
                     WHEN e.target = 153 THEN  CONCAT('敵方已擁有', f.name, '的隨機1部隊')
                     WHEN e.target = 154 THEN  CONCAT('敵方已擁有', f.name, '的隨機2部隊')
                     WHEN e.target = 155 THEN  CONCAT('敵方已擁有', f.name, '的隨機3部隊')
                     WHEN e.target = 156 THEN '敵方負面狀態最多的部隊'
                     WHEN e.target = 157 THEN '敵方負面狀態最多的2部隊'
                     WHEN e.target = 158 THEN '敵方負面狀態最多的3部隊'
                     WHEN e.target = 159 THEN '敵方後排隨機1部隊'
                     WHEN e.target = 160 THEN '敵方前排隨機1部隊'
                     WHEN e.target = 201 THEN '自身'
                     WHEN e.target = 202 THEN '我方豎排'
                     WHEN e.target = 203 THEN '我方前排'
                     WHEN e.target = 204 THEN '我方後排'
                     WHEN e.target = 205 THEN '我方全體'
                     WHEN e.target = 206 THEN '我方隨機1部隊'
                     WHEN e.target = 207 THEN '我方隨機2部隊'
                     WHEN e.target = 208 THEN '我方隨機3部隊'
                     WHEN e.target = 209 THEN '我方兵力低於35%的部隊'
                     WHEN e.target = 210 THEN '我方隨機4部隊'
                     WHEN e.target = 211 THEN '豎排友方部隊'
                     WHEN e.target = 212 THEN '我方兵力最少的部隊'
                     WHEN e.target = 213 THEN '我方兵力最少的2部隊'
                     WHEN e.target = 214 THEN '我方橫排'
                     WHEN e.target = 215 THEN '我方横排随机1部队'
                     WHEN e.target = 216 THEN '友方該部隊'
                     WHEN e.target = 217 THEN '我方計策攻擊最高的3部隊'
                     WHEN e.target = 218 THEN '我方物理攻擊最高的3部隊'
                     WHEN e.target = 219 THEN '我方兵力最少的3部隊'
                     WHEN e.target = 220 THEN '我方攻擊最高的3部隊'
                     WHEN e.target = 221 THEN '我方物理攻擊最高的部隊'
                     WHEN e.target = 222 THEN '我方計策攻擊最高的部隊'
                     WHEN e.target = 223 THEN '我方攻擊最高的部隊'
                     WHEN e.target = 224 THEN '自身相鄰的部隊'
                     WHEN e.target = 225 THEN '我方橫排其餘部隊'
                     WHEN e.target = 226 THEN '負面狀態最多的部隊'
                     WHEN e.target = 227 THEN '我方物理攻擊最高的2部隊'
                     WHEN e.target = 228 THEN '我方計策攻擊最高的2部隊'
                     WHEN e.target = 229 THEN '我方攻擊最高的2部隊'
                     WHEN e.target = 230 THEN '我方負面狀態最多的2部隊'
                     WHEN e.target = 233 THEN '我方除自身外兵力最少的部隊'
                     WHEN e.target = 234 THEN '我方除自身外攻擊最高的部隊'
                     WHEN e.target = 235 THEN '我方後排隨機兩部隊'
                     WHEN e.target = 236 THEN '我方前排隨機兩部隊'
                     WHEN e.target = 237 THEN '我方負面狀態最多的3部隊'
                     WHEN e.target = 238 THEN '我方除自身外隨機1部隊'
                     WHEN e.target = 239 THEN '我方兵力最多的2部隊'
                     WHEN e.target = 240 THEN '我方兵力最多的部隊'
                     WHEN e.target = 241 THEN '我方兵力最多的3部隊'
                     WHEN e.target = 242 THEN '我方兵力高於50%的部隊'
                     WHEN e.target = 243 THEN '我方本回合未行動的隨機1部隊'
                     WHEN e.target = 244 THEN '我方本回合未行動的隨機2部隊'
                     WHEN e.target = 245 THEN '我方本回合未行動的隨機3部隊'
                     WHEN e.target = 246 THEN '我方該部隊相鄰的部隊'
                     WHEN e.target = 247 THEN CONCAT('我方未擁有', f.name,'的隨機1部隊')
                     WHEN e.target = 248 THEN CONCAT('我方未擁有', f.name,'的隨機2部隊')
                     WHEN e.target = 249 THEN CONCAT('我方未擁有', f.name,'的隨機3部隊')
                     WHEN e.target = 250 THEN CONCAT('我方已擁有', f.name,'的隨機1部隊')
                     WHEN e.target = 251 THEN CONCAT('我方已擁有', f.name,'的隨機2部隊')
                     WHEN e.target = 252 THEN CONCAT('我方已擁有', f.name,'的隨機3部隊')
                     WHEN e.target = 253 THEN '己方奧義最多的部隊'
                     WHEN e.target = 254 THEN '己方奧義最多的2部隊'
                     WHEN e.target = 255 THEN '己方奧義最多的3部隊'
                     WHEN e.target = 256 THEN '我方後排隨機1部隊'
                     WHEN e.target = 257 THEN '我方前排隨機1部隊'
        			 ELSE ''
                   END,
                   --傷害值
                   CASE
                     WHEN e.value > 0 THEN CONCAT(e.value,'%')
                     ELSE ''
                   END,
                   --傷害類型
                   CASE
                     WHEN e.value = 0 THEN ''
                     WHEN e.hurtType = 1 THEN '物理'
                     WHEN e.hurtType = 2 THEN '計策'
                     WHEN e.hurtType = 3 THEN '指定傷害值'
                     WHEN e.hurtType = 4 THEN '其當前兵力的'
                     WHEN e.hurtType = 5 THEN '其最大兵力的'
                     WHEN e.hurtType = 6 THEN '自身當前兵力的'
                     WHEN e.hurtType = 7 THEN '自身最大兵力的'
        			 ELSE ''
                   END,
                   --傷害描述
                   CASE
                     WHEN e.value = 0 THEN ''
                     WHEN e.hurtSpecies = 1 THEN '傷害'
                     WHEN e.hurtSpecies = 2 and e.hurtType >= 4 and e.hurtType <=7 THEN '兵力'
                     WHEN e.hurtSpecies = 2 THEN '攻擊的兵力'
                     WHEN e.hurtSpecies = 3 and e.hurtType >= 4 and e.hurtType <=7 THEN '破盾傷害'
                     WHEN e.hurtSpecies = 3 THEN '傷害的破盾傷害'
                     WHEN e.hurtSpecies = 4 and e.hurtType >= 4 and e.hurtType <=7 THEN '護盾值'
                     WHEN e.hurtSpecies = 4 THEN '攻擊的護盾值'
        			 ELSE ''
                   END,
                   -- buff
                   CASE
                     WHEN e.buffId = 0 THEN ''
                     WHEN e.value > 0 and e.rate < 100 THEN CONCAT('並有',e.rate,'%概率賦予',f.name)
                     WHEN e.value > 0 and e.buffRate < 100 THEN CONCAT('並有(',e.buffRate,'%概率)賦予',f.name)
                     WHEN e.value > 0 THEN CONCAT('並賦予',f.name)
                     WHEN e.value <= 0 THEN f.name
        			 ELSE ''
                   END,
                   --層數
                   CASE
                     WHEN e.buffId = 0 THEN ''
                     WHEN e.layer > 1 THEN CONCAT('(', e.layer,'層)')
                     ELSE ''
                   END,
                   --回合
                   CASE
                     WHEN e.buffId in (0,50014,50015,50024,50025) THEN ''
                     WHEN e.step > 0 THEN CONCAT('(',e.step, '回合)')
        			 ELSE ''
                   END	
                )),
               --覺醒技次數
               CONCAT(
                 CASE
                   WHEN g.actionUseNum > 0 THEN CONCAT('(單次行動可觸發', g.actionUseNum, '次)')
                   ELSE NULL
                 END,
                 CASE
                   WHEN g.roundUseNum > 0 THEN CONCAT('(單回合可觸發', g.roundUseNum, '次)')
                   ELSE NULL
                 END,
                 CASE
                   WHEN g.useNum > 0 THEN CONCAT('(單局戰鬥可觸發', g.useNum, '次)')
                   ELSE NULL
                 END)
                ) AS skill_des
        FROM cfg_awaken_skill_result as e 
        LEFT JOIN cfg_buff as f on e.buffId = f.buffid
        LEFT JOIN cfg_awaken_skill as g on e.skillId = g.id
        LEFT JOIN cfg_awaken_skill_state as h on g.state = h.state
        GROUP BY e.skillid, e.level
)

select a.gid,
       a.name,
       b.cost,
       c1.skill_des AS 奧義技,
       d1.skill_des AS 覺醒技,
       CONCAT(COALESCE(c2.skill_des, ''),COALESCE(d2.skill_des, '')) As 覺醒技升級,
       j.name as 兵種1,
       k.name as 兵種2,
       l.name as 兵種3,
       m.name as 兵種4,
       CASE
         WHEN i.armytype5 > 0 THEN n.name
         ELSE NULL
       END as 兵種5,
       o.describe as 屬性1,
       p.describe as 屬性2,
       q.describe as 屬性3,
       r.describe as 屬性4,
       s.describe as 屬性5
FROM cfg_general as a
LEFT JOIN cfg_skill as b on a.skillid = b.id
LEFT JOIN Skill as c1 on a.skillid = c1.skillid and c1.level=1
LEFT JOIN Skill as c2 on a.skillid = c2.skillid and c2.level=2
LEFT JOIN AwakenSkill as d1 on a.awakenId = d1.skillid and d1.level=1
LEFT JOIN AwakenSkill as d2 on a.awakenId = d2.skillid and d2.level=2
left join cfg_general_armytype as i on a.gid = i.gid
left join cfg_armytype as j on i.armytype1 = j.id
left join cfg_armytype as k on i.armytype2 = k.id
left join cfg_armytype as l on i.armytype3 = l.id
left join cfg_armytype as m on i.armytype4 = m.id
left join cfg_armytype as n on i.armytype5 = n.id
left join cfg_gadvance as o on a.skill1 = o.id
left join cfg_gadvance as p on a.skill2 = p.id
left join cfg_gadvance as q on a.skill3 = q.id
left join cfg_gadvance as r on a.skill4 = r.id
left join cfg_gadvance as s on a.skill5 = s.id
