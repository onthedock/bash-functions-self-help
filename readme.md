# Funciones Bash que se autodocumentan

La idea es crear una aplicación en Bash que incorpore un parámetro `--help`.
Al invocar la aplicación (aka *script*), se muestra el contenido de los comentarios que siguen a la declaración de la función.

Este método también debe poder aplicarse a los *subcomandos* del *script*.

## Aplicación de ejemplo

Vamos a desarrollar una aplicación llamada `saludo`, que contenga dos *subcomandos*, `bienvenida` y `despedida`.
Estos subcomandos tendrán sus propios parámetros, como por ejemplo `--nombre`, además del parámetro `--help`.

La aplicación puede usarse tanto desde la línea de comando como desde otros *scripts* (aunque en ese caso, el parámetro `--help` no tiene mucho sentido, IMO).

## Estructura del código

```console
.
├── main.sh
├── readme.md
└── saludo.sh
```

Las funciones relacionadas con la *aplicación* `saludo` se encuentran en `saludo.sh`.

`saludo` puede usarse tanto de manera interactiva como desde un *script* principal, desde el que se *impoorta* mediante `source`.

Para evitar que `saludo $@` se ejecute al *importar* (vía `source`) en otros *scripts*, revisamos si coincide el nombre del *script* (`$0`) con el primer elemento de `${BASH_SOURCE[0]}`:

```console
if [[ "${BASH_SOURCE[0]}" -ef $0 ]]; then
    saludo $@
fi
```

Si no son iguales, significa que `saludo.sh` está siendo importado desde otro *script*.

Sin embargo, si ejecutamos `saludo.sh` en un terminal (de manera interactiva), entonces los dos valores coinciden y se ejecuta la función `saludo`.
