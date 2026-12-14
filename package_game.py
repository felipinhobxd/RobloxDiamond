from pathlib import Path
import json
root=Path(__file__).parent
src=root/'src'
entries=[(name,'ModuleScript','ReplicatedStorage.DiamondGame.'+name) for name in ['Config','DiamondGenerator','ToolModels','ConverterModels','MachineModels','WorldFactory','LobbyFactory','MuseumFactory','Atrium','Economy','UI','DiamondLore','StoryAvatar','DiamondOpening','WorkshopVisuals','MarketCatalog','PolishFeedback','ArtLibrary']]+[(name,'ModuleScript','ServerScriptService.'+name) for name in ['ProfileStore','PlaceTravel','MuseumStore','DiamondService']]+[('Client.client','Script','ReplicatedStorage.DiamondGame.DiamondClient'),('Server.server','Script','ServerScriptService.DiamondServer')]
code=['-- Diamante: instalador completo. Execute na Command Bar do Studio, em um projeto vazio.','local function ensure(path,class)',' local parent=game local segments=string.split(path,".")',' for i,name in segments do','  local found=parent:FindFirstChild(name)','  if not found then found=Instance.new(if i==#segments then class else "Folder") found.Name=name found.Parent=parent end','  parent=found',' end',' return parent','end']
for name,kind,path in entries:
    text=(src/(name+'.luau')).read_text(encoding='utf-8-sig')
    code+=['do',f'local s=ensure({json.dumps(path)},{json.dumps(kind)})']
    if kind=='Script':code+=['s.Enabled=false']
    code+=['s.Source=[====[\n'+text+'\n]====]']
    if name=='Client.client':code+=['s.RunContext=Enum.RunContext.Client']
    code+=['end']
code += [(src/'InstallWorld.luau').read_text(encoding='utf-8-sig').replace('return "Diamond world installed"','print("Diamond world installed")')]
code += ['game.ServerScriptService.DiamondServer.Enabled=true','game.ReplicatedStorage.DiamondGame.DiamondClient.Enabled=true','print("DIAMANTE instalado. Pressione Play para jogar.")']
(root/'InstallDiamondGame.luau').write_text('\n'.join(code),encoding='utf-8',newline='\n')
print('Complete installer generated')
