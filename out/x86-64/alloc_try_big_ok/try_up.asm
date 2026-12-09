inspect_asm::alloc_try_big_ok::try_up:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -512
	sub rsp, 2048
	mov r15, rsi
	mov rbx, rdi
	mov r12, qword ptr [rsi]
	mov r13, qword ptr [r12]
	lea r14, [r13 - 1]
	and r14, -512
	mov rcx, r14
	add rcx, 1536
	mov rax, -1
	cmovae rax, rcx
	cmp rax, qword ptr [r12 + 8]
	ja .LBB0_5
	add r14, 512
	mov qword ptr [r12], rax
.LBB0_0:
	mov qword ptr [rsp + 496], r13
	mov rax, qword ptr [r15]
	mov rax, qword ptr [rax]
	mov qword ptr [rsp + 504], rax
	lea r13, [rsp + 512]
	mov rdi, r13
	call rdx
	mov edx, 1024
	mov rdi, r14
	mov rsi, r13
	call qword ptr [rip + memcpy@GOTPCREL]
	cmp dword ptr [r14], 1
	jne .LBB0_2
	mov ecx, dword ptr [r14 + 4]
	mov rax, qword ptr [r15]
	mov r13d, 1
	mov rdx, qword ptr [rsp + 504]
	cmp rdx, qword ptr [rax]
	jne .LBB0_1
	cmp r12, qword ptr [rip + bump_scope_core::chunk_types::dummy_chunk::CONST_CONSTRUCTED_UPWARDS@GOTPCREL]
	je .LBB0_6
	cmp r12, qword ptr [rip + bump_scope_core::chunk_types::dummy_chunk::CLAIMED_UPWARDS@GOTPCREL]
	je .LBB0_6
	mov rax, qword ptr [rsp + 496]
	mov qword ptr [r12], rax
	mov qword ptr [r15], r12
.LBB0_1:
	xor r14d, r14d
	jmp .LBB0_3
.LBB0_2:
	add r14, 512
	xor r13d, r13d
.LBB0_3:
	mov dword ptr [rbx], r13d
	mov dword ptr [rbx + 4], ecx
	mov qword ptr [rbx + 8], r14
.LBB0_4:
	mov rax, rbx
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.LBB0_5:
	mov rdi, r15
	mov r14, rdx
	call qword ptr [rip + <bump_scope_core::raw_bump::RawBump<0x8f940000000000000000000000000000, alloc::alloc::Global>>::alloc_sized_in_another_chunk::<core::alloc::AllocError, core::mem::maybe_uninit::MaybeUninit<core::result::Result<inspect_asm::big, u32>>>@GOTPCREL]
	mov rdx, r14
	mov r14, rax
	test rax, rax
	jne .LBB0_0
	mov dword ptr [rbx], 2
	jmp .LBB0_4
.LBB0_6:
	mov rdi, r15
	mov rsi, r12
	mov r14d, ecx
	call qword ptr [rip + <bump_scope_core::raw_bump::RawBump<0x8f940000000000000000000000000000, alloc::alloc::Global>>::reset_to_dummy_checkpoint@GOTPCREL]
	mov ecx, r14d
	jmp .LBB0_1
