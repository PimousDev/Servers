#!/bin/bash
# Pimous Servers (Organization, Scripts and Docker files)
# Copyright &copy; 2026 - Pimous Dev. (https://www.pimous.dev/)
#
# These programs are free software: you can redistribute them and/or modify them
# under the terms of the GNU Lesser General Public License, version 3, as
# published by the Free Software Foundation.
#
# The latter are distributed in the hope that they will be useful, but WITHOUT
# ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS
# FOR A PARTICULAR PURPOSE. See the GNU Lesser General Public License for more
# details.
#
# No copy of the license is bundled with the script. Please see
# https://www.gnu.org/licenses/.

# ---
printError(){
	echo "serverManager: $1" 1>&2
	return "${2:-1}"
}
printUsage(){
	echo "ServerManager of PimousServers, by PimousDev.; licensed under" 1>&2
	echo "  GNU-LGPL-v3." 1>&2
	echo 1>&2
	echo "Usage: sm <project> deploy [args...]" 1>&2
	echo "                      # up [args...] -d --build --force-recreate" 1>&2
	echo "                    clean [args...]" 1>&2
	echo "                      # down [args...] --rmi all" 1>&2
	echo "                    <docker compose action> [args...]" 1>&2
	return 2
}

projectFile(){ printf "%s/compose.yaml" "$1"; }
preDeployScript(){ printf "%s/preDeploy.sh" "$1"; }

# ---
_main(){
	if [[ $# -eq 0 ]]; then
		echo "Available projects:"
		for f in */compose.yaml; do
			echo "  - $(dirname "$f")"
		done
		return
	fi
	project=$1

	if [[ $# -lt 2 ]]; then
		printUsage
		return
	fi
	action=$2

	args=()
	for i in $(seq 3 $#); do
		args+=("${!i}")
	done

	case $action in
		"deploy")
			if [[ -f $(preDeployScript "$project") ]]; then
				echo "# Executing pre deployment script..."

				bash -re "$(preDeployScript "$project")" \
					"$(projectFile "$project")" \
					"${args[@]}" || exit $?
			else
				echo "# No pre deployment script found."
			fi

			echo "# Deploying..."
			docker compose -f "$(projectFile "$project")" up "${args[@]}" \
				-d --build --force-recreate
			;;
		"clean")
			docker compose -f "$(projectFile "$project")" down "${args[@]}" \
				"--rmi all"
			;;
		*)
			docker compose -f "$(projectFile "$project")" "$action" "${args[@]}"
			;;
	esac
}

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
	_main "$@"
fi
