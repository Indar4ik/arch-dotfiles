require("env")

-- Палитра noctalia
require("noctalia").apply_theme()

require("monitor")
require("input")

require("appearance")
require("scrolling")
require("animations")

require("start")
require("rules")
require("binds")

if hl.plugin.hyprbars ~= nil then
    require("hyprbars")
end
