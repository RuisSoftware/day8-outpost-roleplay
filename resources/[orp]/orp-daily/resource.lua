name 'orp-daily'
version '0.2.0'
author 'Steel Hull Studio'
description 'Daily reward: once a day money or items, more for every day in a row'
game_version '3.5'

config 'config.lua'
dependencies { 'orp-core' }
ui_page 'ui/index.html'
server_scripts { 'server/*.lua' }
client_scripts { 'client/*.lua' }
files { 'ui/*', 'ui/fonts/*' }
