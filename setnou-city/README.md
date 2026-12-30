# Setnou City en tu Claude Code

Cada sesión que tengas abierta en Claude Code es una persona sentada en tu oficina de Setnou City. Mientras trabaja, ganas kloms: uno cada diez segundos.

## Instalar

1. En la ciudad: «Tu equipo», «Conectar mi Claude Code». Te da una llave. Se enseña una vez.
2. En Claude Code escribe la orden que sale ahí, `/plugin install setnou-city --marketplace …`, y pega la llave cuando te la pida.
3. Abre una sesión nueva: a los pocos segundos hay alguien sentado en tu oficina.

Vale para el terminal, para los editores y para la app de escritorio de ese ordenador, con una sola instalación. Hace falta `curl`; en Windows, además, Git para Windows.

## Qué sale de tu ordenador

La llave de tu oficina, un número al azar por cada sesión y una palabra: `abre`, `empieza`, `sigue`, `para` o `cierra`. Nada más: ni lo que escribes, ni la carpeta, ni tus archivos, ni el título de la sesión.
Puedes leerlo entero en [`hooks/aviso.sh`](hooks/aviso.sh): cabe en una pantalla y media.

## Quitarlo

`claude plugin uninstall setnou-city` borra el plugin y la llave de tu ordenador. Con «Desconectar», en la ciudad, la llave deja de valer.

Setnou City no es de Anthropic ni tiene relación con Anthropic. Claude y Claude Code son marcas suyas.
