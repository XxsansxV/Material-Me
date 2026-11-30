-------------------
---- HYMISSION ----
-------------------

if hl.plugin.hymission then
  local keybounded = require("confd.keybinds")

  local ok, colors = pcall(require, "confd.colors")
  if not ok then
      colors = {
          primary = "ffffff",
          secondary = "ffffff",
          surface = "595959",
      }
  end

  hl.config({
    plugin = {
      hymission = {
        gesture_close_restores_focus = 0,
        pick_labels_enabled = 1,
        pick_labels_direct_activate = 1,

        window_decoration_enabled = 0,
        show_focus_indicator = 1,
        focus_selected_color = "rgba(" .. colors.primary .. "ee)",

        -- workspace_strip_force_show = 1,
        -- backdrop_blur = 1,
      }
    }
  })

  hl.bind(keybounded.mainMod .. " + W", hl.plugin.hymission.toggle)

  hl.plugin.hymission.gesture({
      fingers   = 3,
      direction = "vertical",
      action    = "toggle",
  })
else
  -- the notif appeared 3 times when the plugin was loaded... don't do that.
  -- hl.notification.create({text="Hyprland plugins : hymission doesn't exist!", timeout=10000, icon=0})
end
