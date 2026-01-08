 getgenv().sets = {
    title = 'Elixyr Hub Key System',
    tab_width = 110,
    window_size = {
        x = 480,
        y = 360
    },
    acrylic = false,
    theme = 'amethyst',
    keybind = 'end'
}

local Interface = loadstring(game:HttpGet('https://raw.githubusercontent.com/RiqWhatever/Amfer/refs/heads/main/init.lua'))()

local __Flags = Interface.Flags
local Key

local __KeyTab = Interface:create_tab('Key', 'key')

__KeyTab:create_input('KeyInput', {
  title = 'Key input',
  --// description = '',
  default = 'Key Here',
  place = '...',
})

__KeyTab:create_button({
  title = 'Check Key',
  --// description = '',
  callback = function()
    cloneref(game:GetService('Debris')):AddItem(cloneref(game:GetService('CoreGui')).ScreenGui, 0)
    
    script_key=__Flags['KeyInput'];
    loadstring(game:HttpGet('https://api.luarmor.net/files/v4/loaders/9f9623c84d044ad6406d221286a219d7.lua'))()
  end
})

__KeyTab:create_button({
  title = 'Get Key',
  --// description = '',
  callback = function()
    setclipboard('https://ads.luarmor.net/get_key?for=Death_ball_Key_System-gHUgLciogZZa')
    
    Interface:notify({
      title = 'Success',
      content = 'Copied key system to clipboard.',
      duration = 3
    })
  end
})

__KeyTab:create_button({
  title = 'Join Discord',
  --// description = '',
  callback = function()
    setclipboard('https://discord.gg/VT2pBqvGug')
    
    Interface:notify({
      title = 'Success',
      content = 'Copied discord invite to clipboard.',
      duration = 3
    })
  end
})

Interface:select_tab(1)
