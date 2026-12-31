#!/bin/bash

set -u

# Regular Colors
Black='\e[0;30m'        # Black
Red='\e[0;31m'          # Red
Green='\e[0;32m'        # Green
Yellow='\e[0;33m'       # Yellow
Blue='\e[0;34m'         # Blue
Cyan='\e[0;36m'         # Cyan
White='\e[0;37m'        # White

# Bold
BRed='\e[1;31m'         # Red
BGreen='\e[1;32m'       # Green
BYellow='\e[1;33m'      # Yellow
BPurple='\e[1;35m'      # Purple
BCyan='\e[1;36m'        # Cyan
Reset='\e[0m'

browser_ids=(chromium firefox opera mullvad-browser brave vivaldi librewolf chrome)
browser_names=(Chromium Firefox Opera "Mullvad Browser" Brave Vivaldi LibreWolf "Google Chrome")
legacy_browsers='^(chromium|firefox|opera|mullvad-browser)$'
browser_label=io.github.hhammouch.online-browser
http_port=3000
choice=

fail() {
    printf '%s\n' "$*" >&2
    exit 1
}

show_preview() {
    if [[ -n ${WEB_HOST:-} ]]; then
        printf 'Open Web Preview and choose port %s.\n' "$http_port"
    else
        printf 'Open https://127.0.0.1:%s/\n' "$https_port"
    fi
}

print_animated() {
    local line
    for line in "$@"; do
        printf '%b\n' "$line"
        sleep 0.1
    done
}

show_banner() {
    printf '\033c'
    print_animated \
        '' \
        "${Cyan}    +${Yellow}--------------------------------------------------------------------------------------------------------------------------${Cyan}+" \
        "${Yellow}     |                                                                                                                        |" \
        "     |${Green}     ██████╗ ███╗   ██╗██╗     ██╗███╗   ██╗███████╗    ${Red}██████${Black}╗${Red} ██████${Black}╗${Red}  ██████${Black}╗${Red} ██${Black}╗${Red}    ██${Black}╗${Red}███████${Black}╗${Red}███████${Black}╗${Red}██████${Black}╗  ${Yellow}    |" \
        "     |${Green}    ██╔═══██╗████╗  ██║██║     ██║████╗  ██║██╔════╝    ${Red}██${Black}╔══${Red}██${Black}╗${Red}██${Black}╔══${Red}██${Black}╗${Red}██${Black}╔═══${Red}██${Black}╗${Red}██${Black}║${Red}    ██${Black}║${Red}██${Black}╔════╝${Red}██${Black}╔════╝${Red}██${Black}╔══${Red}██${Black}╗${Red}    ${Yellow} |" \
        "     |${Green}    ██║   ██║██╔██╗ ██║██║     ██║██╔██╗ ██║█████╗      ${Red}██████${Black}╔╝${Red}██████${Black}╔╝${Red}██${Black}║   ${Red}██${Black}║${Red}██${Black}║ ${Red}█${Black}╗ ${Red}██${Black}║${Red}███████${Black}╗${Red}█████${Black}╗  ${Red}██████${Black}╔╝    ${Yellow} |" \
        "     |${BGreen}    ██║   ██║██║╚██╗██║██║     ██║██║╚██╗██║██╔══╝      ${BRed}██${Black}╔══${BRed}██${Black}╗${BRed}██${Black}╔══${BRed}██${Black}╗${BRed}██${Black}║   ${Red}██${Black}║${BRed}██${Black}║${BRed}███${Black}╗${BRed}██${Black}║╚════${BRed}██${Black}║${BRed}██${Black}╔══╝  ${BRed}██${Black}╔══${BRed}██${Black}╗    ${Yellow} |" \
        "     |${BGreen}    ╚██████╔╝██║ ╚████║███████╗██║██║ ╚████║███████╗    ${BRed}██████${Black}╔╝${BRed}██${Black}║${BRed}  ██${Black}║╚${BRed}██████${Black}╔╝╚${BRed}███${Black}╔${BRed}███${Black}╔╝${BRed}███████${Black}║${BRed}███████${Black}╗${BRed}██${Black}║  ${BRed}██${Black}║    ${Yellow} |" \
        "     |${Green}     ╚═════╝ ╚═╝  ╚═══╝╚══════╝╚═╝╚═╝  ╚═══╝╚══════╝    ${Black}╚═════╝ ╚═╝  ╚═╝ ╚═════╝  ╚══╝╚══╝ ╚══════╝╚══════╝╚═╝  ╚═╝ ${Yellow}    |" \
        "     |                                                                                                               ${BCyan} BETA${Yellow}    |" \
        "     |                                                                                                                        |" \
        "${Cyan}    +${Yellow}--------------------------------------------------------------------------------------------------------------------------${Cyan}+${Yellow}" \
        "                                     |${BRed} Online Browser ${BYellow}by${BGreen} Hamza Hammouch${Cyan} powerd by${BPurple} linuxserver${Yellow} |" \
        "                                     ${Cyan}+${Yellow}--------------------------------------------------------${Cyan}+"
}

