option casemap:none

.data
listData DWORD 100 DUP(?) ; array of 100 ints
listSize DWORD 0
listCap  DWORD 100

.code

; void insert_end(int value)
insert_end PROC
    mov eax, listSize
    cmp eax, listCap
    jge full_list

    mov edx, ecx          ; edx = value
    mov r8d, eax          ; r8d = index
    mov rax, OFFSET listData
    mov DWORD PTR [rax + r8*4], edx ; listData[index] = value

    inc listSize
    ret
full_list:
    ret
insert_end ENDP


; int get_element(int index)
get_element PROC
    mov eax, ecx
    cmp eax, listSize
    jae out_of_bounds

    mov rax, OFFSET listData
    mov eax, DWORD PTR [rax + rcx*4]
    ret
out_of_bounds:
    mov eax, -1
    ret
get_element ENDP



; void remove_at(int index)
; RCX = index
remove_at PROC
    mov eax, ecx
    cmp eax, listSize
    jae end_remove          ; invalid index -> exit

    mov rdx, OFFSET listData ; rdx = base address
    mov r8d, eax            ; r8d = index

shift_loop:
    ; check if (r8d+1) >= listSize
    mov eax, r8d
    inc eax
    cmp eax, listSize
    jge done_shift

    ; eax = r8d + 1
    mov eax, DWORD PTR [rdx + rax*4]   ; load listData[r8d+1]
    mov DWORD PTR [rdx + r8*4], eax    ; store into listData[r8]

    inc r8d
    jmp shift_loop

done_shift:
    dec listSize
end_remove:
    ret
remove_at ENDP

END
