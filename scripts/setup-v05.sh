#!/bin/sh
set -eu

cat > /etc/xdg/ar-os/conky.conf <<'EOF'
conky.config = {
    alignment = 'top_right',
    gap_x = 28,
    gap_y = 60,
    minimum_width = 170,
    minimum_height = 108,
    own_window = true,
    own_window_type = 'desktop',
    own_window_transparent = true,
    own_window_argb_visual = true,
    double_buffer = true,
    update_interval = 1,
    use_xft = true,
    font = 'DejaVu Sans:size=10',
    default_color = 'ffffff',
};
conky.text = [[
${font DejaVu Sans:size=22}${time %H:%M}${font}
${time %A, %d %B %Y}
RAM $mem / $memmax
CPU ${cpu}%
]];
EOF

# Desktop icon launcher for PCManFM.
cat > /usr/share/applications/ar-os-home.desktop <<'EOF'
[Desktop Entry]
Type=Application
Name=Recycle Bin
Comment=Open the user workspace
Exec=pcmanfm
Icon=user-trash
Terminal=false
Categories=System;
EOF
