org 0x7C00

jmp start

buf times 8 db 0

start:
    mov ax,3
    int 0x10

    mov si, boot
    call print

main:
    mov si, prompt
    call print

    mov di, buf
    call input

    cmp byte [buf], 'h'
    je help

    cmp byte [buf], 'd'
    je dir

    cmp byte [buf], 't'
    je type

    cmp byte [buf], 'p'
    je pug

    cmp byte [buf], 'g'
    je gfx

    cmp byte [buf], 'c'
    je clear

    mov si, bad
    call print
    jmp main

help:
    mov si, helps
    call print
    jmp main

dir:
    mov si, files
    call print
    jmp main

type:
    mov si, text
    call print
    jmp main

pug:
    mov si, woof
    call print
    jmp main

gfx:
    mov si, gfxmsg
    call print

    mov cx, 200

gloop:
    mov ah,0x0E
    mov al,'#'
    int 0x10

    mov al,' '
    int 0x10

    loop gloop

    jmp main

clear:
    mov ax,3
    int 0x10
    jmp main

; ---------------- INPUT ----------------

input:
.i:
    mov ah,0
    int 0x16

    cmp al,13
    je .done

    stosb

    mov ah,0x0E
    int 0x10
    jmp .i

.done:
    mov al,0
    stosb

    mov al,13
    int 0x10
    mov al,10
    int 0x10
    ret

; ---------------- PRINT ----------------

print:
    mov ah,0x0E
.p:
    lodsb
    or al,al
    jz .q
    int 0x10
    jmp .p
.q:
    ret

; ---------------- STRINGS ----------------

boot db "PugOS",13,10,0
prompt db "p> ",0

helps db 13,10,"h d t p g c",13,10,0
files db 13,10,"DOG.TXT",13,10,"README.TXT",13,10,0
text db 13,10,"pugs rule",13,10,0
woof db 13,10,"*woof*",13,10,0
gfxmsg db 13,10,"PIXEL MODE",13,10,0
bad db 13,10,"?",13,10,0

times 510-($-$$) db 0
dw 0xAA55
