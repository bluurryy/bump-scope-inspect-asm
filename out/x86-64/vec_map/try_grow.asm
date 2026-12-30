inspect_asm::vec_map::try_grow:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 104
	mov r9, qword ptr [rsi]
	mov rbp, qword ptr [rsi + 8]
	mov rcx, qword ptr [rsi + 16]
	mov rax, qword ptr [rsi + 24]
	mov qword ptr [rsp + 8], rcx
	mov qword ptr [rsp + 48], 0
	mov qword ptr [rsp + 56], 8
	lea rdx, [rsp + 8]
	mov qword ptr [rsp + 64], rdx
	mov qword ptr [rsp + 72], 0
	test rax, rax
	je .LBB0_4
	mov qword ptr [rsp + 16], r9
	mov qword ptr [rsp + 32], rdi
	lea r15, [4*rax]
	add r15, rbp
	mov r13d, 8
	xor r8d, r8d
	xor r14d, r14d
	mov qword ptr [rsp + 24], rbp
	xor r12d, r12d
.LBB0_0:
	mov ebx, dword ptr [rbp]
	add rbp, 4
	cmp r14, r12
	je .LBB0_2
	lea rax, [r14 + 1]
.LBB0_1:
	mov qword ptr [r13 + 8*r14], rbx
	mov qword ptr [rsp + 72], rax
	mov r14, rax
	cmp rbp, r15
	jne .LBB0_0
	jmp .LBB0_3
.LBB0_2:
	mov qword ptr [rsp + 40], r8
	mov rax, r15
	sub rax, rbp
	shr rax, 2
	lea r12, [rax + r14]
	inc r12
	lea rax, [r14 + r14]
	cmp rax, r12
	cmova r12, rax
	cmp r12, 5
	mov eax, 4
	cmovb r12, rax
	lea rdi, [rsp + 80]
	lea rsi, [rsp + 48]
	mov rdx, r12
	call <alloc::raw_vec::RawVecInner<&&bump_scope::bump::Bump<0x8e500000000000000000000000000000>>>::finish_grow
	cmp dword ptr [rsp + 80], 1
	je .LBB0_8
	lea rax, [r14 + 1]
	mov r13, qword ptr [rsp + 88]
	mov qword ptr [rsp + 56], r13
	mov qword ptr [rsp + 48], r12
	mov r8, r12
	jmp .LBB0_1
.LBB0_3:
	mov rcx, qword ptr [rsp + 8]
	mov rdi, qword ptr [rsp + 32]
	mov rbp, qword ptr [rsp + 24]
	mov r9, qword ptr [rsp + 16]
	test r9, r9
	jne .LBB0_5
	jmp .LBB0_6
.LBB0_4:
	mov r13d, 8
	xor eax, eax
	xor r8d, r8d
	test r9, r9
	je .LBB0_6
.LBB0_5:
	lea rsi, [4*r9]
	add rsi, rbp
	mov rdx, qword ptr [rcx]
	cmp rsi, qword ptr [rdx]
	jne .LBB0_6
	mov qword ptr [rdx], rbp
	mov rcx, qword ptr [rsp + 8]
.LBB0_6:
	mov qword ptr [rdi], r8
	mov qword ptr [rdi + 8], r13
	mov qword ptr [rdi + 16], rcx
	mov qword ptr [rdi + 24], rax
.LBB0_7:
	mov rax, rdi
	add rsp, 104
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.LBB0_8:
	mov rcx, qword ptr [rsp + 16]
	test rcx, rcx
	mov rdx, qword ptr [rsp + 24]
	je .LBB0_9
	mov rax, qword ptr [rsp + 8]
	lea rcx, [rdx + 4*rcx]
	mov rax, qword ptr [rax]
	cmp rcx, qword ptr [rax]
	jne .LBB0_9
	mov qword ptr [rax], rdx
.LBB0_9:
	mov rdi, qword ptr [rsp + 32]
	mov qword ptr [rdi], -1
	mov rcx, qword ptr [rsp + 40]
	test rcx, rcx
	je .LBB0_7
	mov rax, qword ptr [rsp + 8]
	lea rcx, [8*rcx]
	add rcx, r13
	mov rax, qword ptr [rax]
	cmp rcx, qword ptr [rax]
	jne .LBB0_7
	mov qword ptr [rax], r13
	jmp .LBB0_7
