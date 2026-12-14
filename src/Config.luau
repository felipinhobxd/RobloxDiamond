local C={Version=2,Title="💎 LIMPE UM DIAMANTE"}
C.Tools={
 {Name="Pano de microfibra",Emoji="🧻",Cost=0,Power=1,Area=1,Color=Color3.fromRGB(235,235,220)},
 {Name="Esponja de polimento básica",Emoji="🧽",Cost=200,Power=8,Area=1,Color=Color3.fromRGB(58,157,72)},
 {Name="Almofada de polimento mecânico",Emoji="⚫",Cost=10000,Power=100,Area=2,Color=Color3.fromRGB(200,48,48)},
 {Name="Polidora rotativa profissional",Emoji="🔧",Cost=500000,Power=1500,Area=3,Color=Color3.fromRGB(209,45,49)},
 {Name="Ferramenta de precisão avançada",Emoji="🔬",Cost=25000000,Power=25000,Area=4,Color=Color3.fromRGB(72,235,236)},
 {Name="Polidor de pulso",Emoji="⚡",Cost=750000000,Power=650000,Area=5,Color=Color3.fromRGB(178,111,249)},
}
C.Areas={{Name="Casa",Cost=0},{Name="Garagem",Cost=3000},{Name="Oficina",Cost=150000},{Name="Laboratório",Cost=8000000},{Name="Porão",Cost=500000000}}
C.Rates={
 {Name="Prensa de moedas",Cost=10,Value=2,Desc="Prensa o brilho em moedas. Cada 10 ✨ passa a render 💵 2."},
 {Name="Refinaria",Cost=1000,Value=3,Desc="Refina o brilho. Cada 10 ✨ passa a render 💵 3."},
 {Name="Impulsionador a vapor",Cost=50000,Value=4,Desc="Vapor aumenta o rendimento para 10 ✨ = 💵 4."},
 {Name="Cofre de ouro",Cost=1000000,Value=5,Desc="O rendimento máximo: 10 ✨ = 💵 5."},
}
C.Speeds={
 {Name="Acelerador de equipamentos",Cost=10,Value=4,Desc="A conversão agora leva 4 segundos."},
 {Name="Soprador turbo",Cost=500,Value=3,Desc="Uma turbina acelera a conversão para 3 segundos."},
 {Name="Bobina de faíscas",Cost=25000,Value=2,Desc="Eletricidade extra para converter em 2 segundos."},
 {Name="Motor crono",Cost=500000,Value=1,Desc="Acelera o próprio tempo: conversão em apenas 1 segundo."},
}
-- Power is awarded per tick. Every machine is a single physical purchase.
C.Machines={
 {Name="Polidora rotativa",Cost=5,Power=3,Interval=2,Area=1,Style="rotator"},
 {Name="Amortecedor elétrico",Cost=60,Power=13,Interval=1.2,Area=1,Style="buffer"},
 {Name="Escova automática",Cost=180,Power=50,Interval=1.5,Area=1,Style="rail"},
 {Name="Ventilador de resfriamento",Cost=350,AutoBoost=.5,Area=1,Style="fan"},
 {Name="Sistema de lubrificação",Cost=800,AllBoost=.25,Area=1,Style="pump"},
 {Name="Ar condicionado",Cost=1200,AllBoost=.2,Area=1,Style="ac"},
 {Name="Lançador de ar comprimido",Cost=5000,Power=230,Interval=1.5,Area=2,Style="tanks"},
 {Name="Polidora de tambor",Cost=12000,Power=650,Interval=2,Area=2,Style="drum"},
 {Name="Turbo compressor",Cost=24000,Power=1400,Interval=2.5,Area=2,Style="compressor"},
 {Name="Motor V8 de polimento",Cost=40000,Power=2500,Interval=2.5,Area=2,Style="engine"},
 {Name="Polidor de arcos",Cost=65000,Power=3900,Interval=3,Area=2,Style="arc"},
 {Name="Parede de ferramentas",Cost=50000,ManualBoost=.5,Area=2,Style="pegboard"},
 {Name="Torre de lixamento",Cost=250000,Power=4200,Interval=2,Area=3,Style="sander"},
 {Name="Máquina de polimento CNC",Cost=1400000,Power=24000,Interval=3,Area=3,Style="cnc"},
 {Name="Braço robótico",Cost=3200000,Power=49000,Interval=3.5,Area=3,Style="robot"},
 {Name="Unidade de filtragem de ar",Cost=2000000,AllBoost=.25,Area=3,Style="filter"},
 {Name="Estação de afiação",Cost=3000000,ManualBoost=.5,Area=3,Style="pegboard"},
 {Name="Coletor de poeira do ciclone",Cost=5500000,AllBoost=.5,Area=3,Style="cyclone"},
 {Name="Polidor de laser",Cost=15000000,Power=76000,Interval=2.5,Area=4,Style="laser"},
 {Name="Gerador de plasma",Cost=36000000,Power=180000,Interval=3,Area=4,Style="plasma"},
 {Name="Ressonador sônico",Cost=85000000,Power=510000,Interval=3,Area=4,Style="sonic"},
 {Name="Painel de calibração",Cost=120000000,AutoBoost=.6,Area=4,Style="panel"},
 {Name="Reator de fusão",Cost=350000000,AllBoost=.75,Area=4,Style="fusion"},
 {Name="Fábrica de nanorrobôs",Cost=180000000,Power=1200000,Interval=3,Area=4,Style="nanobots"},
 {Name="Supercomputador",Cost=240000000,AutoBoost=.5,Area=4,Style="computer"},
 {Name="Polidor de buracos negros",Cost=1000000000,Power=1600000,Interval=2.5,Area=5,Style="blackhole"},
 {Name="Alterador de realidade",Cost=2400000000,Power=4300000,Interval=3,Area=5,Style="reality"},
 {Name="Erosor cronológico",Cost=5500000000,Power=9800000,Interval=3,Area=5,Style="chrono"},
 {Name="Estabilizador gravitacional",Cost=8000000000,AutoBoost=.5,Area=5,Style="gravity"},
 {Name="Forja de energia",Cost=12000000000,Power=15000000,Interval=3,Area=5,Style="energy"},
 {Name="Bateria de antimatéria",Cost=17000000000,AllBoost=.5,Area=5,Style="battery"},
 {Name="Amplificador do infinito",Cost=22000000000,AllBoost=1,Area=5,Style="infinity"},
}
C.Tools[5].LevelPowers={25000,50000,80000,105000,125000}
C.Tools[5].LevelCosts={15000000,30000000,60000000,120000000}
C.Upgrades={
 {Name="💪 Braços fortes",Desc="+7,5% de brilho manual por nível",Step=.075},
 {Name="✨ Brilho sortudo",Desc="+2% de chance de brilho em dobro por nível",Step=.02},
 {Name="⚙️ Ajuste de máquinas",Desc="+7,5% de brilho automático por nível",Step=.075},
 {Name="💵 Melhores taxas",Desc="+5% de dinheiro na conversão por nível",Step=.05},
 {Name="⚡ Conversão rápida",Desc="+4% de velocidade de conversão por nível",Step=.04},
 {Name="🚀 Vantagem inicial",Desc="+$25 no início de cada partida por nível",Step=25},
 {Name="👟 Pés rápidos",Desc="+2% de velocidade de caminhada por nível",Step=.02},
 {Name="💎 Localizador de gemas",Desc="+2,5% de gemas recebidas por nível",Step=.025},
}
C.UpgradeCosts={10,20,30,50,75,100,150,225,325,500}
C.Classes={
 {Name="💪 Graxa de cotovelo",Desc="Esfrega a cada 1,25s, de qualquer lugar da casa.",Rarity="COMUM",Odds=22},
 {Name="✋ Mãos de lixa",Desc="+15% de brilho manual.",Rarity="COMUM",Odds=19,Manual=1.15},
 {Name="💎 Bolso de gemas",Desc="+10% de gemas recebidas.",Rarity="COMUM",Odds=15,Gems=1.1},
 {Name="⚙️ Buffer",Desc="+10% de brilho automático.",Rarity="INCOMUM",Odds=12,Auto=1.1},
 {Name="👟 Corredor",Desc="+20% de velocidade de caminhada.",Rarity="INCOMUM",Odds=10,Walk=1.2},
 {Name="🏷️ Minerador de barganhas",Desc="10% de desconto em salas, máquinas, ferramentas e conversora.",Rarity="RARO",Odds=5,Discount=.9},
 {Name="🔥 Sequência de brilho",Desc="Cada esfregada soma 1%, até 25%. Reinicia após 2s sem esfregar.",Rarity="RARO",Odds=4},
 {Name="🎰 Jackpot",Desc="10% de chance de brilho x10 e 10% de não receber brilho.",Rarity="RARO",Odds=4},
 {Name="🧴 Garrafa de cera",Desc="Ative +30% por 10s. Recarrega em 20s.",Rarity="ÉPICO",Odds=3},
 {Name="💦 Lavadora de pressão",Desc="Um jato contínuo e potente à distância.",Rarity="ÉPICO",Odds=3,Manual=1.3,Range=60},
 {Name="🔦 Polidor de laser",Desc="Limpeza à distância com 1,5x de potência.",Rarity="LENDÁRIO",Odds=2,Manual=1.5,Range=80},
 {Name="👥 Reflexão",Desc="Um reflexo esfrega a cada 0,5s. +50% manual e automático; +10% de progresso manual.",Rarity="MÍTICO",Odds=1,Manual=1.5,Auto=1.5},
}
C.RarityColors={COMUM=Color3.fromRGB(165,174,185),INCOMUM=Color3.fromRGB(93,201,102),RARO=Color3.fromRGB(88,167,250),["ÉPICO"]=Color3.fromRGB(183,94,236),["LENDÁRIO"]=Color3.fromRGB(255,198,66),["MÍTICO"]=Color3.fromRGB(246,85,151)}
C.Skins={}
local names={"Original","Verde limão","Amarelo ensolarado","Meia-noite","Vermelho cereja","Madeira","Azul oceânico","Denim","Cromo","Mármore","Chiclete","Ouro","Lava","Galáxia","Relâmpago","Esmeralda","Rosa suave","Laranja","Violeta","Gelo","Cobre","Safira","Rubra","Jade","Areia","Névoa","Floresta","Oceano","Pérola","Céu","Ametista","Arco-íris","Aurora","Solar","Estelar","Diamantina"}
for i,name in names do table.insert(C.Skins,{Name=name,Color=if i==1 then Color3.fromRGB(205,46,49) else Color3.fromHSV(((i-2)*.137)%1,.65,.92),Rarity=if i<=8 then "COMUM" elseif i<=16 then "INCOMUM" elseif i<=25 then "RARO" elseif i<=31 then "ÉPICO" elseif i<=35 then "LENDÁRIO" else "MÍTICO"}) end
C.Rewards={{Seconds=300,Gems=15,Name="💎 15 gemas"},{Seconds=600,Boxes=1,Name="📦 Caixa básica"},{Seconds=900,Gems=25,Name="💎 25 gemas"},{Seconds=1200,Boost="Walk",Name="👟 Impulso de caminhada"},{Seconds=1800,Gems=35,Name="💎 35 gemas"},{Seconds=2700,Spins=1,Name="🎲 1 giro"},{Seconds=3600,Boxes=1,Premium=true,Name="🎁 Caixa premium"},{Seconds=5400,Lucky=1,Name="🍀 1 giro sortudo"}}
C.Daily={{Gems=25,Name="💎 25 gemas"},{Spins=1,Name="🎲 1 giro"},{Gems=50,Name="💎 50 gemas"},{Boxes=1,Premium=true,Name="🎁 Caixa premium"},{Spins=2,Name="🎲 2 giros"},{Gems=100,Name="💎 100 gemas"},{Gems=100,Lucky=1,Name="🍀 Giro sortudo + 100 gemas"}}
C.DirtStages={"Diamante bruto","Escovado","Suavizado","Melhorado","Brilhante","Polido","Diamante impecável"}
C.StageThresholds={0,1e4,1e6,1e9,5e9,125e9,250e9}
function C.Stage(progress) local n=1 for i,t in C.StageThresholds do if progress>=t then n=i end end return n end
function C.Goal(_cycle) return 250000000000 end
function C.Format(n)
 for _,x in {{1e12,"T"},{1e9,"B"},{1e6,"M"},{1e3,"K"}} do if math.abs(n)>=x[1] then return (string.format("%.2f",n/x[1]):gsub("0+$",""):gsub("%.$",""))..x[2] end end
 return tostring(math.floor(n))
end
function C.Description(item)
 if item.Desc then return item.Desc end
 if item.Power then return "Produz "..C.Format(item.Power).." ✨ a cada "..item.Interval.." segundos." end
 return "+"..math.floor((item.AllBoost or item.AutoBoost or item.ManualBoost or 0)*100).."% de brilho "..(if item.AllBoost then "manual e automático." elseif item.ManualBoost then "manual." else "automático.")
end
return C
