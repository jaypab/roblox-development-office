import json,pathlib
root=pathlib.Path(__file__).resolve().parents[1]
groups={
 'ReplicatedStorage.Config':['StageConfig','RarityConfig','PetStatsConfig','UIConfig','PetAnimationConfig','BiomeConfig','EnemyMotion'],
 'ServerScriptService.CombatServer':['CombatValidator','MountManager','RunSessionManager','DungeonEngine','StageGenerator','AnimalCatalog','EnemyAnimation','EnemyNavigation'],
 'ServerScriptService.HubServer':['InventoryManager','HatchService','RanchManager'],
 'ServerScriptService':['WorldBuilder','EnvironmentArt','ServerMain.server'],
 'StarterPlayer.StarterPlayerScripts.CombatClient':['DungeonHUDController','PetMountClient','PetAnimator','RadialFXRenderer','WorldAtmosphere','EnemyAnimator'],
 'StarterPlayer.StarterPlayerScripts.HubClient':['InventoryUIController','HatchingAnimations'],
 'StarterPlayer.StarterPlayerScripts':['ClientMain.client'],
}
data=[]
for parent,names in groups.items():
 for name in names:
  data.append({'parent':parent,'name':name.split('.')[0],'class':'Script' if name.endswith('.server') else 'LocalScript' if name.endswith('.client') else 'ModuleScript','source':(root/'src'/(name+'.luau')).read_text(encoding='utf8')})
(root/'build'/'scripts.json').write_text(json.dumps(data),encoding='utf8')
print(len(data),'scripts packaged')
