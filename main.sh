#!/usr/bin/env bash

source saludo.sh

main_args() {
   local arg
    while [[ $# -gt 0 ]]; do
        arg=$1
        case $arg in
            -h | --help)
                print-help ${FUNCNAME[1]}
                exit 0
            ;;
            -e | --env)
                env_char=$2
                shift 2
            ;;
            *)
                echo "error: unknown command '$arg'"
                exit 1
        esac
    done  
}

main() {
    # Is the entrypoint to the script.
    # 'main' is not meant to be run in interactive mode,
    # but executed by the CI/CD system.
    main_args $@
}

# ---MAIN---
main $@

saludo bienvenida --name Xavi
saludo despedida
saludo bienvenida 
