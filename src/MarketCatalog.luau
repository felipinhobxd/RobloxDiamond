local Market = {}
Market.Rarities = {"Comum","Incomum","Raro","Épico","Lendário","Mítico"}
Market.Boosts = {
 {Name="Pulso de brilho",Key="Manual",Icon="x2",Desc="Dobra o brilho da limpeza manual.",Price=20,Duration=900,Color=Color3.fromRGB(73,195,164)},
 {Name="Conversão em dobro",Key="Cash",Icon="$",Desc="Dobra o dinheiro ao converter brilho.",Price=20,Duration=900,Color=Color3.fromRGB(236,166,69)},
 {Name="Passos leves",Key="Walk",Icon=">>",Desc="Dobra sua velocidade de caminhada.",Price=20,Duration=900,Color=Color3.fromRGB(110,177,243)},
}
Market.Boxes = {
 {Name="Caixa básica",Key="Boxes",Tier=1,Desc="Um visual surpresa para sua ferramenta.",Price=50,Odds={60,25,10,4,.9,.1},Color=Color3.fromRGB(225,164,97)},
 {Name="Caixa premium",Key="PremiumBoxes",Tier=2,Desc="Começa na raridade incomum.",Price=150,Odds={0,30,45,20,4,1},Color=Color3.fromRGB(167,135,231)},
 {Name="Caixa exclusiva",Tier=3,Desc="Só tem visuais raros ou superiores.",Price=500,Odds={0,0,60,30,8,2},Color=Color3.fromRGB(236,127,147)},
}

function Market.Quote(data,id)
 local isBox=id>3
 local item=if isBox then Market.Boxes[id-3] else Market.Boosts[id]
 if not item then return nil end
 local free=0
 if isBox and item.Key then free=data[item.Key] or 0 end
 return {Id=id, Item=item, IsBox=isBox, Free=free, Price=if free>0 then 0 else item.Price}
end

return Market
