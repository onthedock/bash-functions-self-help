#!/usr/bin/env bash

saludo() {
    # saludo es una aplicación que permite imprimir
    # un saludo de bienvenida o de despedida
    # 
    # Comandos:
    # - bienvenida
    # - despedida
    saludo_args $@
}

bienvenida() {
    # Muestra el mensaje de bienvenida: 'Hello World!'
    # Parametros:
    #  -n | --name <string> (default value: "World")
    # Si se especifica --name, el mensaje incluye '$name': 'Hello $name!'
    local name
    bienvenida_args $@
    name=${name:-World}
    echo "Hello $name! ($env_char)"
}

despedida() {
    # despedia despide al mundo
    echo "Bye World!"
}

print-help() {
    local func_name realpath line_func help_start help_line
    func_name=$1
    # Get absolute path for calling function's file
    realpath=$(realpath ${BASH_SOURCE[0]})
    [[ $func_name == "main" ]] && realpath=$(realpath ${BASH_SOURCE[2]})
    # Get function's definition line number
    line_func=$(grep -n "${func_name}()" $realpath | cut -d ':' -f1)
    # echo "line_func=$line_func"

    help_start=$((line_func+1))

    read -a docstring <<< $(tail -n +$help_start $realpath | sed -e 's/^\s/+/g' | grep -n '#'| cut -d ':' -f1 | xargs echo)
    # echo "DEBUG ${docstring[*]}, help = ${docstring[0]}"
    help_line=${docstring[0]}
    # echo "help_line=$help_line"
    # echo "comments=${comments[*]}"
    for match in ${docstring[@]:1}; do
        if [[ $match != $((help_line+1)) ]]; then
            help_ends=$help_line
            break
        fi
        help_line=$match
    done

    # [[ $func_name == "main" ]] && display_name=$APPNAME
    echo "Help for '${func_name}':"
    tail -n +$((line_func+docstring[0])) $realpath | head -n $((help_ends-docstring[0]+1)) | sed -e 's/#//' ## Usando `docstring[0]` eliminamos posibles líneas en blanco antes del bloque de documentación
}

bienvenida_args() {
   local arg
    while [[ $# -gt 0 ]]; do
        arg=$1
        case $arg in
            -h | --help)
                print-help ${FUNCNAME[1]}
                exit 0
            ;;
            -n | --name)
                val=${2:?cannot be empty)}
                name=$val
                shift 2
            ;;
            *)
                echo >&2 "parametro desconocido '$arg'"
                shift
            ;;
        esac
    done  
}

saludo_args() {
    # saludo_args solo puede tener subcomandos o --help
    local arg cmd
    if [[ $# -eq 0 ]]; then
        echo "No subcommand provided."
        echo "Try to run '$0 --help'"
        exit 0
     fi

    cmd=$1
    shift
    case $cmd in
        -h | --help)
            print-help ${FUNCNAME[1]}
            shift
        ;;
        'bienvenida')
            bienvenida $@
        ;;
        'despedida')
            despedida $@
        ;;
        *)
            echo "error: unrecognized argument '$cmd'"
            exit 1
        ;;
    esac
}

# This is not the help you are looking for
# APPNAME='saludo'
# main $@

if [[ "${BASH_SOURCE[0]}" -ef $0 ]]; then # https://unix.stackexchange.com/a/424495
    saludo $@
fi