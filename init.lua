local UI = require(script.ui.main)

local Modules = {
    teleport = require(script.modules.teleport),
    esp = require(script.modules.esp),
    speed = require(script.modules.speed)
}

UI:init(Modules)
