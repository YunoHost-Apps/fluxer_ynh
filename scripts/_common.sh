#!/bin/bash

#=================================================
# COMMON VARIABLES AND CUSTOM HELPERS
#=================================================

fluxer_detect_psql_port() {
    psql_port=$(sudo --user=postgres psql --tuples-only --no-align -c "SHOW port;" 2>/dev/null | tr -d '[:space:]' || true)
    if [[ ! "$psql_port" =~ ^[0-9]+$ ]]; then
        psql_port=5432
    fi
}

fluxer_check_internal_ports() {
    local internal_ports=(14222 17700 17880 18080 18081 18082 18083 18084 18085 18090 18091 18092 18093 18094)
    local busy_ports=()
    local p

    for p in "${internal_ports[@]}"; do
        if [[ -n "$(ss -H -ltn "sport = :$p")" ]]; then
            busy_ports+=("$p")
        fi
    done

    if (( ${#busy_ports[@]} > 0 )); then
        ynh_die "Fluxer requires the following internal localhost TCP port(s), which are already in use: ${busy_ports[*]}"
    fi
}
