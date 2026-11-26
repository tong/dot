-- Swayimg configuration (swayimg >= 5, Lua).
-- Only differences from the built-in defaults are set here; default key
-- bindings stay active. Reference: /usr/share/doc/swayimg/CONFIG.md,
-- full defaults: /usr/share/swayimg/example.lua

--------------------------------------------------------------------------------
-- General
--------------------------------------------------------------------------------
swayimg.mode = "viewer"
swayimg.appid = "swayimg"
swayimg.overlay = true
swayimg.antialiasing = false

--------------------------------------------------------------------------------
-- Image list
--------------------------------------------------------------------------------
swayimg.imagelist.order = "alpha"
swayimg.imagelist.recursive = false
swayimg.imagelist.adjacent = true -- open all files in the start directory

--------------------------------------------------------------------------------
-- Text overlay
--------------------------------------------------------------------------------
swayimg.text.font = "monospace"
swayimg.text.size = 12 -- pixels (~9pt at 96 dpi)
swayimg.text.color = 0xffcccccc
swayimg.text.shadow = 0xa0000000
swayimg.text.timeout = 5
swayimg.text.status_timeout = 3

--------------------------------------------------------------------------------
-- Viewer
--------------------------------------------------------------------------------
swayimg.viewer.default_scale = "optimal"
swayimg.viewer.history = 1
swayimg.viewer.preload = 1
swayimg.viewer.set_window_background(0x00000000)
swayimg.viewer.text = {
  topleft = {
    "{name}",
    "{format}",
    "{sizehr}",
    "{frame.width}x{frame.height}",
    "{meta.Exif.Photo.DateTimeOriginal}",
    "{meta.Exif.Image.Model}",
  },
  topright = { "{list.index}/{list.total}" },
  bottomleft = { "{scale}", "{frame.index}/{frame.total}" },
}

local function bind(keys, fn)
  swayimg.viewer.on_key(keys, fn)
end

bind("q", swayimg.exit)
bind("space", function() swayimg.viewer.open("next") end)
bind("home", function() swayimg.viewer.open("first") end)
bind("end", function() swayimg.viewer.open("last") end)
bind("d", function() swayimg.viewer.open("next_dir") end)
bind("Shift+d", function() swayimg.viewer.open("prev_dir") end)
bind("o", function() swayimg.viewer.frame = swayimg.viewer.frame + 1 end)
bind("Shift+o", function()
  if swayimg.viewer.frame > 0 then
    swayimg.viewer.frame = swayimg.viewer.frame - 1
  end
end)
bind("s", function() swayimg.viewer.animation = not swayimg.viewer.animation end)
bind("Shift+s", function() swayimg.mode = "slideshow" end)
bind("r", swayimg.viewer.reload)
bind("i", function() swayimg.text.visible = not swayimg.text.visible end)

-- zoom
local function zoom(factor)
  swayimg.viewer.scale = swayimg.viewer.scale * factor
end
bind({ "plus", "Ctrl+j" }, function() zoom(1.1) end)
bind("Ctrl+k", function() zoom(1 / 1.1) end)
bind("w", function() swayimg.viewer.set_fix_scale("width") end)
bind("Shift+w", function() swayimg.viewer.set_fix_scale("height") end)
bind("z", function() swayimg.viewer.set_fix_scale("fit") end)
bind("Shift+z", function() swayimg.viewer.set_fix_scale("fill") end)
bind("0", function() swayimg.viewer.set_fix_scale("real") end)

-- delete file from disk
bind("Shift+Delete", function()
  local img = swayimg.viewer.get_image()
  if img then
    os.remove(img.path)
    swayimg.imagelist.remove(img.path)
  end
end)

-- scroll: Ctrl zoom, Shift next/prev file, Alt next/prev frame, else move
swayimg.viewer.on_scroll(function(kmods, horizontal, vertical)
  if kmods == "Ctrl" and vertical then
    local mouse = swayimg.get_mouse_pos()
    local scale = swayimg.viewer.scale
    swayimg.viewer.set_abs_scale(scale - scale * vertical / 10.0, mouse.x, mouse.y)
  elseif kmods == "Shift" and vertical then
    swayimg.viewer.open(vertical > 0 and "next" or "prev")
  elseif kmods == "Alt" and vertical then
    local frame = swayimg.viewer.frame + (vertical > 0 and 1 or -1)
    swayimg.viewer.frame = math.max(frame, 0)
  else
    local pos = swayimg.viewer.get_position()
    swayimg.viewer.set_abs_position(pos.x + math.floor((horizontal or 0) * 50),
                                    pos.y + math.floor((vertical or 0) * 50))
  end
end)

swayimg.viewer.on_signal("USR1", swayimg.viewer.reload)
swayimg.viewer.on_signal("USR2", function() swayimg.viewer.open("next") end)

--------------------------------------------------------------------------------
-- Gallery
--------------------------------------------------------------------------------
swayimg.gallery.thumb_size = 200
swayimg.gallery.cache = 100
swayimg.gallery.aspect = "fill"
swayimg.gallery.window_color = 0x00000000
swayimg.gallery.unselected_color = 0xff202020
swayimg.gallery.selected_color = 0xff404040
swayimg.gallery.border_color = 0xff000000
swayimg.gallery.text = {
  bottomright = { "{name}" },
}

swayimg.gallery.on_key("q", swayimg.exit)
swayimg.gallery.on_key("r", swayimg.gallery.reload)
swayimg.gallery.on_key("i", function() swayimg.text.visible = not swayimg.text.visible end)
swayimg.gallery.on_key("Shift+Delete", function()
  local img = swayimg.gallery.get_image()
  if img then
    os.remove(img.path)
    swayimg.imagelist.remove(img.path)
  end
end)
