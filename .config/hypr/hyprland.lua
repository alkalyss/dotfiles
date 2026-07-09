TERMINAL = os.getenv("TERMINAL")
BROWSER = os.getenv("BROWSER")
FILEMANAGER = "thunar"
MAILCLIENT = "thunderbird"
MENU = "rofi -show drun"

require("env")
require("autostart")
require("input")
require("monitors")
require("bindings")
require("variables")
require("animations")
require("rules")
