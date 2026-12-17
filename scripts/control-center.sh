#!/bin/bash

while true; do
    STATUS=$(cyberlab status 2>&1)

    yad --title="CyberNest Control Center" \
        --width=650 \
        --height=380 \
        --center \
        --image=/usr/local/share/cybernest/logo/cybernest-logo.png \
        --text="<span size='xx-large'><b>CyberNest OS</b></span>

<b>CONTROL CENTER</b>
Security Learning Environment

<b>System Status</b>
$STATUS

Pilih fitur yang ingin digunakan." \
        --button="Lab Mode:10" \
        --button="Daily Mode:11" \
        --button="Buka DVWA:12" \
        --button="Materi:13" \
        --button="Security Check:14" \
        --button="Log:15" \
        --button="Keluar:0"

    case $? in
        10)
            xfce4-terminal --disable-server --hold -e "sudo cyberlab mode lab"
            ;;
        11)
            xfce4-terminal --disable-server --hold -e "sudo cyberlab mode daily"
            ;;
        12)
            if systemctl is-active --quiet apache2 &&
               systemctl is-active --quiet mariadb; then
                xdg-open http://127.0.0.1/DVWA/login.php
            else
                yad --info --text="Aktifkan Lab Mode terlebih dahulu."
            fi
            ;;
        13)
            thunar /usr/share/cybernest/cyberlab/
            ;;
        14)
            xfce4-terminal --hold -e "sudo secheck"
            ;;
        15)
            xfce4-terminal --hold -e "sudo tail -n 50 /var/log/cyberlab.log"
            ;;
        *)
            exit 0
            ;;
    esac
done
