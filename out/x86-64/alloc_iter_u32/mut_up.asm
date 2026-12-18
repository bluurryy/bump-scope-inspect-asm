inspect_asm::alloc_iter_u32::mut_up:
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
	cmp r13, qword ptr [rip + bump_scope::chunk_types::dummy_chunk::CLAIMED_UPWARDS@GOTPCREL]
	je .LBB0_4
.LBB0_0:
	mov rax, qword ptr [rdi]
	test rax, rax
	cmove rax, rdi
	mov r12, qword ptr [r13]
	mov rcx, qword ptr [rip + bump_scope::chunk_types::dummy_chunk::CLAIMED_UPWARDS@GOTPCREL]
	mov qword ptr [rdi + 32], rcx
	mov qword ptr [rsp + 8], rdi
	mov qword ptr [rsp + 16], rax
	mov qword ptr [rsp + 24], rdi
	mov qword ptr [rsp + 32], r13
	mov qword ptr [rsp + 40], r12
	mov qword ptr [rsp + 48], r13
	mov rdx, qword ptr [r13 + 8]
	add r12, 3
	and r12, -4
	mov rax, rdx
	sub rax, r12
	cmp r15, rax
	jg .LBB0_5
	and rdx, -4
.LBB0_1:
	sub rdx, r12
	shr rdx, 2
	movups xmm0, xmmword ptr [rsp + 8]
	movups xmm1, xmmword ptr [rsp + 24]
	movups xmm2, xmmword ptr [rsp + 40]
	movups xmmword ptr [rsp + 104], xmm2
	movups xmmword ptr [rsp + 88], xmm1
	movups xmmword ptr [rsp + 72], xmm0
	mov qword ptr [rsp + 56], rdx
	mov qword ptr [rsp + 64], r12
	mov qword ptr [rsp + 120], 0
	cmp rbx, rdx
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
	mov rax, qword ptr [rsp + 72]
	mov rcx, qword ptr [rsp + 112]
	lea rdx, [r12 + 4*r13]
	mov qword ptr [rcx], rdx
	mov qword ptr [rax + 32], rcx
	mov rax, r12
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
	call qword ptr [rip + <bump_scope::bump::Bump<0x8e500000000000000000000000000000>>::prepare_allocation_range_in_another_chunk::<!>@GOTPCREL]
	mov r12, rax
	jmp .LBB0_1
.LBB0_6:
	lea rdi, [rsp + 56]
	mov ecx, 4
	mov r8d, 4
	xor esi, esi
	mov rdx, rbx
	call <alloc::raw_vec::RawVecInner<_>>::reserve::do_reserve_and_handle::<bump_scope::containers::mut_bump_vec::DisableDealloc<bump_scope::bump::BumpClaimGuard<0x8e500000000000000000000000000000, alloc::alloc::Global>>>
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
