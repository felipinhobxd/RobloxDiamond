local E={}
local C=require(script.Parent.Config)
function E.Catalog(run) return if run and run.Chapter==2 and C.Chapter2 then C.Chapter2 else C end
function E.Modifiers(d,run,now)
 local cat=E.Catalog(run) local out={Manual=1+.075*d.Upgrades[1],Auto=1+.075*d.Upgrades[3],Cash=1+.05*d.Upgrades[4],Gems=1+.025*d.Upgrades[8],Walk=1+.02*d.Upgrades[7],Discount=1,Range=24,Crit=.02*d.Upgrades[2]}
 local all,manual,auto=1,1,1
 for k,owned in (run and run.Machines or {}) do
  local item=cat.Machines[tonumber(k)] if owned and item then all+=item.AllBoost or 0 manual+=item.ManualBoost or 0 auto+=item.AutoBoost or 0 end
 end
 out.Manual*=all*manual out.Auto*=all*auto
 local seen={} for _,id in d.EquippedSlots do
  if id>0 and not seen[id] then
   seen[id]=true local cl=C.Classes[id]
   out.Manual*=cl.Manual or 1 out.Auto*=cl.Auto or 1 out.Gems*=cl.Gems or 1 out.Walk*=cl.Walk or 1 out.Discount*=cl.Discount or 1 out.Range=math.max(out.Range,cl.Range or 24)
  end
 end
 out.Classes=seen
 if (d.Boosts.Manual or 0)>(now or 0) then out.Manual*=2 end
 if (d.Boosts.Cash or 0)>(now or 0) then out.Cash*=2 end
 if (d.Boosts.Walk or 0)>(now or 0) then out.Walk*=2 end
 return out
end
function E.ToolPower(d,run)
 local item=E.Catalog(run).Tools[d.Tool] or C.Tools[1] local level=d.ToolLevels[tostring(d.Tool)] or 1
 return if item.LevelPowers then item.LevelPowers[level] else item.Power*(1+.35*(level-1))
end
function E.Quote(d,run)
 local rate=1+math.clamp(run.Rate or 0,0,4)
 local duration=math.max(1,(5-math.clamp(run.Speed or 0,0,4))/(1+.04*d.Upgrades[5]))
 local amount=math.floor(d.Shine/10)*10
 return {Shine=amount,Cash=math.floor(amount/10*rate*E.Modifiers(d,run,os.time()).Cash),Duration=duration,Rate=rate}
end
function E.ToolCost(d,run,id)
 local item=E.Catalog(run).Tools[id] if not item then return nil end
 if not d.OwnedTools[tostring(id)] then return math.floor(item.Cost*E.Modifiers(d,run,os.time()).Discount) end
 local level=d.ToolLevels[tostring(id)] or 1 if level>=5 or id==1 then return nil end
 return math.floor((if item.LevelCosts then item.LevelCosts[level] else item.Cost*({.6,1.2,2.4,4.8})[level])*E.Modifiers(d,run,os.time()).Discount)
end
function E.RollClass(pity,lucky,rng)
 local weights={} local total=0
 for i,c in C.Classes do
  local w=c.Odds if pity>=14 and i<9 then w=0 elseif lucky and i<6 then w=0 end
  weights[i]=w total+=w
 end
 local value=rng:NextNumber(0,total) local acc=0
 for i,w in weights do acc+=w if value<acc then return i end end return 12
end
return E
