# Nmag

Ferramenta de terminal para levantar informações de redes locais: dispositivos ativos, portas, serviços, versões, sistema operacional provável, dados da rede Wi-Fi conectada e relatórios. Versão beta 2.4.

## Requisitos

- Linux com Python 3.8 ou superior. Não usa bibliotecas externas.
- iproute2 (comando `ip`) e iputils (comando `ping`), presentes na maioria das distribuições.
- nmap, recomendado. Sem ele, a ferramenta usa a varredura nativa, que faz bem menos. No CachyOS ou Arch: `sudo pacman -S nmap`.
- Para a lista de redes Wi-Fi: NetworkManager (`nmcli`), iwd (`iwctl`) ou `iw`.
- Para detecção de SO e varredura SYN: sudo, usado somente quando você autorizar.

## Instalação

    unzip nmag-v2.4.zip
    cd nmag-v2.4
    bash install.sh

O comando é `nmag`.
No fish, se o install.sh pedir: `fish_add_path ~/.local/bin`.

## Uso

    nmag

Opções do menu:

- 1: descoberta de dispositivos, como `nmap -sn`. Pede autorização.
- 2: detalhe de um host, com portas, serviços, versões e SO, como `nmap -sV -O`. Pede autorização.
- 3: conexão atual: interface, IP, gateway, DNS, DHCP, latência e, em Wi-Fi, a rede associada.
- 4: redes Wi-Fi visíveis, com nova varredura. Tenta nessa ordem: nmcli, iwd e iw. Se nenhum responder, mostra o motivo de cada tentativa.
- 5: relatório em `~/nmag-relatorios/`, com o XML do nmap de cada host. Pede autorização.
- 6: troca o alvo: CIDR (`192.168.1.0/24`), IP, intervalo (`192.168.1.10-50`) ou nome de host, até 1024 endereços.
- 7: ficha completa da rede conectada: Wi-Fi, IP, roteador e dispositivos. Pede autorização.

Se a sua rede for maior que /22, a faixa padrão vira o /24 do seu IP e a ferramenta avisa.

Outros comandos:

    nmag --logo
    nmag --ajuda

## Privilégios

Detecção de SO, varredura SYN e algumas varreduras de Wi-Fi exigem root. Quando precisar, a ferramenta pergunta se pode usar sudo. Sem root, o nmap só enxerga o MAC de quem já está no cache ARP, e a ferramenta avisa disso.

## Uso responsável

Use somente em redes que você administra ou em que tem autorização expressa. Antes de qualquer varredura que envia pacotes aos dispositivos, a ferramenta pede essa confirmação. Só varre faixas privadas (10.x, 172.16-31.x, 192.168.x e 100.64/10).

Não tenta invadir redes, não quebra senhas e não se conecta a redes. Não coleta nem exibe senhas de Wi-Fi. Não usa scripts de exploração do nmap. Acessar redes ou dispositivos sem autorização pode ser crime.

## Remoção

    rm ~/.local/bin/nmag

Se você instalou versões antigas com outros nomes, remova também: `rm ~/.local/bin/pingomago ~/.local/bin/pingoscopio`.
