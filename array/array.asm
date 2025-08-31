option casemap:none ; gonna ignore sensitive cases when compiling with cl alongside another c file

.data

myArray DWORD 5,10,15,20

arraySize DWORD 5


.code

;RCX = index microsoft ABI notes

get_element PROC

mov rax, OFFSET myArray
mov eax,DWORD PTR [rax + rcx*8] ; get 15
ret ; returns value in EAX register

get_element ENDP
end