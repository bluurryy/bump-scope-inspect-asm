inspect_asm::alloc_try_u32::try_up:
	push rbp
	push r15
	push r14
	push r13
	push r12
	push rbx
	push rax
	mov r15, rsi
	mov rbx, rdi
	mov r12, qword ptr [rsi]
	mov r13, qword ptr [r12]
	lea r14, [r13 + 3]
	and r14, -4
	lea rax, [r14 + 8]
	cmp rax, qword ptr [r12 + 8]
	ja .LBB0_5
	mov qword ptr [r12], rax
.LBB0_0:
	mov rax, qword ptr [r15]
	mov rbp, qword ptr [rax]
	call rdx
	mov dword ptr [r14], eax
	mov dword ptr [r14 + 4], edx
	test al, 1
	je .LBB0_2
	mov rax, qword ptr [r15]
	mov ecx, 1
	cmp rbp, qword ptr [rax]
	jne .LBB0_1
	cmp r12, qword ptr [rip + bump_scope_core::chunk_types::dummy_chunk::CONST_CONSTRUCTED_UPWARDS@GOTPCREL]
	je .LBB0_6
	cmp r12, qword ptr [rip + bump_scope_core::chunk_types::dummy_chunk::CLAIMED_UPWARDS@GOTPCREL]
	je .LBB0_6
	mov qword ptr [r12], r13
	mov qword ptr [r15], r12
.LBB0_1:
	xor r14d, r14d
	jmp .LBB0_3
.LBB0_2:
	add r14, 4
	xor ecx, ecx
.LBB0_3:
	mov dword ptr [rbx], ecx
	mov dword ptr [rbx + 4], edx
	mov qword ptr [rbx + 8], r14
.LBB0_4:
	mov rax, rbx
	add rsp, 8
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
	call qword ptr [rip + <bump_scope_core::raw_bump::RawBump<0x8f940000000000000000000000000000, alloc::alloc::Global>>::alloc_sized_in_another_chunk::<core::alloc::AllocError, core::mem::maybe_uninit::MaybeUninit<core::result::Result<u32, u32>>>@GOTPCREL]
	mov rdx, r14
	mov r14, rax
	test rax, rax
	jne .LBB0_0
	mov dword ptr [rbx], 2
	jmp .LBB0_4
.LBB0_6:
	mov ebp, edx
	mov rdi, r15
	mov rsi, r12
	call qword ptr [rip + <bump_scope_core::raw_bump::RawBump<0x8f940000000000000000000000000000, alloc::alloc::Global>>::reset_to_dummy_checkpoint@GOTPCREL]
	mov ecx, 1
	mov edx, ebp
	jmp .LBB0_1
