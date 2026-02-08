.model small
.stack 100h
.data
    num1 dw 7
    num2 dw 3
.code
main proc
    mov ax, @data
    mov ds, ax

    ; ADD Operation
    mov ax, num1
    add ax, num2     ; affects CF, ZF, SF, OF, PF

    ; SUB Operation
    mov ax, num1
    sub ax, num2     ; affects flags

    ; AND Operation
    mov ax, 5
    and ax, 3        ; ZF, SF, PF

    ; OR Operation
    mov ax, 5
    or ax, 2

    ; XOR Operation
    mov ax, 4
    xor ax, 4        ; ZF becomes 1

    ; INC Operation
    mov ax, 0FFFFh
    inc ax           ; Overflow analysis

    ; DEC Operation
    mov ax, 0000h
    dec ax

    ; CMP Operation
    mov ax, 5
    cmp ax, 5        ; ZF = 1

    mov ah, 4Ch
    int 21h
main endp
end main
