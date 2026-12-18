inspect_asm::alloc_iter_u32::try_mut_up:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	sub rsp, 120
	mov rbx, rsi
	lea r14, [4*rdx]
	mov r15, qword ptr [rdi + 32]
	cmp r15, qword ptr [rip + bump_scope::chunk_types::dummy_chunk::CLAIMED_UPWARDS@GOTPCREL]
	je .LBB0_11
.LBB0_0:
	mov rcx, qword ptr [rdi]
	test rcx, rcx
	cmove rcx, rdi
	mov rax, qword ptr [r15]
	mov rsi, qword ptr [rip + bump_scope::chunk_types::dummy_chunk::CLAIMED_UPWARDS@GOTPCREL]
	mov qword ptr [rdi + 32], rsi
	mov qword ptr [rsp], rdi
	mov qword ptr [rsp + 8], rcx
	mov qword ptr [rsp + 16], rdi
	mov qword ptr [rsp + 24], r15
	mov qword ptr [rsp + 32], rax
	mov qword ptr [rsp + 40], r15
	mov r15, qword ptr [r15 + 8]
	add rax, 3
	and rax, -4
	mov rcx, r15
	sub rcx, rax
	cmp r14, rcx
	jg .LBB0_12
	and r15, -4
.LBB0_1:
	sub r15, rax
	shr r15, 2
	movups xmm0, xmmword ptr [rsp]
	movups xmm1, xmmword ptr [rsp + 16]
	movups xmm2, xmmword ptr [rsp + 32]
	movups xmmword ptr [rsp + 96], xmm2
	movups xmmword ptr [rsp + 80], xmm1
	movups xmmword ptr [rsp + 64], xmm0
	mov qword ptr [rsp + 48], r15
	mov qword ptr [rsp + 56], rax
	mov qword ptr [rsp + 112], 0
	test rdx, rdx
	je .LBB0_6
	add r14, -4
	xor r12d, r12d
	lea rbp, [rsp + 48]
	jmp .LBB0_3
.LBB0_2:
	mov dword ptr [rax + 4*r12], r13d
	inc r12
	mov qword ptr [rsp + 112], r12
	add r14, -4
	cmp r14, -4
	je .LBB0_5
.LBB0_3:
	mov r13d, dword ptr [rbx + 4*r12]
	cmp r12, r15
	jne .LBB0_2
	mov rax, r14
	shr rax, 2
	add rax, r15
	inc rax
	add r15, r15
	cmp r15, rax
	cmovbe r15, rax
	cmp r15, 5
	jae .LBB0_4
	mov r15d, 4
.LBB0_4:
	mov ecx, 4
	mov r8d, 4
	mov rdi, rsp
	mov rsi, rbp
	mov rdx, r15
	call <alloc::raw_vec::RawVecInner<bump_scope::containers::mut_bump_vec::DisableDealloc<bump_scope::bump::BumpClaimGuard<0x8e500000000000000000000000000000, alloc::alloc::Global>>>>::finish_grow
	cmp byte ptr [rsp], 0
	jne .LBB0_9
	mov rax, qword ptr [rsp + 8]
	mov qword ptr [rsp + 56], rax
	mov qword ptr [rsp + 48], r15
	jmp .LBB0_2
.LBB0_5:
	mov rax, qword ptr [rsp + 56]
	jmp .LBB0_7
.LBB0_6:
	xor r12d, r12d
.LBB0_7:
	mov rcx, qword ptr [rsp + 64]
	mov rdx, qword ptr [rsp + 104]
	lea rsi, [rax + 4*r12]
	mov qword ptr [rdx], rsi
	mov qword ptr [rcx + 32], rdx
.LBB0_8:
	mov rdx, r12
	add rsp, 120
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.LBB0_9:
	mov rax, qword ptr [rsp + 64]
	mov rcx, qword ptr [rsp + 104]
.LBB0_10:
	mov qword ptr [rax + 32], rcx
	xor eax, eax
	jmp .LBB0_8
.LBB0_11:
	mov r12, rdx
	mov r13, rdi
	call qword ptr [rip + bump_scope::bump::already_claimed@GOTPCREL]
	mov rdi, r13
	mov rdx, r12
	jmp .LBB0_0
.LBB0_12:
	mov r12, rdx
	lea rdi, [rsp + 8]
	mov esi, 4
	mov rdx, r14
	call qword ptr [rip + <bump_scope::bump::Bump<0x8e500000000000000000000000000000>>::prepare_allocation_range_in_another_chunk::<core::alloc::AllocError>@GOTPCREL]
	test rax, rax
	je .LBB0_13
	mov r15, rdx
	mov rdx, r12
	jmp .LBB0_1
.LBB0_13:
	mov rax, qword ptr [rsp]
	mov rcx, qword ptr [rsp + 40]
	jmp .LBB0_10
