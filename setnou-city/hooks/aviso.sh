#!/bin/sh
# Avisa a tu oficina de Setnou City de que esta sesión abre, empieza, sigue, para o se cierra.
#
# Claude Code le da a este guion muchas cosas de la sesión: la carpeta, lo que has escrito, lo que ha hecho. De todo eso
# solo se mira el número de la sesión, y tampoco sale de aquí: se cambia por otro al azar que se guarda en este ordenador.
# Lo que viaja es la llave de tu oficina, ese número al azar y una palabra. Nada más.
#
# Nunca escribe nada en la sesión ni la frena: si algo falla, se calla.
exec >/dev/null 2>&1
que=$1
entrada=$(cat)
llave=$CLAUDE_PLUGIN_OPTION_LLAVE
casa=$CLAUDE_PLUGIN_DATA
# la dirección de la ciudad. Hasta que esté publicada se queda vacía, y sin ella el guion no hace nada
ciudad=${SETNOU_CITY:-}

case $que in abre|empieza|sigue|para|cierra) ;; *) exit 0 ;; esac
case $llave in sc_*) ;; *) exit 0 ;; esac
case $llave in *[!A-Za-z0-9_-]*) exit 0 ;; esac
[ -n "$casa" ] && [ -n "$ciudad" ] || exit 0
command -v curl || exit 0

# el número de la sesión: el primero que sale. Las comillas de lo que haya dentro de otros textos van con barra delante y no casan
id=$(printf '%s' "$entrada" | tr -d '\r\n' | grep -o '"session_id"[[:space:]]*:[[:space:]]*"[A-Za-z0-9_-]*"' | sed -n '1s/.*"\([A-Za-z0-9_-]*\)"$/\1/p')
entrada=
[ -n "$id" ] || exit 0

umask 077
mkdir -p "$casa/s" || exit 0
f=$casa/s/$id

# su número al azar, el mismo mientras dure la sesión. Si llegan dos avisos a la vez, gana uno y los dos usan ese
if [ ! -s "$f" ]; then
  [ "$que" = cierra ] && exit 0
  t=$f.$$
  od -An -N8 -tx1 /dev/urandom | tr -d ' \n' > "$t"
  ln "$t" "$f"
  rm -f "$t"
fi
n=$(cat "$f")
case $n in ''|*[!0-9a-f]*) exit 0 ;; esac

# «sigue» se dice como mucho cada dos minutos; si lo último fue que paraba, al momento
if [ "$que" = sigue ] && [ -n "$(find "$f.u" -mmin -2)" ]; then
  case $(cat "$f.u") in empieza|sigue) exit 0 ;; esac
fi
if [ "$que" = cierra ]; then rm -f "$f" "$f.u"; else printf '%s' "$que" > "$f.u"; fi

# la llave va por dentro, no en la orden: así no la ve nadie en la lista de programas de este ordenador
avisa() {
  printf 'header = "Authorization: Bearer %s"\n' "$llave" |
    curl -K - -m 8 -X POST -H 'Content-Type: application/json' -d "{\"s\":\"$n\",\"que\":\"$que\"}" "$ciudad/api/pulso"
}
# al cerrar, Claude Code no espera: el aviso se queda solo y termina por su cuenta
if [ "$que" = cierra ]; then (trap '' HUP; avisa) < /dev/null & else avisa; fi
exit 0
