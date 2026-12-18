inspect_asm::alloc_fmt::mut_down_a:
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 152
	mov qword ptr [rsp + 120], rsi
	mov qword ptr [rsp + 128], rdx
	lea rax, [rsp + 120]
	mov qword ptr [rsp + 136], rax
	lea rax, [rip + <&str as core::fmt::Display>::fmt]
	mov qword ptr [rsp + 144], rax
	mov rbx, qword ptr [rdi + 32]
	cmp rbx, qword ptr [rip + bump_scope::chunk_types::dummy_chunk::CLAIMED_DOWNWARDS@GOTPCREL]
	je .LBB0_2
.LBB0_0:
	mov rax, qword ptr [rdi]
	test rax, rax
	cmove rax, rdi
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rip + bump_scope::chunk_types::dummy_chunk::CLAIMED_DOWNWARDS@GOTPCREL]
	mov qword ptr [rdi + 32], rcx
	mov qword ptr [rsp], rdi
	mov qword ptr [rsp + 8], rax
	mov qword ptr [rsp + 16], rdi
	mov qword ptr [rsp + 24], rbx
	mov qword ptr [rsp + 32], rdx
	mov qword ptr [rsp + 40], rbx
	mov rax, qword ptr [rbx + 8]
	cmp rdx, rax
	js .LBB0_3
.LBB0_1:
	sub rdx, rax
	movups xmm0, xmmword ptr [rsp]
	movups xmm1, xmmword ptr [rsp + 16]
	movups xmm2, xmmword ptr [rsp + 32]
	movups xmmword ptr [rsp + 96], xmm2
	movups xmmword ptr [rsp + 80], xmm1
	movups xmmword ptr [rsp + 64], xmm0
	mov qword ptr [rsp + 48], rdx
	mov qword ptr [rsp + 56], rax
	mov qword ptr [rsp + 112], 0
	lea rsi, [rip + .Lanon.facade.0]
	lea rdx, [rip + .Lanon.facade.1]
	lea rdi, [rsp + 48]
	lea rcx, [rsp + 136]
	call qword ptr [rip + core::fmt::write@GOTPCREL]
	test al, al
	jne .LBB0_4
	mov rbx, qword ptr [rsp + 56]
	mov r15, qword ptr [rsp + 64]
	mov r12, qword ptr [rsp + 104]
	mov r14, qword ptr [rsp + 112]
	mov rsi, rbx
	add rbx, qword ptr [rsp + 48]
	sub rbx, r14
	mov rdi, rbx
	mov rdx, r14
	call qword ptr [rip + memmove@GOTPCREL]
	mov rax, rbx
	and rax, -4
	mov qword ptr [r12], rax
	mov qword ptr [r15 + 32], r12
	mov rax, rbx
	mov rdx, r14
	add rsp, 152
	pop rbx
	pop r12
	pop r14
	pop r15
	ret
.LBB0_2:
	mov r14, rdi
	call qword ptr [rip + bump_scope::bump::already_claimed@GOTPCREL]
	mov rdi, r14
	jmp .LBB0_0
.LBB0_3:
	lea rdi, [rsp + 8]
	mov esi, 1
	xor edx, edx
	call qword ptr [rip + <bump_scope::bump::Bump<0xa6500000000000000000000000000000>>::prepare_allocation_range_in_another_chunk::<!>@GOTPCREL]
	jmp .LBB0_1
.LBB0_4:
	call qword ptr [rip + bump_scope::error_mode::panic::format_trait_error@GOTPCREL]
	ud2
	mov rcx, qword ptr [rsp]
	mov rdx, qword ptr [rsp + 40]
	mov qword ptr [rcx + 32], rdx
	mov rdi, rax
	call _Unwind_Resume@PLT
	mov rcx, qword ptr [rsp + 64]
	mov rdx, qword ptr [rsp + 104]
	mov qword ptr [rcx + 32], rdx
	mov rdi, rax
	call _Unwind_Resume@PLT