show_menu() {
    local index
    local divider="${Yellow}     +${White}-------------------------------------------------------------------${Yellow}+"

    if [[ -t 1 ]]; then
        show_banner
    fi
    printf '%b\n' "$divider" "${White}     | ${Yellow} ID ${White} |                   ${BPurple}   Browser Name                       ${White}   |" "$divider"
    for index in "${!browser_names[@]}"; do
        printf '%b     | %b[%b%02d%b]%b |%b %-59s%b|\n' \
            "$White" "$Red" "$Yellow" "$((index + 1))" "$Red" "$White" \
            "$Green" "Install ${browser_names[index]}" "$White"
    done
    printf '%b\n\n' "$divider"
    printf '%b' "${White}    ${Red} [${Cyan}!${Red}]${White} Type the${BRed} ID${White} of your choice: ${Reset}"
}

show_success() {
    local message=$1
    if [[ -t 1 ]]; then
        printf '\033[2J\033[H'
        print_animated \
            '' \
            "${White}    ${Red} [${Green} ✔ ${Red}]${White} $message ( •̀ ω •́ )✧" \
            '' \
            '' \
            "    ${Red} ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀${Blue}⢀⣠⣴⣾⣿⣿⣿⣶⣄⡀⠀" \
            "    ${Red} ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀${Blue}⣀⣤⣾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⡄" \
            "    ${Red} ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀${Blue}⢀⣠⣴⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷" \
            "    ${Red} ⠀⠀⠀⠀⠀⠀⠀⠀⠀⣀⡤${Blue}⠾⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡟⠉⠙⣿⣿⡿" \
            "    ${Red} ⠀⠀⠀⠀⠀⢀⣠⠶⠛⠁⠀⠀${Blue}⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣧⣄⣠⣿⡿⠁" \
            "    ${Red} ⠀⠀⣀⡤⠞⠉⠀⠀⠀⠀⠀⠀${Blue}⠸⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡿⠟⠋⠀⠀" \
            "    ${Red} ⢀⡾⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀${Blue}⠙⢿⣿⣿⣿⣿⣿⣿⣿⠿⠛⠉⠀⠀⠀⠀⠀" \
            "    ${Red} ⣾⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣠⣤⡀${Blue}⠙⢿⣿⡿⠟⠋⠀⠀⠀⠀⠀⠀⠀⠀⠀" \
            "    ${Red} ⣿⠀⠀⠀⠀⠀⠀⠀⣠⣴⣾⡿⠟⢋⣤⠶⠛⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀" \
            "    ${Red} ⠘⣧⡀⠀⢰⣿⣶⣿⠿⠛⣩⡴⠞⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀" \
            "    ${Red} ⠀⠈⠛⠦⣤⣤⣤⡤⠖⠋⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀"
        printf '%b\n' "$Reset"
    else
        printf '%s\n' "$message"
    fi
    show_preview
}

while (( $# > 0 )); do
    case "$1" in
        -h|--help)
            printf 'Usage: bash %s [BROWSER] [--port PORT]\n' "${0##*/}"
            printf 'Browsers: %s\n' "${browser_ids[*]}"
            printf 'The menu defaults to HTTP port 3000. HTTPS uses the next port.\n'
            exit 0
            ;;
        --port)
            [[ ${2:-} =~ ^[0-9]{1,5}$ ]] || fail 'Enter a port from 1 through 65534.'
            http_port=$((10#$2))
            (( http_port >= 1 && http_port <= 65534 )) || fail 'Enter a port from 1 through 65534.'
            shift
            ;;
        -*)
            fail "Unknown option: $1. Use --help to see the available options."
            ;;
        *)
            [[ -z $choice && -n $1 ]] || fail 'Choose one browser at a time.'
            choice=$1
            ;;
    esac
    shift
done

if [[ -z $choice ]]; then
    show_menu
    read -r choice || fail 'No browser selected.'
fi

browser=
for index in "${!browser_ids[@]}"; do
    number=$((index + 1))
    if [[ $choice == "$number" || $choice == "0$number" || $choice == "${browser_ids[index]}" ]]; then
        browser=${browser_ids[index]}
        browser_name=${browser_names[index]}
        break
    fi
done
[[ -n $browser ]] || fail "Choose a browser from 1 to ${#browser_ids[@]}."

command -v docker >/dev/null || fail 'Docker is required. Install and start Docker, then run the script again.'

