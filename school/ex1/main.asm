; ============================================================
; TASK 1 (1 pt)
; ============================================================
; Modify the program from laboratory manual no. 2 (pages 17-18)
; so that it can read any text (without Polish characters) and
; then display it in MessageBoxW, replacing every occurrence of
; the string "U+1F319" with 🌙, and the string "U+1F31E" with 🌞.
; The replacement is case-sensitive.
; The text does not contain any Polish letters.
;
; Example 1:
;   Input:
;     AlaU+1F319maU+1F31Ekota
;   Output (in the MessageBoxW window):
;     Ala🌙ma🌞kota
;
; Example 2:
;   Input:
;     ToU+1F318jest kolejnyU+1F319przyklad U+1F31e U+1F31E
;   Output (in the MessageBoxW window):
;     ToU+1F318jest kolejny🌙przyklad U+1F31e 🌞
;
; ============================================================
; TASK 2 (1 pt)
; ============================================================
; Assume that the static data segment contains the following
; declaration:
;     tablica dw 2,7,-1,-1
;
; Modify the positions of characters in the input string by
; swapping the indicated characters. The positions to be swapped
; are stored as pairs of numbers in the "tablica" area.
; The notation 2,7 means that the characters at index [2] and
; index [7] are swapped. Indices are numbered from 0, and the
; list of indices ends with the index pair -1,-1.
;
; Example:
;     Ala🌙ma🌞kota
;     Alk🌙ma🌞aota
;
; It can be assumed that the indices in the array do not need
; to be validated.
; ============================================================

.686
.model flat

extern __read:PROC
extern _MessageBoxW@16:PROC
extern _ExitProcess@4:PROC
public _main
public _readFromCLI
public _showOutput


.data
table db 256 dup(?)
size1 = $ - table
newTable dw 256 dup(?)
size2 = $ - newTable ; size of new wide table
MYtitle dw 't','i','t','l','e',0


.code
;the num of elements is in eax
;new string in table
_readFromCLI PROC
push ebp
mov ebp, esp
;calling read
push size1
lea eax, table
push eax
push 0
call __read
;removing args from stack
add esp, 12
pop ebp
ret
_readFromCli ENDP

;it converts from byte table to word table
_showOutput PROC
push ebp
mov ebp, esp
push eax 
push ebx
push ecx

mov ecx, eax; the number of words written and enter : ddd
xor ebx, ebx ; it is our pointer in a tables 
xor eax, eax
rewrite:
	mov al, byte ptr [table+ebx]
	mov byte ptr [newTable+ebx*2], al
	mov byte ptr [newTable+ebx*2+1], 0
	inc ebx
	loop rewrite
mov byte ptr [newTable+ebx*2],0
mov byte ptr [newTable+ebx*2+1],0;it puts the end sign "00h" in the table
;if the size of the given string is bigger than the array size, it will protect it from reading some memory garbage

xor eax,eax
push 0
lea eax, MYtitle
push eax
lea eax, newTable
push eax
push 0
call _MessageBoxW@16

pop ecx
pop ebx
pop eax
pop ebp
ret
_showOutput ENDP



_main PROC
push ebp
mov ebp, esp
call _readFromCLI
call _showOutput
pop ebp
ret
push 0
call _ExitProcess@4
_main ENDP
END