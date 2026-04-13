.8086

seg_A     segment byte 'CODE'
		assume cs:seg_A
		org    0100h


start:
		mov	ah, 9
		mov	dx, 0133h                           ;privet stroka
		int	021h

        mov	di, 016Fh                           ;buffer of password
        call	sub_0_289                       ;scan

        mov	di, 016Fh                           ;buffer of password
        call	sub_0_29E                       ;proverka
        cmp	byte ptr ds:026Eh, 1
		jz	loc_0_127                           ;access

        call	sub_0_2B7                       ;error message
		mov	ah, 9
		mov	dx, 0155h
		int	021h

        jmp	loc_0_12E

        loc_0_127:                              ;access
		mov	ah, 9
		mov	dx, 0144h
		int	021h

        loc_0_12E:                              ;break
		mov	ax, 04C00h
		int	021h
;---------------------------------------------------------
                 db 045h ; ?? 'E'
                 db 06Eh ; ?? 'n'
                 db 074h ; ?? 't'
                 db 065h ; ?? 'e'
                 db 072h ; ?? 'r'
                 db 020h ; ?? ' '
                 db 070h ; ?? 'p'
                 db 061h ; ?? 'a'
                 db 073h ; ?? 's'
                 db 073h ; ?? 's'
                 db 077h ; ?? 'w'
                 db 06Fh ; ?? 'o'
                 db 072h ; ?? 'r'
                 db 064h ; ?? 'd'
                 db 03Ah ; ?? ':'
                 db 020h ; ?? ' '
                 db 024h ; ?? '$'
                 db 041h ; ?? 'A'
                 db 063h ; ?? 'c'
                 db 063h ; ?? 'c'
                 db 065h ; ?? 'e'
                 db 073h ; ?? 's'
                 db 073h ; ?? 's'
                 db 020h ; ?? ' '
                 db 067h ; ?? 'g'
                 db 072h ; ?? 'r'
                 db 061h ; ?? 'a'
                 db 06Eh ; ?? 'n'
                 db 074h ; ?? 't'
                 db 065h ; ?? 'e'
                 db 064h ; ?? 'd'
                 db 00Dh ; ?? '.'
                 db 00Ah ; ?? '.'
                 db 024h ; ?? '$'
                 db 041h ; ?? 'A'
                 db 063h ; ?? 'c'
                 db 063h ; ?? 'c'
                 db 065h ; ?? 'e'
                 db 073h ; ?? 's'
                 db 073h ; ?? 's'
                 db 020h ; ?? ' '
                 db 064h ; ?? 'd'
                 db 065h ; ?? 'e'
                 db 06Eh ; ?? 'n'
                 db 069h ; ?? 'i'
                 db 065h ; ?? 'e'
                 db 064h ; ?? 'd'
                 db 00Dh ; ?? '.'
                 db 00Ah ; ?? '.'
                 db 024h ; ?? '$'
                 db 04Eh ; ?? 'N'
                 db 069h ; ?? 'i'
                 db 06Bh ; ?? 'k'
                 db 069h ; ?? 'i'
                 db 074h ; ?? 't'
                 db 06Bh ; ?? 'k'
                 db 061h ; ?? 'a'
                 db 036h ; ?? '6'
                 db 039h ; ?? '9'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 000h ; ?? '.'
                 db 070h ; ?? 'p'
                 db 077h ; ?? 'w'
                 db 064h ; ?? 'd'
                 db 020h ; ?? ' '
                 db 022h ; ?? '"'
                 db 025h ; ?? '%'
                 db 073h ; ?? 's'
                 db 022h ; ?? '"'
                 db 020h ; ?? ' '
                 db 069h ; ?? 'i'
                 db 073h ; ?? 's'
                 db 020h ; ?? ' '
                 db 06Eh ; ?? 'n'
                 db 06Fh ; ?? 'o'
                 db 074h ; ?? 't'
                 db 020h ; ?? ' '
                 db 063h ; ?? 'c'
                 db 06Fh ; ?? 'o'
                 db 072h ; ?? 'r'
                 db 072h ; ?? 'r'
                 db 065h ; ?? 'e'
                 db 063h ; ?? 'c'
                 db 074h ; ?? 't'
                 db 021h ; ?? '!'
                 db 00Dh ; ?? '.'
                 db 00Ah ; ?? '.'
;---------------------------------------------------------


sub_0_289	proc  near
		xor	bl, bl

        loc_0_28B:
		mov	ah, 1
		int	021h

        cmp	al, 0Dh
		jz	loc_0_29A
		mov	[di], al
		inc	di
		inc	bl
		jmp	loc_0_28B

        loc_0_29A:
		mov	byte ptr [di], 0
		ret
        endp


sub_0_29E	proc  near ;cmp

		mov	si, 0165h

        loc_0_2A1:

		mov	al, [di]
		mov	ah, [si]
		cmp	al, ah
		jnz	loc_0_2B6
		test	al, al
		jz	loc_0_2B1
		inc	si
		inc	di
		jmp	loc_0_2A1


        loc_0_2B1:
		mov	byte ptr ds:026Eh, 1

        loc_0_2B6:
		ret
        endp

sub_0_2B7	proc  near

		push	bp
		mov	bp, sp

        add	bl, 018h                ;24

        xor	bh, bh
		sub	sp, bx
		sub	bl, 018h                ;24

        mov	cx, 5
		mov	si, 026Fh               ;buffer of error message
		mov	di, sp
		push	ss
		pop	es
		rep movsb

        xor	cx, cx
		mov	cl, bl
		mov	si, 016Fh               ;password_buffer
		rep movsb

        mov	cx, 013h                ;19
		mov	si, 026Fh               ;error_buffer
		add	si, 7
		rep movsb

        mov	byte ptr ss:[di], 0Dh
		inc	di
		mov	byte ptr ss:[di], 0Ah
		inc	di
		mov	byte ptr ss:[di], 024h

        push	ds
		push	ss
		pop	ds
		mov	dx, sp
		add	dx, 2
		mov	ah, 9
		int	021h
		pop	ds

        mov	sp, bp
		pop	bp
		ret
        endp

EndOfCore  label byte

seg_A	  ends

		end    start

