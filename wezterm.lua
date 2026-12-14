local config = {}

require("lua.appearance").apply(config)
require("lua.keys").apply(config)

require("lua.status").register()
require("lua.session").register()

return config
