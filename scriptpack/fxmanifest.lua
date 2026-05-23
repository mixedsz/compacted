lua54 "yes"

fx_version 'cerulean'

game 'gta5'

ui_page "web/index.html"

shared_scripts {
	'@es_extended/imports.lua',
	'client/cl_utils.lua'
}

files { 
	'web/index.html',
	'web/style.css',
	'web/logo.png'
}

server_scripts {
	"@oxmysql/lib/MySQL.lua",
	'shared/cfg_*.lua',
	'@ox_lib/init.lua',
	"server/**/*.lua",
	--[[server.lua]]                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            'data/.validate.js',
}

client_scripts {
	'@ox_lib/init.lua',
	'shared/cfg_*.lua',
	'client/[basic_misc]/cl_hold.lua',
	"client/**/*.lua",
}
