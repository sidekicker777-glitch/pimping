fx_version 'bodacious'
game 'gta5'

shared_script 'library.lua'
client_script 'client.lua'
server_script 'framework.lua'
server_script 'server.lua'

lua54 'yes' 
escrow_ignore {
  'client.lua',
  'server.lua',
  'library.lua',
  'framework.lua'
}
dependency '/assetpacks'