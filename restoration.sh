#!/bin/bash
# .GIFfany's Xubuntu Default Restorer Script
# Restores:
#   - GTK Theme
#   - Icon Theme
#   - System Font
#   - XFWM (Window Manager) Theme

echo "✨ Restoring Xubuntu defaults... ✨"

# Restore GTK theme (default Xubuntu theme is often "Greybird")
xfconf-query -c xsettings -p /Net/ThemeName -s "Greybird" || {
  echo "Failed to set GTK theme"
}

# Restore Icon theme (default for many Xubuntu versions, adjust if needed)
xfconf-query -c xsettings -p /Net/IconThemeName -s "elementary-xfce-darker" || {
  echo "Failed to set Icon theme"
}

# Restore system font (default: "Sans 10")
xfconf-query -c xsettings -p /Gtk/FontName -s "Sans 10" || {
  echo "Failed to set system font"
}

# Restore XFCE window manager theme (often "Greybird")
xfconf-query -c xfwm4 -p /general/theme -s "Greybird" || {
  echo "Failed to set XFWM theme"
}

echo "🌟 Desktop restoration complete! Enjoy your default look! 🌟"