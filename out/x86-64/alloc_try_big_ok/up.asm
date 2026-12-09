inspect_asm::alloc_try_big_ok::up:
	push rbp
	mov rbp, rsp
	push r15
	push r14
	push r13
	push r12
	push rbx
	and rsp, -512
	sub rsp, 2048
	mov r14, rsi
	mov rbx, rdi
	mov r15, qword ptr [rsi]
	mov rax, qword ptr [r15]
	mov qword ptr [rsp + 496], rax
	lea r12, [rax - 1]
	and r12, -512
	mov rcx, r12
	add rcx, 1536
	mov rax, -1
	cmovae rax, rcx
	cmp rax, qword ptr [r15 + 8]
	ja .LBB0_4
	add r12, 512
	mov qword ptr [r15], rax
.LBB0_0:
	mov rax, qword ptr [r14]
	mov rax, qword ptr [rax]
	mov qword ptr [rsp + 504], rax
	lea r13, [rsp + 512]
	mov rdi, r13
	call rdx
	mov edx, 1024
	mov rdi, r12
	mov rsi, r13
	call qword ptr [rip + memcpy@GOTPCREL]
	cmp dword ptr [r12], 1
	jne .LBB0_2
	mov r12d, dword ptr [r12 + 4]
	mov rax, qword ptr [r14]
	mov rcx, qword ptr [rsp + 504]
	cmp rcx, qword ptr [rax]
	jne .LBB0_1
	cmp r15, qword ptr [rip + bump_scope_core::chunk_types::dummy_chunk::CONST_CONSTRUCTED_UPWARDS@GOTPCREL]
	je .LBB0_5
	cmp r15, qword ptr [rip + bump_scope_core::chunk_types::dummy_chunk::CLAIMED_UPWARDS@GOTPCREL]
	je .LBB0_5
	mov rax, qword ptr [rsp + 496]
	mov qword ptr [r15], rax
	mov qword ptr [r14], r15
.LBB0_1:
	mov dword ptr [rbx + 4], r12d
	mov eax, 1
	jmp .LBB0_3
.LBB0_2:
	add r12, 512
	mov qword ptr [rbx + 8], r12
	xor eax, eax
.LBB0_3:
	mov dword ptr [rbx], eax
	mov rax, rbx
	lea rsp, [rbp - 40]
	pop rbx
	pop r12
	pop r13
	pop r14
	pop r15
	pop rbp
	ret
.LBB0_4:
	mov rdi, r14
	mov r12, rdx
	call qword ptr [rip + <bump_scope_core::raw_bump::RawBump<0x8f940000000000000000000000000000, alloc::alloc::Global>>::alloc_sized_in_another_chunk::<!, core::mem::maybe_uninit::MaybeUninit<core::result::Result<inspect_asm::big, u32>>>@GOTPCREL]
	mov rdx, r12
	mov r12, rax
	jmp .LBB0_0
.LBB0_5:
	mov rdi, r14
	mov rsi, r15
	call qword ptr [rip + <bump_scope_core::raw_bump::RawBump<0x8f940000000000000000000000000000, alloc::alloc::Global>>::reset_to_dummy_checkpoint@GOTPCREL]
	jmp .LBB0_1
