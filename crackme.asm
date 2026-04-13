.model tiny
.code
.286
org 100h

Start:
        xor dx, dx
		mov dl, ds:[80h]
        dec dl

        call save_string

        call find_min

        ;mov ah, 09h
		;mov dx, offset user_parol
		;int 21h

        call compare_passwords

        mov ah, 4ch
		int 21h

compare_passwords proc

        xor si, si
        mov si, -1
        xor bx, bx
        mov bx, 1
        xor al, al

        continue:
        inc si
        inc al
        cmp al, dl
        ja exit

        xor bx, bx
        mov cl, ds:[user_parol + si]
        add cl, 1
        cmp cl, ds:[ref_password + si]
        je continue
        inc bx
        jne exit

        exit:

        ;cmp al, 9 ref_password len
        ;jb incorrect_password

        cmp bx, 0
        je correct_password
        jne incorrect_password

        correct_password:
        mov ah, 09h
		mov dx, offset correct_password_message
		int 21h
        jmp func_end

        incorrect_password:
        mov ah, 09h
		mov dx, offset incorrect_password_message
		int 21h

        func_end:

        ret
        endp



;dl - len of command string
save_string proc
        xor ax, ax
        xor si, si

        start_cycle:
        cmp al, dl
        je not_save_in_buffer

        mov cl, ds:[82h+si]
        mov ds:[user_parol + si], cl

        inc al
        inc si
        jmp start_cycle

        not_save_in_buffer:
        mov ds:[user_parol + si], 0Dh ;0Dh

        ret
        endp

find_min proc
        cmp dl, 9

        jb exit_from_func

        mov dl, 9

        exit_from_func:

        ret
        endp

user_parol db 20 dup (?)
ref_password db 'qbspm2345'


incorrect_password_message db 'access denied$'
correct_password_message db 'access granted$'

end Start
