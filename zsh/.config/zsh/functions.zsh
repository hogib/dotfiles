# ~/.config/zsh/functions.zsh

_shutdown() {
    # --- CONFIG ---
    local COUNTDOWN_SEC=${1:-10}

    # --- COLORS ---
    local BR=$'\e[1;31m' # BOLD Red
    local DR=$'\e[0;31m' # DIM Red
    local W=$'\e[1;37m'  # White
    local N=$'\e[0m'     # Reset

    trap "echo -e '\n\n${W}[!] ADMINISTRATOR CREDENTIALS AUTHENTICATED. SEQUENCE ABORTED.${N}'; return" SIGINT

    #warning
    clear
    echo -e "\a"
    echo "${BR}[CRITICAL] KERNEL PANIC DETECTED AT MEMORY ADDRESS 0x000000${N}"
    echo "${BR}[CRITICAL] UNAUTHORIZED USER SESSION ACTIVE.${N}"
    echo ""
    echo "${W}INITIATING EMERGENCY CONTAINMENT PROTOCOL...${N}"
    sleep 1

    #pretend deleting a bunch of shit
    echo "${DR}--- BEGINNING RAPID DISK SANITIZATION ---${N}"

    local -a dirs=("/usr/bin" "/etc/shadow" "$HOME/projects" "/var/log" "/sys/kernel" "/boot/efi")

    for i in {1..80}; do
        local rand_hex=$(printf "%08x" $((RANDOM * RANDOM)))
        local rand_dir=${dirs[$((RANDOM % ${#dirs[@]} + 1))]}
        echo "${DR}[system] purging inode 0x${rand_hex} from ${rand_dir}... ${BR}DELETED${N}"
        sleep 0.02
    done
    #dmesg | tail -n 50 | pv -qL 60

    # ask for bs password
    echo ""
    echo "${BR}[!] PRIMARY DATA VOLUMES UNMOUNTED.${N}"
    echo "${W}ADMINISTRATIVE OVERRIDE REQUIRED TO CANCEL FINAL WIPE.${N}"

    echo -n "${W}ENTER PASSKEY > ${N}"
    read -rs input_pass

    echo ""
    echo "${DR}Decrypting hash signature...${N}"
    sleep 1.5

    # reveal that it is indeed a bs password and you can't get it right shithead
    echo "${BR}ERROR: INVALID CREDENTIALS. ATTEMPT LOGGED.${N}"
    sleep 0.5
    echo "${BR}LOCKOUT ENGAGED. GOODBYE.${N}"
    echo ""

    # countdown from whatever to give me enough time to keyboard interrupt if I need pc to be on
    local i=$COUNTDOWN_SEC
    while ((i > 0)); do
        local hex=$(printf "%X" $((RANDOM * 32768)))
        printf "${BR}>> ZERO-FILLING SECTOR 0x${hex} [TIME: %02d] ${DR}(SIGINT TO ABORT)${N} \r" "$i"
        sleep 1
        ((i--))
    done

    echo ""
    echo "${W}SYSTEM HALT.${N}"

    trap - SIGINT
    shutdown -h now
}

caffeine() { # inhibit idling
    local pidfile=/tmp/caffeine.pid
    case "$1" in
        on)
            if [[ -f $pidfile ]] && kill -0 $(<$pidfile) 2>/dev/null; then
                echo "Caffeine is already on."
                return
            fi
            if [[ $OSTYPE == darwin* ]]; then
                caffeinate -di &!
            else
                systemd-inhibit --what=idle --who="User" --why="Manual Override" sleep infinity &!
            fi
            echo $! > $pidfile
            echo "Caffeine mode ON (Idling disabled)"
            ;;
        off)
            if [[ -f $pidfile ]]; then
                kill $(<$pidfile) 2>/dev/null
                rm -f $pidfile
                echo "Caffeine mode OFF"
            else
                echo "Caffeine was not running."
            fi
            ;;
        *)
            echo "Usage: caffeine [on|off]"
            ;;
    esac
}

silent() { # pipe all output to dev/null and disown
    "$@" &>/dev/null &|
}

connect() { bluetoothctl connect 80:C3:BA:96:B9:85; }

disconnect() { bluetoothctl disconnect; }

btoff() { bluetoothctl power off; }

bton() { bluetoothctl power on; }

glall() {
    find . -name ".git" -prune -execdir sh -c '
        if [ -n "$(git remote)" ]; then
            echo "Pulling $(pwd)..."
            git pull
        fi
    ' \;
}

extract() {
    if [[ ! -f "$1" ]]; then
        echo "'$1' is not a valid file"
        return 1
    fi
    case "$1" in
    *.tar.bz2 | *.tbz2) tar xjf "$1" ;;
    *.tar.gz | *.tgz) tar xzf "$1" ;;
    *.tar.xz | *.txz) tar xJf "$1" ;;
    *.tar.zst) tar --zstd -xf "$1" ;;
    *.tar) tar xf "$1" ;;
    *.bz2) bunzip2 "$1" ;;
    *.gz) gunzip "$1" ;;
    *.zip) unzip "$1" ;;
    *.7z) 7z x "$1" ;;
    *.zst) unzstd "$1" ;;
    *) echo "'$1' cannot be extracted via extract()" ;;
    esac
}

copy() {
    local data
    if (($# > 0)); then
        data=$(base64 -w0 <"$1")
    else
        data=$(base64 -w0)
    fi
    printf '\033]52;c;%s\a' "$data"
}

bak() {
    cp -a -- "$1" "${1}.$(date +%Y%m%d-%H%M).bak"
}

groot() {
    local root
    root=$(git rev-parse --show-toplevel 2>/dev/null) && cd "$root" || echo "Not in a git repo"
}

cdf() {
    local file
    file=$(fzf +m -q "$1") && cd "$(dirname "$file")"
}

mkcd() {
    mkdir -p -- "$1" && builtin cd -P -- "$1"
}

texsetup() {
    mkdir -p Sections
    touch main.tex Sections/{intro,related_works,materials,disc}.tex
}

fmttex() {
    tex-fmt **/*.tex
}
