inspect_asm::shrink::down:
	lea rax, [r8 - 1]
	test rax, rsi
	jne .LBB0_1
	push r15
	push r14
	push rbx
	mov r14, qword ptr [rdi]
	cmp rsi, qword ptr [r14]
	jne .LBB0_0
	add rcx, rsi
	xor eax, eax
	sub rcx, r9
	cmovae rax, rcx
	neg r8
	and r8, rax
	mov rdi, r8
	mov rdx, r9
	mov r15, r9
	mov rbx, r8
	call qword ptr [rip + memmove@GOTPCREL]
	mov qword ptr [r14], rbx
	mov rsi, rbx
	mov rcx, r15
.LBB0_0:
	mov rax, rsi
	mov rdx, rcx
	pop rbx
	pop r14
	pop r15
	ret
.LBB0_1:
	jmp qword ptr [rip + bump_scope::allocator_impl::shrink::shrink_unfit::<0x86500000000000000000000000000000, alloc::alloc::Global>@GOTPCREL]
