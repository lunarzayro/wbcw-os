# WBCW OS — fase 1: base + branding + installer

Contiene: logo ufficiale (assets/), generatore branding (tools/make-branding.py), configurazione live-build
per Ubuntu 24.04 + KDE Plasma + Chrome + Wine + Calamares, temi Plymouth e GRUB, branding e sequenza Calamares.

Build: su Ubuntu 24.04 con Internet, `./build/build.sh` -> ISO in build/. Poi test in VirtualBox (EFI attivo).

Stato: NON testato (scritto senza poter eseguire la build). Aspettati correzioni al primo giro.
Prossime fasi: tema Plasma viola/nero con taskbar centrata, WBCW Settings, associazione EXE -> Bottles/Wine,
profili LIGHT/NORMAL, update manager, moduli Calamares personalizzati.
Il logo nello splash del firmware UEFI dipende dal produttore del PC e non è controllabile dal sistema.
