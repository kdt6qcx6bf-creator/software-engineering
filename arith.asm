default rel
extern printf
extern ExitProcess
section .data
    fmt    db "Result: %.2f", 13, 10, 0   
    four   dq 4.0
    two    dq 2.0
    five   dq 5.0
    result dq 0.0                         
section .text
    global main
main:
    sub rsp, 28h              
    movsd xmm0, [four]        
    mulsd xmm0, [two]            
    divsd xmm0, [five]           
    movsd [result], xmm0      
    lea rcx, [fmt]            
    movq xmm1, [result]       
    movq rdx, xmm1            
    movq xmm0, rdx            
    mov eax, 1                
    call printf
    xor ecx, ecx
    call ExitProcess