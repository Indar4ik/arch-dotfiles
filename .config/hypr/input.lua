hl.config({
    input = {
        kb_layout = "us,ru",
        kb_options = "grp:win_space_toggle, grp:caps_toggle",

        sensitivity = 0.3,
        accel_profile = "flat",
    }
})

hl.gesture({
   fingers = 3,
   direction = "horizontal",
   action = "workspace"
})
