inspect_asm::alloc_fmt::try_mut_down_a:
	push r15
	push r14
	push r12
	push rbx
	sub rsp, 168
	mov qword ptr [rsp + 80], rsi
	mov qword ptr [rsp + 88], rdx
	lea rax, [rsp + 80]
	mov qword ptr [rsp + 96], rax
	lea rax, [rip + <&str as core::fmt::Display>::fmt]
	mov qword ptr [rsp + 104], rax
	mov rbx, qword ptr [rdi + 32]
	cmp rbx, qword ptr [rip + bump_scope::chunk_types::dummy_chunk::CLAIMED_DOWNWARDS@GOTPCREL]
	je .LBB0_5
.LBB0_0:
	mov rax, qword ptr [rdi]
	test rax, rax
	cmove rax, rdi
	mov rdx, qword ptr [rbx]
	mov rcx, qword ptr [rip + bump_scope::chunk_types::dummy_chunk::CLAIMED_DOWNWARDS@GOTPCREL]
	mov qword ptr [rdi + 32], rcx
	mov qword ptr [rsp + 8], rdi
	mov qword ptr [rsp + 16], rax
	mov qword ptr [rsp + 24], rdi
	mov qword ptr [rsp + 32], rbx
	mov qword ptr [rsp + 40], rdx
	mov qword ptr [rsp + 48], rbx
	mov rax, qword ptr [rbx + 8]
	cmp rdx, rax
	js .LBB0_6
.LBB0_1:
	mov rcx, rdx
	sub rcx, rax
	movups xmm0, xmmword ptr [rsp + 8]
	movups xmm1, xmmword ptr [rsp + 24]
	movups xmm2, xmmword ptr [rsp + 40]
	movaps xmmword ptr [rsp + 144], xmm2
	movaps xmmword ptr [rsp + 128], xmm1
	movaps xmmword ptr [rsp + 112], xmm0
	cmp rcx, -1
	je .LBB0_2
	sub rdx, rcx
	movaps xmm0, xmmword ptr [rsp + 112]
	movaps xmm1, xmmword ptr [rsp + 128]
	movaps xmm2, xmmword ptr [rsp + 144]
	movups xmmword ptr [rsp + 56], xmm2
	movups xmmword ptr [rsp + 40], xmm1
	movups xmmword ptr [rsp + 24], xmm0
	mov qword ptr [rsp + 8], rcx
	mov qword ptr [rsp + 16], rdx
	mov qword ptr [rsp + 72], 0
	lea rsi, [rip + .Lanon.facade.0]
	lea rdx, [rip + .Lanon.facade.1]
	lea rdi, [rsp + 8]
	lea rcx, [rsp + 96]
	call qword ptr [rip + core::fmt::write@GOTPCREL]
	test al, al
	je .LBB0_3
	mov rax, qword ptr [rsp + 24]
	mov rcx, qword ptr [rsp + 64]
	mov qword ptr [rax + 32], rcx
.LBB0_2:
	xor eax, eax
	jmp .LBB0_4
.LBB0_3:
	mov r14, qword ptr [rsp + 16]
	mov r15, qword ptr [rsp + 24]
	mov r12, qword ptr [rsp + 64]
	mov rbx, qword ptr [rsp + 72]
	mov rsi, r14
	add r14, qword ptr [rsp + 8]
	sub r14, rbx
	mov rdi, r14
	mov rdx, rbx
	call qword ptr [rip + memmove@GOTPCREL]
	mov rax, r14
	mov rcx, r14
	and rcx, -4
	mov qword ptr [r12], rcx
	mov qword ptr [r15 + 32], r12
.LBB0_4:
	mov rdx, rbx
	add rsp, 168
	pop rbx
	pop r12
	pop r14
	pop r15
	ret
.LBB0_5:
	mov r14, rdi
	call qword ptr [rip + bump_scope::bump::already_claimed@GOTPCREL]
	mov rdi, r14
	jmp .LBB0_0
.LBB0_6:
	lea rdi, [rsp + 16]
	mov esi, 1
	xor edx, edx
	call qword ptr [rip + <bump_scope::bump::Bump<0xa6500000000000000000000000000000>>::prepare_allocation_range_in_another_chunk::<core::alloc::AllocError>@GOTPCREL]
	test rax, rax
	jne .LBB0_1
	mov rax, qword ptr [rsp + 8]
	mov rcx, qword ptr [rsp + 48]
	mov qword ptr [rax + 32], rcx
	xor eax, eax
	jmp .LBB0_4
	mov rcx, qword ptr [rsp + 24]
	mov rdx, qword ptr [rsp + 64]
	mov qword ptr [rcx + 32], rdx
	mov rdi, rax
	call _Unwind_Resume@PLT
