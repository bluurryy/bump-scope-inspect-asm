inspect_asm::alloc_iter_u32::mut_down:
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 128
	mov rbx, rdx
	mov r14, rsi
	lea r15, [4*rdx]
	mov r13, qword ptr [rdi + 32]
	cmp r13, qword ptr [rip + bump_scope::chunk_types::dummy_chunk::CLAIMED_DOWNWARDS@GOTPCREL]
	je .LBB0_4
.LBB0_0:
	mov rax, qword ptr [rdi]
	test rax, rax
	cmove rax, rdi
	mov r12, qword ptr [r13]
	mov rcx, qword ptr [rip + bump_scope::chunk_types::dummy_chunk::CLAIMED_DOWNWARDS@GOTPCREL]
	mov qword ptr [rdi + 32], rcx
	mov qword ptr [rsp + 8], rdi
	mov qword ptr [rsp + 16], rax
	mov qword ptr [rsp + 24], rdi
	mov qword ptr [rsp + 32], r13
	mov qword ptr [rsp + 40], r12
	mov qword ptr [rsp + 48], r13
	mov rax, qword ptr [r13 + 8]
	and r12, -4
	mov rcx, r12
	sub rcx, rax
	cmp r15, rcx
	jg .LBB0_5
	add rax, 3
	and rax, -4
.LBB0_1:
	mov rcx, r12
	sub rcx, rax
	mov rax, rcx
	shr rax, 2
	and rcx, -4
	sub r12, rcx
	movups xmm0, xmmword ptr [rsp + 8]
	movups xmm1, xmmword ptr [rsp + 24]
	movups xmm2, xmmword ptr [rsp + 40]
	movups xmmword ptr [rsp + 104], xmm2
	movups xmmword ptr [rsp + 88], xmm1
	movups xmmword ptr [rsp + 72], xmm0
	mov qword ptr [rsp + 56], rax
	mov qword ptr [rsp + 64], r12
	mov qword ptr [rsp + 120], 0
	cmp rbx, rax
	ja .LBB0_6
	xor r13d, r13d
	test rbx, rbx
	je .LBB0_3
.LBB0_2:
	lea rdi, [r12 + 4*r13]
	mov rsi, r14
	mov rdx, r15
	call qword ptr [rip + memcpy@GOTPCREL]
	add r13, rbx
.LBB0_3:
	mov rax, qword ptr [rsp + 56]
	mov r14, qword ptr [rsp + 72]
	mov r15, qword ptr [rsp + 112]
	lea rbx, [r12 + 4*rax]
	lea rdx, [4*r13]
	sub rbx, rdx
	mov rdi, rbx
	mov rsi, r12
	call qword ptr [rip + memmove@GOTPCREL]
	mov qword ptr [r15], rbx
	mov qword ptr [r14 + 32], r15
	mov rax, rbx
	mov rdx, r13
	add rsp, 128
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	ret
.LBB0_4:
	mov r12, rdi
	call qword ptr [rip + bump_scope::bump::already_claimed@GOTPCREL]
	mov rdi, r12
	jmp .LBB0_0
.LBB0_5:
	lea rdi, [rsp + 16]
	mov esi, 4
	mov rdx, r15
	call qword ptr [rip + <bump_scope::bump::Bump<0x86500000000000000000000000000000>>::prepare_allocation_range_in_another_chunk::<!>@GOTPCREL]
	mov r12, rdx
	jmp .LBB0_1
.LBB0_6:
	lea rdi, [rsp + 56]
	mov ecx, 4
	mov r8d, 4
	xor esi, esi
	mov rdx, rbx
	call <alloc::raw_vec::RawVecInner<_>>::reserve::do_reserve_and_handle::<bump_scope::containers::mut_bump_vec::DisableDealloc<bump_scope::bump::BumpClaimGuard<0x86500000000000000000000000000000, alloc::alloc::Global>>>
	mov r12, qword ptr [rsp + 64]
	mov r13, qword ptr [rsp + 120]
	jmp .LBB0_2
	mov rcx, qword ptr [rsp + 72]
	mov rdx, qword ptr [rsp + 112]
	mov qword ptr [rcx + 32], rdx
	mov rdi, rax
	call _Unwind_Resume@PLT
	mov rcx, qword ptr [rsp + 8]
	mov rdx, qword ptr [rsp + 48]
	mov qword ptr [rcx + 32], rdx
	mov rdi, rax
	call _Unwind_Resume@PLT