https_port=$((http_port + 1))
container_name=online-browser-$browser-$http_port
container_list=$(docker container ls --all --no-trunc --format '{{.ID}} {{.Names}}') ||
    fail 'Cannot connect to Docker. Make sure Docker is running and you have access.'

target_id=
active_id=
active_name=
container_format='{{.State.Running}}|{{index .Config.Labels "io.github.hhammouch.online-browser"}}|{{.Config.Image}}|'
container_format+='{{range .Mounts}}{{if eq .Destination "/config"}}{{.Source}}{{end}}{{end}}|'
container_format+='{{range index .HostConfig.PortBindings "3000/tcp"}}{{.HostPort}},{{end}}|'
container_format+='{{range index .HostConfig.PortBindings "3001/tcp"}}{{.HostPort}},{{end}}'

while read -r existing_id existing_name; do
    if [[ $existing_name != online-browser-*-"$http_port" ]] &&
        ! [[ $http_port == 3000 && $existing_name =~ $legacy_browsers ]]; then
        continue
    fi

    details=$(docker container inspect --format "$container_format" "$existing_id") ||
        fail 'Could not check the existing browser containers. Run the script again.'
    IFS='|' read -r running owner existing_image config_mount http_bindings https_bindings <<< "$details"

    # The original installer used the browser name and a root-level /config bind mount.
    if [[ $existing_name =~ $legacy_browsers && $existing_image == "ghcr.io/linuxserver/$existing_name:latest" &&
        $config_mount == "/$existing_name" ]]; then
        owner=$existing_name
    elif [[ -z $owner || $existing_name != "online-browser-$owner-$http_port" ]]; then
        owner=
    fi

    if [[ -z $owner || $http_bindings != "$http_port," || $https_bindings != "$https_port," ]]; then
        [[ $existing_name != "$container_name" ]] || fail "Docker container name $container_name is already in use."
        continue
    fi

    if [[ $owner == "$browser" ]]; then
        if [[ $running == true ]]; then
            show_success "$browser_name is already running."
            exit 0
        fi
        if [[ -z $target_id || $existing_name == "$container_name" ]]; then
            target_id=$existing_id
        fi
    elif [[ $running == true ]]; then
        active_id=$existing_id
        active_name=$owner
        for index in "${!browser_ids[@]}"; do
            if [[ ${browser_ids[index]} == "$owner" ]]; then
                active_name=${browser_names[index]}
                break
            fi
        done
    fi
done <<< "$container_list"

if [[ -n $active_id ]]; then
    printf '%s is open on port %s. Switch to %s? [y/N] ' "$active_name" "$http_port" "$browser_name"
    if ! IFS= read -r confirm || [[ $confirm != [Yy] && $confirm != [Yy][Ee][Ss] ]]; then
        printf '%s is still running.\n' "$active_name"
        show_preview
        exit 0
    fi
fi

if [[ -z $target_id ]]; then
    config_source=$container_name
    if [[ $http_port == 3000 && $browser =~ $legacy_browsers && -d /$browser ]]; then
        config_source=/$browser
    fi

    printf 'Preparing %s. The first download can take a few minutes.\n' "$browser_name"
    target_id=$(docker container create \
        --name "$container_name" \
        --label "$browser_label=$browser" \
        -e PUID=1000 \
        -e PGID=1000 \
        -e TZ=Etc/UTC \
        -p "127.0.0.1:$http_port:3000" \
        -p "127.0.0.1:$https_port:3001" \
        -v "$config_source:/config" \
        --shm-size=1gb \
        --restart unless-stopped \
        "lscr.io/linuxserver/$browser:latest") ||
        fail "Could not prepare $browser_name."
fi

if [[ -n $active_id ]]; then
    # Restore the original browser if anything fails after the switch begins.
    restore_browser() {
        if docker container start "$active_id" >/dev/null; then
            printf '%s was restarted.\n' "$active_name" >&2
        else
            printf 'Could not restart %s. Run the installer again to start it.\n' "$active_name" >&2
        fi
    }
    trap restore_browser EXIT
    trap 'exit 130' INT
    trap 'exit 143' TERM
    docker container stop "$active_id" >/dev/null || fail "Could not stop $active_name."
fi

docker container start "$target_id" >/dev/null ||
    fail "Could not start $browser_name. If a port is in use, close the app using it or choose another with --port."
running=$(docker container inspect --format '{{.State.Running}}' "$target_id") ||
    fail "Could not check whether $browser_name started."
[[ $running == true ]] || fail "$browser_name stopped during startup. See the details with docker logs $target_id."
trap - EXIT INT TERM

show_success "$browser_name started. Give it a moment to load."
