#!/usr/bin/env bash
# Instala o Nmag em ~/.local/bin. Não precisa de root.
set -eu

ORIGEM="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DESTINO="${HOME}/.local/bin"

if ! command -v python3 >/dev/null 2>&1; then
    echo "Python 3 não encontrado. Instale o python3 e rode o install.sh de novo."
    exit 1
fi

if [ ! -f "${ORIGEM}/nmag" ]; then
    echo "Arquivo 'nmag' não encontrado em ${ORIGEM}."
    exit 1
fi

mkdir -p "${DESTINO}"
install -m 755 "${ORIGEM}/nmag" "${DESTINO}/nmag"
echo "Instalado em: ${DESTINO}/nmag"

case ":${PATH}:" in
    *":${DESTINO}:"*)
        echo "Pronto. Digite: nmag"
        ;;
    *)
        echo "Falta incluir ${DESTINO} no PATH. Use o comando do seu shell:"
        echo "  fish:  fish_add_path ~/.local/bin"
        echo "  bash:  export PATH=\"\$HOME/.local/bin:\$PATH\""
        echo "Depois, digite: nmag"
        ;;
esac

if ! command -v nmap >/dev/null 2>&1; then
    echo "Recomendado: instale o nmap para o modo completo (CachyOS/Arch: sudo pacman -S nmap)."
fi
if ! command -v nmcli >/dev/null 2>&1 && ! command -v iwctl >/dev/null 2>&1 && ! command -v iw >/dev/null 2>&1; then
    echo "Aviso: sem nmcli, iwctl nem iw, a lista de redes Wi-Fi não funciona."
fi
