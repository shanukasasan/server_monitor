#!/bin/bash

server=("sasan1@192.168.56.103" "sasan2@192.168.56.102")

log_file="$HOME/server-monitor/logs/central_monitor.log"


check_server(){
	local target_host="$1"
	local exit_code
	echo "====== Checking Server ====== "
	ssh -o ConnectTimeout=5 "$target_host" "bash ~/server-monitor/scripts/system_info.sh"


	exit_code=$?
	case "$exit_code" in
		0)
		   echo "[HEALTHY] $target_host"
		   ;;
		1)
		   echo "[UNHEALTHY] $target_host"
		   ;;

		255)
		   echo "[UNREACHABLE] $target_host"
		   ;;

		*)
		   echo "[ERROR] Monitoring execution failed on $target_host (exit code: $exit_code)"
		   ;;
	esac
echo

}

mkdir -p "$(dirname "$log_file")"

{
	echo "====== MONITORING STARTED ======"
	echo "Date: $(date '+%Y-%m-%d %H:%M:%S')"
	echo

	for host in "${server[@]}"; do
		check_server "$host"
	done

	echo "COMPLETED"
	echo
} 2>&1 | tee -a "$log_file"
