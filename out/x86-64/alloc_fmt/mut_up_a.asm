inspect_asm::alloc_fmt::mut_up_a:
	push r14
	push rbx
	sub rsp, 152
	mov qword ptr [rsp + 48], rsi
	mov qword ptr [rsp + 56], rdx
	lea rax, [rsp + 48]
	mov qword ptr [rsp + 64], rax
	lea rax, [rip + <&str as core::fmt::Display>::fmt]
	mov qword ptr [rsp + 72], rax
	mov rbx, qword ptr [rdi + 32]
	cmp rbx, qword ptr [rip + bump_scope::chunk_types::dummy_chunk::CLAIMED_UPWARDS@GOTPCREL]
	je .LBB0_2
.LBB0_0:
	mov rcx, qword ptr [rdi]
	test rcx, rcx
	cmove rcx, rdi
	mov rax, qword ptr [rbx]
	mov rdx, qword ptr [rip + bump_scope::chunk_types::dummy_chunk::CLAIMED_UPWARDS@GOTPCREL]
	mov qword ptr [rdi + 32], rdx
	mov qword ptr [rsp], rdi
	mov qword ptr [rsp + 8], rcx
	mov qword ptr [rsp + 16], rdi
	mov qword ptr [rsp + 24], rbx
	mov qword ptr [rsp + 32], rax
	mov qword ptr [rsp + 40], rbx
	mov rdx, qword ptr [rbx + 8]
	cmp rdx, rax
	js .LBB0_3
.LBB0_1:
	sub rdx, rax
	movups xmm0, xmmword ptr [rsp]
	movups xmm1, xmmword ptr [rsp + 16]
	movups xmm2, xmmword ptr [rsp + 32]
	movups xmmword ptr [rsp + 128], xmm2
	movups xmmword ptr [rsp + 112], xmm1
	movups xmmword ptr [rsp + 96], xmm0
	mov qword ptr [rsp + 80], rdx
	mov qword ptr [rsp + 88], rax
	mov qword ptr [rsp + 144], 0
	lea rsi, [rip + .Lanon.facade.0]
	lea rdx, [rip + .Lanon.facade.1]
	lea rdi, [rsp + 80]
	lea rcx, [rsp + 64]
	call qword ptr [rip + core::fmt::write@GOTPCREL]
	test al, al
	jne .LBB0_4
	mov rax, qword ptr [rsp + 88]
	mov rcx, qword ptr [rsp + 96]
	mov rsi, qword ptr [rsp + 136]
	mov rdx, qword ptr [rsp + 144]
	lea rdi, [rax + rdx]
	add rdi, 3
	and rdi, -4
	mov qword ptr [rsi], rdi
	mov qword ptr [rcx + 32], rsi
	add rsp, 152
	pop rbx
	pop r14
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
	call qword ptr [rip + <bump_scope::bump::Bump<0xae500000000000000000000000000000>>::prepare_allocation_range_in_another_chunk::<!>@GOTPCREL]
	jmp .LBB0_1
.LBB0_4:
	call qword ptr [rip + bump_scope::error_mode::panic::format_trait_error@GOTPCREL]
	ud2
	mov rcx, qword ptr [rsp]
	mov rdx, qword ptr [rsp + 40]
	mov qword ptr [rcx + 32], rdx
	mov rdi, rax
	call _Unwind_Resume@PLT
	mov rcx, qword ptr [rsp + 96]
	mov rdx, qword ptr [rsp + 136]
	mov qword ptr [rcx + 32], rdx
	mov rdi, rax
	call _Unwind_Resume@PLT
