function fish_greeting
    # set message (curl -s --max-time 0.5 'wttr.in/?format=3')
    # if test "$message" = ""
    #     set message "idk"
    # end
    set message (uptime)
    set SCRIPT_DIR (realpath (status dirname))
    cowsay -f "$SCRIPT_DIR/cat.cow" "$message" | dotacat
end
