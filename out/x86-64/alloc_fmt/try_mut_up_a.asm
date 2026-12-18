inspect_asm::alloc_fmt::try_mut_up_a:
	push r14
	push rbx
	sub rsp, 168
	mov qword ptr [rsp + 80], rsi
	mov qword ptr [rsp + 88], rdx
	lea rax, [rsp + 80]
	mov qword ptr [rsp + 96], rax
	lea rax, [rip + <&str as core::fmt::Display>::fmt]
	mov qword ptr [rsp + 104], rax
	mov rbx, qword ptr [rdi + 32]
	cmp rbx, qword ptr [rip + bump_scope::chunk_types::dummy_chunk::CLAIMED_UPWARDS@GOTPCREL]
	je .LBB0_5
.LBB0_0:
	mov rcx, qword ptr [rdi]
	test rcx, rcx
	cmove rcx, rdi
	mov rax, qword ptr [rbx]
	mov rdx, qword ptr [rip + bump_scope::chunk_types::dummy_chunk::CLAIMED_UPWARDS@GOTPCREL]
	mov qword ptr [rdi + 32], rdx
	mov qword ptr [rsp + 8], rdi
	mov qword ptr [rsp + 16], rcx
	mov qword ptr [rsp + 24], rdi
	mov qword ptr [rsp + 32], rbx
	mov qword ptr [rsp + 40], rax
	mov qword ptr [rsp + 48], rbx
	mov rdx, qword ptr [rbx + 8]
	cmp rdx, rax
	js .LBB0_6
.LBB0_1:
	sub rdx, rax
	movups xmm0, xmmword ptr [rsp + 8]
	movups xmm1, xmmword ptr [rsp + 24]
	movups xmm2, xmmword ptr [rsp + 40]
	movaps xmmword ptr [rsp + 144], xmm2
	movaps xmmword ptr [rsp + 128], xmm1
	movaps xmmword ptr [rsp + 112], xmm0
	cmp rdx, -1
	je .LBB0_3
	movaps xmm0, xmmword ptr [rsp + 112]
	movaps xmm1, xmmword ptr [rsp + 128]
	movaps xmm2, xmmword ptr [rsp + 144]
	movups xmmword ptr [rsp + 56], xmm2
	movups xmmword ptr [rsp + 40], xmm1
	movups xmmword ptr [rsp + 24], xmm0
	mov qword ptr [rsp + 8], rdx
	mov qword ptr [rsp + 16], rax
	mov qword ptr [rsp + 72], 0
	lea rsi, [rip + .Lanon.facade.0]
	lea rdx, [rip + .Lanon.facade.1]
	lea rdi, [rsp + 8]
	lea rcx, [rsp + 96]
	call qword ptr [rip + core::fmt::write@GOTPCREL]
	test al, al
	je .LBB0_4
	mov rax, qword ptr [rsp + 24]
	mov rcx, qword ptr [rsp + 64]
.LBB0_2:
	mov qword ptr [rax + 32], rcx
.LBB0_3:
	xor eax, eax
	add rsp, 168
	pop rbx
	pop r14
	ret
.LBB0_4:
	mov rax, qword ptr [rsp + 16]
	mov rcx, qword ptr [rsp + 24]
	mov rsi, qword ptr [rsp + 64]
	mov rdx, qword ptr [rsp + 72]
	lea rdi, [rax + rdx]
	add rdi, 3
	and rdi, -4
	mov qword ptr [rsi], rdi
	mov qword ptr [rcx + 32], rsi
	add rsp, 168
	pop rbx
	pop r14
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
	call qword ptr [rip + <bump_scope::bump::Bump<0xae500000000000000000000000000000>>::prepare_allocation_range_in_another_chunk::<core::alloc::AllocError>@GOTPCREL]
	test rax, rax
	jne .LBB0_1
	mov rax, qword ptr [rsp + 8]
	mov rcx, qword ptr [rsp + 48]
	jmp .LBB0_2
	mov rcx, qword ptr [rsp + 24]
	mov rdx, qword ptr [rsp + 64]
	mov qword ptr [rcx + 32], rdx
	mov rdi, rax
	call _Unwind_Resume@PLT
