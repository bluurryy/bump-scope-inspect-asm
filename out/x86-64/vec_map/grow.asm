inspect_asm::vec_map::grow:
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 40
	mov rbx, rdi
	mov r12, qword ptr [rsi]
	mov r15, qword ptr [rsi + 8]
	mov rdx, qword ptr [rsi + 16]
	mov r14, qword ptr [rsi + 24]
	mov qword ptr [rsp], rdx
	mov qword ptr [rsp + 8], 0
	mov qword ptr [rsp + 16], 8
	mov rax, rsp
	mov qword ptr [rsp + 24], rax
	mov qword ptr [rsp + 32], 0
	test r14, r14
	jne .LBB0_2
	mov ecx, 8
	xor eax, eax
	test r12, r12
	je .LBB0_1
.LBB0_0:
	lea rdi, [r15 + 4*r12]
	mov rsi, qword ptr [rdx]
	cmp rdi, qword ptr [rsi]
	jne .LBB0_1
	mov qword ptr [rsi], r15
	mov rdx, qword ptr [rsp]
.LBB0_1:
	mov rsi, qword ptr [rsp + 8]
	mov qword ptr [rbx], rsi
	mov qword ptr [rbx + 8], rcx
	mov qword ptr [rbx + 16], rdx
	mov qword ptr [rbx + 24], rax
	mov rax, rbx
	add rsp, 40
	pop rbx
	pop r12
	pop r14
	pop r15
	ret
.LBB0_2:
	lea rdi, [rsp + 8]
	xor esi, esi
	mov rdx, r14
	call <alloc::raw_vec::RawVecInner<_>>::reserve::do_reserve_and_handle::<&&bump_scope::bump::Bump<0x8e500000000000000000000000000000>>
	lea rdi, [4*r14]
	lea rdx, [r15 + 4*r14]
	mov rcx, qword ptr [rsp + 16]
	mov rax, qword ptr [rsp + 32]
	add rdi, -4
	cmp rdi, 92
	jae .LBB0_3
	mov rsi, r15
	jmp .LBB0_6
.LBB0_3:
	lea rsi, [rcx + 8*rax]
	cmp rsi, rdx
	jae .LBB0_4
	add r14, rax
	lea rsi, [rcx + 8*r14]
	cmp r15, rsi
	jae .LBB0_4
	mov rsi, r15
	jmp .LBB0_6
.LBB0_4:
	shr rdi, 2
	inc rdi
	lea r9, [8*rax]
	mov r8, rdi
	and r8, -4
	add rax, r8
	lea rsi, [r15 + 4*r8]
	add r9, rcx
	add r9, 16
	xor r10d, r10d
	xorps xmm0, xmm0
.LBB0_5:
	movsd xmm1, qword ptr [r15 + 4*r10]
	movsd xmm2, qword ptr [r15 + 4*r10 + 8]
	unpcklps xmm1, xmm0
	unpcklps xmm2, xmm0
	movups xmmword ptr [r9 + 8*r10 - 16], xmm1
	movups xmmword ptr [r9 + 8*r10], xmm2
	add r10, 4
	cmp r8, r10
	jne .LBB0_5
	cmp rdi, r8
	je .LBB0_7
.LBB0_6:
	mov edi, dword ptr [rsi]
	add rsi, 4
	mov qword ptr [rcx + 8*rax], rdi
	inc rax
	cmp rsi, rdx
	jne .LBB0_6
.LBB0_7:
	mov rdx, qword ptr [rsp]
	test r12, r12
	jne .LBB0_0
	jmp .LBB0_1
	test r12, r12
	je .LBB0_8
	mov rcx, qword ptr [rsp]
	lea rdx, [r15 + 4*r12]
	mov rcx, qword ptr [rcx]
	cmp rdx, qword ptr [rcx]
	jne .LBB0_8
	mov qword ptr [rcx], r15
.LBB0_8:
	mov rdx, qword ptr [rsp + 8]
	test rdx, rdx
	je .LBB0_9
	mov rcx, qword ptr [rsp + 16]
	mov rsi, qword ptr [rsp + 24]
	mov rsi, qword ptr [rsi]
	lea rdi, [rcx + 8*rdx]
	mov rdx, qword ptr [rsi]
	cmp rdi, qword ptr [rdx]
	jne .LBB0_9
	mov qword ptr [rdx], rcx
.LBB0_9:
	mov rdi, rax
	call _Unwind_Resume@PLT
