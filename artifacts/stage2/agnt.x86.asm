stage2/agnt.bin:
(__TEXT,__text) section
1000009b0:	pushq	%rbp
1000009b1:	movq	%rsp, %rbp
1000009b4:	pushq	%r15
1000009b6:	pushq	%r14
1000009b8:	pushq	%rbx
1000009b9:	pushq	%rax
1000009ba:	movq	%rdi, %rbx
1000009bd:	movq	88492(%rip), %rdi ## Objc class ref: _OBJC_CLASS_$_NSPasteboard
1000009c4:	movq	88437(%rip), %rsi ## Objc selector ref: generalPasteboard
1000009cb:	movq	83510(%rip), %r14 ## Objc message: +[NSPasteboard generalPasteboard]
1000009d2:	callq	*%r14
1000009d5:	movq	%rax, %rdi
1000009d8:	callq	0x100012756 ## symbol stub for: _objc_retainAutoreleasedReturnValue
1000009dd:	movq	%rax, %r15
1000009e0:	movq	83481(%rip), %rax ## literal pool symbol address: _NSPasteboardTypeString
1000009e7:	movq	(%rax), %rdx
1000009ea:	movq	88407(%rip), %rsi ## Objc selector ref: stringForType:
1000009f1:	movq	%r15, %rdi
1000009f4:	callq	*%r14
1000009f7:	movq	%rax, %rdi
1000009fa:	callq	0x100012756 ## symbol stub for: _objc_retainAutoreleasedReturnValue
1000009ff:	movq	%rax, %r14
100000a02:	movq	%r15, %rdi
100000a05:	callq	*83461(%rip) ## literal pool symbol address: _objc_release
100000a0b:	testq	%r14, %r14
100000a0e:	je	0x100000a38
100000a10:	movq	%r14, %rdi
100000a13:	callq	0x100012750 ## symbol stub for: _objc_retainAutorelease
100000a18:	movq	%rax, %r15
100000a1b:	movq	88366(%rip), %rsi ## Objc selector ref: UTF8String
100000a22:	movq	%rax, %rdi
100000a25:	callq	*83421(%rip) ## Objc message: -[%rdi UTF8String]
100000a2b:	movq	%rbx, %rdi
100000a2e:	movq	%rax, %rsi
100000a31:	callq	0x100000b40
100000a36:	jmp	0x100000a46
100000a38:	xorps	%xmm0, %xmm0
100000a3b:	movups	%xmm0, (%rbx)
100000a3e:	movq	$0, 16(%rbx)
100000a46:	movq	%r14, %rdi
100000a49:	callq	*83393(%rip) ## literal pool symbol address: _objc_release
100000a4f:	movq	%rbx, %rax
100000a52:	addq	$8, %rsp
100000a56:	popq	%rbx
100000a57:	popq	%r14
100000a59:	popq	%r15
100000a5b:	popq	%rbp
100000a5c:	retq
100000a5d:	jmp	0x100000a5f
100000a5f:	movq	%rax, %rbx
100000a62:	movq	%r15, %rdi
100000a65:	callq	*83365(%rip) ## literal pool symbol address: _objc_release
100000a6b:	movq	%rbx, %rdi
100000a6e:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100000a73:	pushq	%rbp
100000a74:	movq	%rsp, %rbp
100000a77:	pushq	%r15
100000a79:	pushq	%r14
100000a7b:	pushq	%rbx
100000a7c:	pushq	%rax
100000a7d:	movq	%rdi, %r14
100000a80:	movq	88297(%rip), %rdi ## Objc class ref: _OBJC_CLASS_$_NSPasteboard
100000a87:	movq	88242(%rip), %rsi ## Objc selector ref: generalPasteboard
100000a8e:	movq	83315(%rip), %r15 ## Objc message: +[NSPasteboard generalPasteboard]
100000a95:	callq	*%r15
100000a98:	movq	%rax, %rdi
100000a9b:	callq	0x100012756 ## symbol stub for: _objc_retainAutoreleasedReturnValue
100000aa0:	movq	%rax, %rbx
100000aa3:	movq	88238(%rip), %rsi ## Objc selector ref: clearContents
100000aaa:	movq	%rax, %rdi
100000aad:	callq	*%r15
100000ab0:	movq	88257(%rip), %rdi ## Objc class ref: _OBJC_CLASS_$_NSString
100000ab7:	testb	$1, (%r14)
100000abb:	je	0x100000ac3
100000abd:	movq	16(%r14), %r14
100000ac1:	jmp	0x100000ac6
100000ac3:	incq	%r14
100000ac6:	movq	88211(%rip), %rsi ## Objc selector ref: stringWithUTF8String:
100000acd:	movq	%r14, %rdx
100000ad0:	callq	*83250(%rip) ## Objc message: +[NSString stringWithUTF8String:]
100000ad6:	movq	%rax, %rdi
100000ad9:	callq	0x100012756 ## symbol stub for: _objc_retainAutoreleasedReturnValue
100000ade:	movq	%rax, %r14
100000ae1:	movq	83224(%rip), %rax ## literal pool symbol address: _NSPasteboardTypeString
100000ae8:	movq	(%rax), %rcx
100000aeb:	movq	88182(%rip), %rsi ## Objc selector ref: setString:forType:
100000af2:	movq	%rbx, %rdi
100000af5:	movq	%r14, %rdx
100000af8:	callq	*83210(%rip) ## Objc message: -[%rdi setString:forType:]
100000afe:	movq	83211(%rip), %r15 ## literal pool symbol address: _objc_release
100000b05:	movq	%r14, %rdi
100000b08:	callq	*%r15
100000b0b:	movq	%rbx, %rdi
100000b0e:	movq	%r15, %rax
100000b11:	addq	$8, %rsp
100000b15:	popq	%rbx
100000b16:	popq	%r14
100000b18:	popq	%r15
100000b1a:	popq	%rbp
100000b1b:	jmpq	*%rax
100000b1d:	movq	%rax, %r15
100000b20:	movq	%r14, %rdi
100000b23:	callq	*83175(%rip) ## literal pool symbol address: _objc_release
100000b29:	jmp	0x100000b2e
100000b2b:	movq	%rax, %r15
100000b2e:	movq	%rbx, %rdi
100000b31:	callq	*83161(%rip) ## literal pool symbol address: _objc_release
100000b37:	movq	%r15, %rdi
100000b3a:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100000b3f:	nop
100000b40:	pushq	%rbp
100000b41:	movq	%rsp, %rbp
100000b44:	pushq	%r15
100000b46:	pushq	%r14
100000b48:	pushq	%r12
100000b4a:	pushq	%rbx
100000b4b:	movq	%rsi, %r15
100000b4e:	movq	%rdi, %rbx
100000b51:	movq	%rsi, %rdi
100000b54:	callq	0x10001278c ## symbol stub for: _strlen
100000b59:	cmpq	$-8, %rax
100000b5d:	jae	0x100000bc6
100000b5f:	movq	%rax, %r14
100000b62:	cmpq	$23, %rax
100000b66:	jae	0x100000b78
100000b68:	leal	(%r14,%r14), %eax
100000b6c:	movb	%al, (%rbx)
100000b6e:	incq	%rbx
100000b71:	testq	%r14, %r14
100000b74:	jne	0x100000baa
100000b76:	jmp	0x100000bb8
100000b78:	movq	%r14, %rax
100000b7b:	orq	$7, %rax
100000b7f:	leaq	1(%rax), %rcx
100000b83:	cmpq	$23, %rax
100000b87:	movl	$26, %r12d
100000b8d:	cmovneq	%rcx, %r12
100000b91:	movq	%r12, %rdi
100000b94:	callq	0x100012678 ## symbol stub for: __Znwm
100000b99:	movq	%rax, 16(%rbx)
100000b9d:	incq	%r12
100000ba0:	movq	%r12, (%rbx)
100000ba3:	movq	%r14, 8(%rbx)
100000ba7:	movq	%rax, %rbx
100000baa:	movq	%rbx, %rdi
100000bad:	movq	%r15, %rsi
100000bb0:	movq	%r14, %rdx
100000bb3:	callq	0x100012744 ## symbol stub for: _memmove
100000bb8:	movb	$0, (%rbx,%r14)
100000bbd:	popq	%rbx
100000bbe:	popq	%r12
100000bc0:	popq	%r14
100000bc2:	popq	%r15
100000bc4:	popq	%rbp
100000bc5:	retq
100000bc6:	callq	0x100000bcc
100000bcb:	nop
100000bcc:	pushq	%rbp
100000bcd:	movq	%rsp, %rbp
100000bd0:	leaq	77424(%rip), %rdi ## literal pool for: "basic_string"
100000bd7:	callq	0x100000bdc
100000bdc:	pushq	%rbp
100000bdd:	movq	%rsp, %rbp
100000be0:	pushq	%r14
100000be2:	pushq	%rbx
100000be3:	movq	%rdi, %r14
100000be6:	movl	$16, %edi
100000beb:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
100000bf0:	movq	%rax, %rbx
100000bf3:	movq	%rax, %rdi
100000bf6:	movq	%r14, %rsi
100000bf9:	callq	0x100000c28
100000bfe:	movq	83155(%rip), %rsi ## literal pool symbol address: __ZTISt12length_error
100000c05:	movq	82956(%rip), %rdx ## literal pool symbol address: __ZNSt12length_errorD1Ev
100000c0c:	movq	%rbx, %rdi
100000c0f:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
100000c14:	movq	%rax, %r14
100000c17:	movq	%rbx, %rdi
100000c1a:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
100000c1f:	movq	%r14, %rdi
100000c22:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100000c27:	nop
100000c28:	pushq	%rbp
100000c29:	movq	%rsp, %rbp
100000c2c:	pushq	%rbx
100000c2d:	pushq	%rax
100000c2e:	movq	%rdi, %rbx
100000c31:	callq	0x100012540 ## symbol stub for: __ZNSt11logic_errorC2EPKc
100000c36:	movq	83059(%rip), %rax ## literal pool symbol address: __ZTVSt12length_error
100000c3d:	addq	$16, %rax
100000c41:	movq	%rax, (%rbx)
100000c44:	addq	$8, %rsp
100000c48:	popq	%rbx
100000c49:	popq	%rbp
100000c4a:	retq
100000c4b:	addb	%dl, 72(%rbp)
100000c4e:	movl	%esp, %ebp
100000c50:	testb	$1, (%rdi)
100000c53:	jne	0x100000c57
100000c55:	popq	%rbp
100000c56:	retq
100000c57:	movq	16(%rdi), %rdi
100000c5b:	popq	%rbp
100000c5c:	jmp	0x10001266c ## symbol stub for: __ZdlPv
100000c61:	nop
100000c62:	pushq	%rbp
100000c63:	movq	%rsp, %rbp
100000c66:	subq	$16, %rsp
100000c6a:	leaq	-8(%rbp), %rax
100000c6e:	movq	%rdi, (%rax)
100000c71:	movq	%rax, %rdi
100000c74:	callq	0x10000582e
100000c79:	addq	$16, %rsp
100000c7d:	popq	%rbp
100000c7e:	retq
100000c7f:	nop
100000c80:	pushq	%rbp
100000c81:	movq	%rsp, %rbp
100000c84:	popq	%rbp
100000c85:	jmp	0x10000e82c
100000c8a:	pushq	%rbp
100000c8b:	movq	%rsp, %rbp
100000c8e:	subq	$16, %rsp
100000c92:	leaq	-8(%rbp), %rax
100000c96:	movq	%rdi, (%rax)
100000c99:	movq	%rax, %rdi
100000c9c:	callq	0x1000058a2
100000ca1:	addq	$16, %rsp
100000ca5:	popq	%rbp
100000ca6:	retq
100000ca7:	addb	%dl, 72(%rbp)
100000caa:	movl	%esp, %ebp
100000cac:	pushq	%r14
100000cae:	pushq	%rbx
100000caf:	subq	$48, %rsp
100000cb3:	movq	%rdi, %rbx
100000cb6:	movq	82947(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100000cbd:	movq	(%rax), %rax
100000cc0:	movq	%rax, -24(%rbp)
100000cc4:	callq	0x100012726 ## symbol stub for: _getuid
100000cc9:	movl	%eax, %edi
100000ccb:	callq	0x100012720 ## symbol stub for: _getpwuid
100000cd0:	testq	%rax, %rax
100000cd3:	je	0x100000d06
100000cd5:	addq	$48, %rax
100000cd9:	movq	%rbx, %rdi
100000cdc:	movq	%rax, %rsi
100000cdf:	xorl	%edx, %edx
100000ce1:	callq	0x10000e8e0
100000ce6:	movq	82899(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100000ced:	movq	(%rax), %rax
100000cf0:	cmpq	-24(%rbp), %rax
100000cf4:	jne	0x100000d95
100000cfa:	movq	%rbx, %rax
100000cfd:	addq	$48, %rsp
100000d01:	popq	%rbx
100000d02:	popq	%r14
100000d04:	popq	%rbp
100000d05:	retq
100000d06:	movl	$32, %edi
100000d0b:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
100000d10:	movq	%rax, %rbx
100000d13:	callq	0x1000126ae ## symbol stub for: ___error
100000d18:	movl	(%rax), %r14d
100000d1b:	callq	0x1000125d6 ## symbol stub for: __ZNSt3__115system_categoryEv
100000d20:	movl	$3821301411, %edx
100000d25:	leaq	-64(%rbp), %rcx
100000d29:	movl	%edx, (%rcx)
100000d2b:	movl	$2274781632, %edx
100000d30:	movl	%edx, 4(%rcx)
100000d33:	movl	$903902274, %edx
100000d38:	movl	%edx, 8(%rcx)
100000d3b:	movl	$1825405321, %edx
100000d40:	movl	%edx, 12(%rcx)
100000d43:	movl	$2477788100, %edx
100000d48:	leaq	-48(%rbp), %rsi
100000d4c:	movl	%edx, (%rsi)
100000d4e:	movl	$3825147063, %edx
100000d53:	movl	%edx, 4(%rsi)
100000d56:	movl	$1551962722, %edx
100000d5b:	movl	%edx, 8(%rsi)
100000d5e:	movl	$1823022309, %edx
100000d63:	movl	%edx, 12(%rsi)
100000d66:	movaps	(%rsi), %xmm0
100000d69:	xorps	(%rcx), %xmm0
100000d6c:	movaps	%xmm0, (%rcx)
100000d6f:	movq	%rbx, %rdi
100000d72:	movl	%r14d, %esi
100000d75:	movq	%rax, %rdx
100000d78:	callq	0x100012588 ## symbol stub for: __ZNSt3__112system_errorC1EiRKNS_14error_categoryEPKc
100000d7d:	movq	82684(%rip), %rsi ## literal pool symbol address: __ZTINSt3__112system_errorE
100000d84:	movq	82613(%rip), %rdx ## literal pool symbol address: __ZNSt3__112system_errorD1Ev
100000d8b:	movq	%rbx, %rdi
100000d8e:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
100000d93:	ud2
100000d95:	callq	0x1000126b4 ## symbol stub for: ___stack_chk_fail
100000d9a:	movq	%rax, %r14
100000d9d:	jmp	0x100000dac
100000d9f:	jmp	0x100000da1
100000da1:	movq	%rax, %r14
100000da4:	movq	%rbx, %rdi
100000da7:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
100000dac:	movq	%r14, %rdi
100000daf:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100000db4:	pushq	%rbp
100000db5:	movq	%rsp, %rbp
100000db8:	pushq	%r15
100000dba:	pushq	%r14
100000dbc:	pushq	%r13
100000dbe:	pushq	%r12
100000dc0:	pushq	%rbx
100000dc1:	subq	$728, %rsp
100000dc8:	movq	82673(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100000dcf:	movq	(%rax), %rax
100000dd2:	movq	%rax, -48(%rbp)
100000dd6:	movl	$4207242474, %ecx
100000ddb:	leaq	-768(%rbp), %rax
100000de2:	movl	%ecx, (%rax)
100000de4:	movl	$3825147091, %ecx
100000de9:	movl	%ecx, 4(%rax)
100000dec:	movl	$1551962722, %r12d
100000df2:	movl	%r12d, 8(%rax)
100000df6:	movl	$1823022309, %r13d
100000dfc:	movl	%r13d, 12(%rax)
100000e00:	movl	$2477788100, %r14d
100000e06:	leaq	-64(%rbp), %rcx
100000e0a:	movl	%r14d, (%rcx)
100000e0d:	movl	$3825147063, %r15d
100000e13:	movl	%r15d, 4(%rcx)
100000e17:	movl	%r12d, 8(%rcx)
100000e1b:	movl	%r13d, 12(%rcx)
100000e1f:	movaps	(%rcx), %xmm0
100000e22:	xorps	(%rax), %xmm0
100000e25:	movq	%rdi, %rbx
100000e28:	movaps	%xmm0, (%rax)
100000e2b:	leaq	-744(%rbp), %rsi
100000e32:	movq	%rax, (%rsi)
100000e35:	leaq	-688(%rbp), %rdi
100000e3c:	xorl	%edx, %edx
100000e3e:	callq	0x10000e8e0
100000e43:	leaq	87726(%rip), %rsi
100000e4a:	leaq	-736(%rbp), %rdi
100000e51:	leaq	-688(%rbp), %rdx
100000e58:	callq	0x100001217
100000e5d:	leaq	-640(%rbp), %rdi
100000e64:	leaq	-736(%rbp), %rsi
100000e6b:	movl	$8, %edx
100000e70:	callq	0x100001276
100000e75:	testb	$1, -736(%rbp)
100000e7c:	je	0x100000e8a
100000e7e:	movq	-720(%rbp), %rdi
100000e85:	callq	0x10001266c ## symbol stub for: __ZdlPv
100000e8a:	testb	$1, -688(%rbp)
100000e91:	je	0x100000e9f
100000e93:	movq	-672(%rbp), %rdi
100000e9a:	callq	0x10001266c ## symbol stub for: __ZdlPv
100000e9f:	movq	-640(%rbp), %rax
100000ea6:	movq	-24(%rax), %rax
100000eaa:	leaq	(%rax,%rbp), %rdi
100000eae:	addq	$-640, %rdi
100000eb5:	movl	$5, 36(%rdi)
100000ebc:	movl	32(%rdi), %esi
100000ebf:	callq	0x100012642 ## symbol stub for: __ZNSt3__18ios_base5clearEj
100000ec4:	xorps	%xmm0, %xmm0
100000ec7:	movups	%xmm0, (%rbx)
100000eca:	movq	$0, 16(%rbx)
100000ed2:	leaq	-640(%rbp), %rdi
100000ed9:	movq	%rbx, %rsi
100000edc:	callq	0x100001384
100000ee1:	leaq	82472(%rip), %rax
100000ee8:	leaq	24(%rax), %rcx
100000eec:	leaq	-216(%rbp), %r14
100000ef3:	movq	%rcx, -424(%r14)
100000efa:	addq	$64, %rax
100000efe:	movq	%rax, (%r14)
100000f01:	leaq	-624(%rbp), %rdi
100000f08:	callq	0x100005ac2
100000f0d:	leaq	82508(%rip), %rsi
100000f14:	addq	$8, %rsi
100000f18:	leaq	-640(%rbp), %rdi
100000f1f:	callq	0x100012594 ## symbol stub for: __ZNSt3__113basic_istreamIcNS_11char_traitsIcEEED2Ev
100000f24:	movq	%r14, %rdi
100000f27:	callq	0x100012648 ## symbol stub for: __ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
100000f2c:	movq	82317(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100000f33:	movq	(%rax), %rax
100000f36:	cmpq	-48(%rbp), %rax
100000f3a:	jne	0x100000f51
100000f3c:	movq	%rbx, %rax
100000f3f:	addq	$728, %rsp
100000f46:	popq	%rbx
100000f47:	popq	%r12
100000f49:	popq	%r13
100000f4b:	popq	%r14
100000f4d:	popq	%r15
100000f4f:	popq	%rbp
100000f50:	retq
100000f51:	callq	0x1000126b4 ## symbol stub for: ___stack_chk_fail
100000f56:	movq	%rdx, -656(%rbp)
100000f5d:	movq	%rax, -648(%rbp)
100000f64:	testb	$1, (%rbx)
100000f67:	je	0x100000f82
100000f69:	movq	16(%rbx), %rdi
100000f6d:	callq	0x10001266c ## symbol stub for: __ZdlPv
100000f72:	jmp	0x100000f82
100000f74:	movq	%rdx, -656(%rbp)
100000f7b:	movq	%rax, -648(%rbp)
100000f82:	leaq	-640(%rbp), %rdi
100000f89:	callq	0x100001552
100000f8e:	jmp	0x100000fe8
100000f90:	movq	%rdx, -656(%rbp)
100000f97:	movq	%rax, -648(%rbp)
100000f9e:	testb	$1, -736(%rbp)
100000fa5:	je	0x100000fc3
100000fa7:	movq	-720(%rbp), %rdi
100000fae:	callq	0x10001266c ## symbol stub for: __ZdlPv
100000fb3:	jmp	0x100000fc3
100000fb5:	movq	%rdx, -656(%rbp)
100000fbc:	movq	%rax, -648(%rbp)
100000fc3:	testb	$1, -688(%rbp)
100000fca:	je	0x100000fe8
100000fcc:	movq	-672(%rbp), %rdi
100000fd3:	callq	0x10001266c ## symbol stub for: __ZdlPv
100000fd8:	jmp	0x100000fe8
100000fda:	movq	%rdx, -656(%rbp)
100000fe1:	movq	%rax, -648(%rbp)
100000fe8:	cmpl	$1, -656(%rbp)
100000fef:	jne	0x1000011ff
100000ff5:	movq	-648(%rbp), %rdi
100000ffc:	callq	0x100012690 ## symbol stub for: ___cxa_begin_catch
100001001:	movq	%rax, -648(%rbp)
100001008:	movl	$3018683807, %eax
10000100d:	leaq	-736(%rbp), %rdi
100001014:	movl	%eax, (%rdi)
100001016:	movl	$2409004497, %eax
10000101b:	movl	%eax, 4(%rdi)
10000101e:	movl	$681670151, %eax
100001023:	movl	%eax, 8(%rdi)
100001026:	movl	$164510858, %eax
10000102b:	movl	%eax, 12(%rdi)
10000102e:	movl	$3175773900, %eax
100001033:	movl	%eax, 16(%rdi)
100001036:	movl	$643538126, %eax
10000103b:	movl	%eax, 20(%rdi)
10000103e:	movl	$412966929, %eax
100001043:	movl	%eax, 24(%rdi)
100001046:	movl	$1742941417, %eax
10000104b:	movl	%eax, 28(%rdi)
10000104e:	movl	$1819023441, %eax
100001053:	movl	%eax, 32(%rdi)
100001056:	movl	$2341893987, %eax
10000105b:	movl	%eax, 36(%rdi)
10000105e:	movl	$1205480410, %ecx
100001063:	movl	%ecx, 40(%rdi)
100001066:	movl	$3332547421, %edx
10000106b:	movl	%edx, 44(%rdi)
10000106e:	leaq	-640(%rbp), %rax
100001075:	movl	%r14d, (%rax)
100001078:	movl	%r15d, 4(%rax)
10000107c:	movl	%r12d, 8(%rax)
100001080:	movl	%r13d, 12(%rax)
100001084:	movl	$3660273336, %esi
100001089:	movl	%esi, 16(%rax)
10000108c:	movl	$103805611, %esi
100001091:	movl	%esi, 20(%rax)
100001094:	movl	$2096371062, %esi
100001099:	movl	%esi, 24(%rax)
10000109c:	movl	$143739593, %esi
1000010a1:	movl	%esi, 28(%rax)
1000010a4:	movl	$84555836, %esi
1000010a9:	movl	%esi, 32(%rax)
1000010ac:	movl	$2746618383, %esi
1000010b1:	movl	%esi, 36(%rax)
1000010b4:	movl	%ecx, 40(%rax)
1000010b7:	movl	%edx, 44(%rax)
1000010ba:	movaps	(%rax), %xmm0
1000010bd:	xorps	(%rdi), %xmm0
1000010c0:	movaps	%xmm0, (%rdi)
1000010c3:	movaps	16(%rax), %xmm0
1000010c7:	xorps	16(%rdi), %xmm0
1000010cb:	movaps	%xmm0, 16(%rdi)
1000010cf:	movaps	32(%rax), %xmm0
1000010d3:	xorps	32(%rdi), %xmm0
1000010d7:	movaps	%xmm0, 32(%rdi)
1000010db:	callq	0x10001278c ## symbol stub for: _strlen
1000010e0:	movq	81761(%rip), %rdi ## literal pool symbol address: __ZNSt3__14cerrE
1000010e7:	leaq	-736(%rbp), %rsi
1000010ee:	movq	%rax, %rdx
1000010f1:	callq	0x10000ed82
1000010f6:	movq	%rax, -656(%rbp)
1000010fd:	movq	-648(%rbp), %rdi
100001104:	movq	(%rdi), %rax
100001107:	callq	*16(%rax)
10000110a:	movq	%rax, -648(%rbp)
100001111:	movq	%rax, %rdi
100001114:	callq	0x10001278c ## symbol stub for: _strlen
100001119:	movq	-656(%rbp), %rdi
100001120:	movq	-648(%rbp), %rsi
100001127:	movq	%rax, %rdx
10000112a:	callq	0x10000ed82
10000112f:	movq	%rax, -648(%rbp)
100001136:	movl	$2477788141, %eax
10000113b:	leaq	-688(%rbp), %rdi
100001142:	movl	%eax, (%rdi)
100001144:	movl	%r15d, 4(%rdi)
100001148:	movl	%r12d, 8(%rdi)
10000114c:	movl	%r13d, 12(%rdi)
100001150:	leaq	-640(%rbp), %rax
100001157:	movl	%r14d, (%rax)
10000115a:	movl	%r15d, 4(%rax)
10000115e:	movl	%r12d, 8(%rax)
100001162:	movl	%r13d, 12(%rax)
100001166:	movaps	(%rax), %xmm0
100001169:	xorps	(%rdi), %xmm0
10000116c:	movaps	%xmm0, (%rdi)
10000116f:	callq	0x10001278c ## symbol stub for: _strlen
100001174:	movq	-648(%rbp), %rdi
10000117b:	leaq	-688(%rbp), %rsi
100001182:	movq	%rax, %rdx
100001185:	callq	0x10000ed82
10000118a:	movq	%rax, %rdi
10000118d:	callq	0x1000015a4
100001192:	leaq	-736(%rbp), %rsi
100001199:	movl	%r14d, (%rsi)
10000119c:	movl	%r15d, 4(%rsi)
1000011a0:	movl	%r12d, 8(%rsi)
1000011a4:	movl	%r13d, 12(%rsi)
1000011a8:	leaq	-640(%rbp), %rax
1000011af:	movl	%r14d, (%rax)
1000011b2:	movl	%r15d, 4(%rax)
1000011b6:	movl	%r12d, 8(%rax)
1000011ba:	movl	%r13d, 12(%rax)
1000011be:	movaps	(%rax), %xmm0
1000011c1:	xorps	(%rsi), %xmm0
1000011c4:	movaps	%xmm0, (%rsi)
1000011c7:	movq	%rbx, %rdi
1000011ca:	callq	0x100000b40
1000011cf:	callq	0x100012696 ## symbol stub for: ___cxa_end_catch
1000011d4:	jmp	0x100000f2c
1000011d9:	movq	%rax, -648(%rbp)
1000011e0:	jmp	0x1000011ff
1000011e2:	jmp	0x1000011e6
1000011e4:	jmp	0x1000011e6
1000011e6:	movq	%rax, -648(%rbp)
1000011ed:	callq	0x100012696 ## symbol stub for: ___cxa_end_catch
1000011f2:	jmp	0x1000011ff
1000011f4:	movq	%rax, -648(%rbp)
1000011fb:	testl	%edx, %edx
1000011fd:	jne	0x10000120b
1000011ff:	movq	-648(%rbp), %rdi
100001206:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000120b:	movq	-648(%rbp), %rdi
100001212:	callq	0x100001625
100001217:	pushq	%rbp
100001218:	movq	%rsp, %rbp
10000121b:	pushq	%r14
10000121d:	pushq	%rbx
10000121e:	movq	%rdx, %r14
100001221:	movq	%rdi, %rbx
100001224:	testb	$1, (%rsi)
100001227:	jne	0x100001239
100001229:	movq	16(%rsi), %rax
10000122d:	movq	%rax, 16(%rbx)
100001231:	movups	(%rsi), %xmm0
100001234:	movups	%xmm0, (%rbx)
100001237:	jmp	0x100001249
100001239:	movq	8(%rsi), %rdx
10000123d:	movq	16(%rsi), %rsi
100001241:	movq	%rbx, %rdi
100001244:	callq	0x100006e08
100001249:	movq	%rbx, %rdi
10000124c:	movq	%r14, %rsi
10000124f:	callq	0x100005928
100001254:	movq	%rbx, %rax
100001257:	popq	%rbx
100001258:	popq	%r14
10000125a:	popq	%rbp
10000125b:	retq
10000125c:	movq	%rax, %r14
10000125f:	testb	$1, (%rbx)
100001262:	je	0x10000126d
100001264:	movq	16(%rbx), %rdi
100001268:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000126d:	movq	%r14, %rdi
100001270:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100001275:	nop
100001276:	pushq	%rbp
100001277:	movq	%rsp, %rbp
10000127a:	pushq	%r15
10000127c:	pushq	%r14
10000127e:	pushq	%r13
100001280:	pushq	%r12
100001282:	pushq	%rbx
100001283:	pushq	%rax
100001284:	movl	%edx, %r12d
100001287:	movq	%rsi, %r13
10000128a:	movq	%rdi, %r14
10000128d:	testb	$1, (%rsi)
100001290:	je	0x100001298
100001292:	movq	16(%r13), %r13
100001296:	jmp	0x10000129b
100001298:	incq	%r13
10000129b:	leaq	424(%r14), %rbx
1000012a2:	xorl	%eax, %eax
1000012a4:	movq	%rax, 472(%r14)
1000012ab:	leaq	16(%r14), %r15
1000012af:	leaq	81610(%rip), %rcx
1000012b6:	leaq	24(%rcx), %rdx
1000012ba:	movq	%rdx, (%r14)
1000012bd:	addq	$64, %rcx
1000012c1:	movq	%rcx, 424(%r14)
1000012c8:	movq	%rax, 8(%r14)
1000012cc:	movq	%rbx, %rdi
1000012cf:	movq	%r15, %rsi
1000012d2:	callq	0x10001263c ## symbol stub for: __ZNSt3__18ios_base4initEPv
1000012d7:	movq	$0, 560(%r14)
1000012e2:	movl	$4294967295, 568(%r14)
1000012ed:	leaq	81436(%rip), %rax
1000012f4:	leaq	24(%rax), %rcx
1000012f8:	movq	%rcx, (%r14)
1000012fb:	addq	$64, %rax
1000012ff:	movq	%rax, 424(%r14)
100001306:	movq	%r15, %rdi
100001309:	callq	0x10000ebd4
10000130e:	orl	$8, %r12d
100001312:	movq	%r15, %rdi
100001315:	movq	%r13, %rsi
100001318:	movl	%r12d, %edx
10000131b:	callq	0x10000ea86
100001320:	testq	%rax, %rax
100001323:	jne	0x10000133d
100001325:	movq	(%r14), %rax
100001328:	movq	-24(%rax), %rax
10000132c:	leaq	(%r14,%rax), %rdi
100001330:	movl	32(%r14,%rax), %esi
100001335:	orl	$4, %esi
100001338:	callq	0x100012642 ## symbol stub for: __ZNSt3__18ios_base5clearEj
10000133d:	addq	$8, %rsp
100001341:	popq	%rbx
100001342:	popq	%r12
100001344:	popq	%r13
100001346:	popq	%r14
100001348:	popq	%r15
10000134a:	popq	%rbp
10000134b:	retq
10000134c:	movq	%rax, %r12
10000134f:	jmp	0x100001361
100001351:	movq	%rax, %r12
100001354:	jmp	0x100001374
100001356:	movq	%rax, %r12
100001359:	movq	%r15, %rdi
10000135c:	callq	0x100005ac2
100001361:	leaq	81400(%rip), %rsi
100001368:	addq	$8, %rsi
10000136c:	movq	%r14, %rdi
10000136f:	callq	0x100012594 ## symbol stub for: __ZNSt3__113basic_istreamIcNS_11char_traitsIcEEED2Ev
100001374:	movq	%rbx, %rdi
100001377:	callq	0x100012648 ## symbol stub for: __ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
10000137c:	movq	%r12, %rdi
10000137f:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100001384:	pushq	%rbp
100001385:	movq	%rsp, %rbp
100001388:	pushq	%r15
10000138a:	pushq	%r14
10000138c:	pushq	%r13
10000138e:	pushq	%r12
100001390:	pushq	%rbx
100001391:	subq	$24, %rsp
100001395:	movq	%rsi, %r14
100001398:	movq	%rdi, %rbx
10000139b:	leaq	-41(%rbp), %r15
10000139f:	movq	%r15, %rdi
1000013a2:	movq	%rbx, %rsi
1000013a5:	xorl	%edx, %edx
1000013a7:	callq	0x10001258e ## symbol stub for: __ZNSt3__113basic_istreamIcNS_11char_traitsIcEEE6sentryC1ERS3_b
1000013ac:	cmpb	$1, (%r15)
1000013b0:	jne	0x1000014dd
1000013b6:	testb	$1, (%r14)
1000013ba:	jne	0x1000013c4
1000013bc:	movw	$0, (%r14)
1000013c2:	jmp	0x1000013d3
1000013c4:	movq	16(%r14), %rax
1000013c8:	movb	$0, (%rax)
1000013cb:	movq	$0, 8(%r14)
1000013d3:	movq	(%rbx), %rax
1000013d6:	movq	-24(%rax), %rax
1000013da:	leaq	(%rbx,%rax), %rsi
1000013de:	movq	24(%rbx,%rax), %r13
1000013e3:	cmpq	$1, %r13
1000013e7:	movq	%r13, %r12
1000013ea:	adcq	$0, %r12
1000013ee:	leaq	-56(%rbp), %rdi
1000013f2:	callq	0x10001253a ## symbol stub for: __ZNKSt3__18ios_base6getlocEv
1000013f7:	movq	80978(%rip), %rsi ## literal pool symbol address: __ZNSt3__15ctypeIcE2idE
1000013fe:	leaq	-56(%rbp), %rdi
100001402:	callq	0x100012534 ## symbol stub for: __ZNKSt3__16locale9use_facetERNS0_2idE
100001407:	movq	%rax, %r15
10000140a:	leaq	-56(%rbp), %rdi
10000140e:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
100001413:	testq	%r13, %r13
100001416:	movq	$-9, %rax
10000141d:	cmovleq	%rax, %r12
100001421:	xorl	%r13d, %r13d
100001424:	movq	(%rbx), %rax
100001427:	movq	-24(%rax), %rax
10000142b:	movq	40(%rbx,%rax), %rdi
100001430:	movq	24(%rdi), %rax
100001434:	cmpq	32(%rdi), %rax
100001438:	je	0x10000143f
10000143a:	movzbl	(%rax), %eax
10000143d:	jmp	0x10000144a
10000143f:	movq	(%rdi), %rax
100001442:	callq	*72(%rax)
100001445:	cmpl	$-1, %eax
100001448:	je	0x1000014ae
10000144a:	testb	%al, %al
10000144c:	js	0x10000145e
10000144e:	movq	16(%r15), %rcx
100001452:	movl	%eax, %edx
100001454:	andl	$127, %edx
100001457:	testb	$64, 1(%rcx,%rdx,4)
10000145c:	jne	0x1000014aa
10000145e:	movsbl	%al, %esi
100001461:	movq	%r14, %rdi
100001464:	callq	0x10001257c ## symbol stub for: __ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE9push_backEc
100001469:	movq	(%rbx), %rax
10000146c:	movq	-24(%rax), %rax
100001470:	movq	40(%rbx,%rax), %rdi
100001475:	movq	24(%rdi), %rax
100001479:	cmpq	32(%rdi), %rax
10000147d:	je	0x100001488
10000147f:	incq	%rax
100001482:	movq	%rax, 24(%rdi)
100001486:	jmp	0x10000148e
100001488:	movq	(%rdi), %rax
10000148b:	callq	*80(%rax)
10000148e:	incq	%r13
100001491:	cmpq	%r13, %r12
100001494:	jne	0x100001424
100001496:	movq	(%rbx), %rax
100001499:	movq	-24(%rax), %rcx
10000149d:	movq	$0, 24(%rbx,%rcx)
1000014a6:	xorl	%esi, %esi
1000014a8:	jmp	0x1000014cc
1000014aa:	xorl	%ecx, %ecx
1000014ac:	jmp	0x1000014b3
1000014ae:	movl	$2, %ecx
1000014b3:	movq	(%rbx), %rax
1000014b6:	movq	-24(%rax), %rdx
1000014ba:	movq	$0, 24(%rbx,%rdx)
1000014c3:	leal	4(%rcx), %esi
1000014c6:	testq	%r13, %r13
1000014c9:	cmovnel	%ecx, %esi
1000014cc:	movq	-24(%rax), %rax
1000014d0:	leaq	(%rbx,%rax), %rdi
1000014d4:	orl	32(%rbx,%rax), %esi
1000014d8:	callq	0x100012642 ## symbol stub for: __ZNSt3__18ios_base5clearEj
1000014dd:	movq	%rbx, %rax
1000014e0:	addq	$24, %rsp
1000014e4:	popq	%rbx
1000014e5:	popq	%r12
1000014e7:	popq	%r13
1000014e9:	popq	%r14
1000014eb:	popq	%r15
1000014ed:	popq	%rbp
1000014ee:	retq
1000014ef:	movq	%rax, %r14
1000014f2:	leaq	-56(%rbp), %rdi
1000014f6:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
1000014fb:	jmp	0x100001504
1000014fd:	jmp	0x100001501
1000014ff:	jmp	0x100001501
100001501:	movq	%rax, %r14
100001504:	movq	%r14, %rdi
100001507:	callq	0x100012690 ## symbol stub for: ___cxa_begin_catch
10000150c:	movq	(%rbx), %rax
10000150f:	movq	-24(%rax), %rcx
100001513:	orl	$1, 32(%rbx,%rcx)
100001518:	movq	-24(%rax), %rax
10000151c:	testb	$1, 36(%rbx,%rax)
100001521:	jne	0x100001532
100001523:	callq	0x100012696 ## symbol stub for: ___cxa_end_catch
100001528:	movq	(%rbx), %rax
10000152b:	movl	$1, %esi
100001530:	jmp	0x1000014cc
100001532:	callq	0x1000126a2 ## symbol stub for: ___cxa_rethrow
100001537:	ud2
100001539:	movq	%rax, %rbx
10000153c:	callq	0x100012696 ## symbol stub for: ___cxa_end_catch
100001541:	movq	%rbx, %rdi
100001544:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100001549:	movq	%rax, %rdi
10000154c:	callq	0x100001625
100001551:	nop
100001552:	pushq	%rbp
100001553:	movq	%rsp, %rbp
100001556:	pushq	%r14
100001558:	pushq	%rbx
100001559:	movq	%rdi, %rbx
10000155c:	leaq	80813(%rip), %rax
100001563:	leaq	24(%rax), %rcx
100001567:	movq	%rcx, (%rdi)
10000156a:	leaq	424(%rdi), %r14
100001571:	addq	$64, %rax
100001575:	movq	%rax, 424(%rdi)
10000157c:	addq	$16, %rdi
100001580:	callq	0x100005ac2
100001585:	leaq	80852(%rip), %rsi
10000158c:	addq	$8, %rsi
100001590:	movq	%rbx, %rdi
100001593:	callq	0x100012594 ## symbol stub for: __ZNSt3__113basic_istreamIcNS_11char_traitsIcEEED2Ev
100001598:	movq	%r14, %rdi
10000159b:	popq	%rbx
10000159c:	popq	%r14
10000159e:	popq	%rbp
10000159f:	jmp	0x100012648 ## symbol stub for: __ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
1000015a4:	pushq	%rbp
1000015a5:	movq	%rsp, %rbp
1000015a8:	pushq	%r14
1000015aa:	pushq	%rbx
1000015ab:	subq	$16, %rsp
1000015af:	movq	%rdi, %rbx
1000015b2:	movq	(%rdi), %rax
1000015b5:	movq	-24(%rax), %rsi
1000015b9:	addq	%rdi, %rsi
1000015bc:	leaq	-24(%rbp), %r14
1000015c0:	movq	%r14, %rdi
1000015c3:	callq	0x10001253a ## symbol stub for: __ZNKSt3__18ios_base6getlocEv
1000015c8:	movq	80513(%rip), %rsi ## literal pool symbol address: __ZNSt3__15ctypeIcE2idE
1000015cf:	movq	%r14, %rdi
1000015d2:	callq	0x100012534 ## symbol stub for: __ZNKSt3__16locale9use_facetERNS0_2idE
1000015d7:	movq	(%rax), %rcx
1000015da:	movq	%rax, %rdi
1000015dd:	movl	$10, %esi
1000015e2:	callq	*56(%rcx)
1000015e5:	movl	%eax, %r14d
1000015e8:	leaq	-24(%rbp), %rdi
1000015ec:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
1000015f1:	movsbl	%r14b, %esi
1000015f5:	movq	%rbx, %rdi
1000015f8:	callq	0x1000125a0 ## symbol stub for: __ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE3putEc
1000015fd:	movq	%rbx, %rdi
100001600:	callq	0x1000125a6 ## symbol stub for: __ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE5flushEv
100001605:	movq	%rbx, %rax
100001608:	addq	$16, %rsp
10000160c:	popq	%rbx
10000160d:	popq	%r14
10000160f:	popq	%rbp
100001610:	retq
100001611:	movq	%rax, %rbx
100001614:	leaq	-24(%rbp), %rdi
100001618:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
10000161d:	movq	%rbx, %rdi
100001620:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100001625:	pushq	%rbp
100001626:	movq	%rsp, %rbp
100001629:	callq	0x100012690 ## symbol stub for: ___cxa_begin_catch
10000162e:	callq	0x100012660 ## symbol stub for: __ZSt9terminatev
100001633:	pushq	%rbp
100001634:	movq	%rsp, %rbp
100001637:	pushq	%r15
100001639:	pushq	%r14
10000163b:	pushq	%r13
10000163d:	pushq	%r12
10000163f:	pushq	%rbx
100001640:	subq	$376, %rsp
100001647:	movq	%rsi, %rdx
10000164a:	movq	%rdi, %rbx
10000164d:	movq	80492(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100001654:	movq	(%rax), %rax
100001657:	movq	%rax, -48(%rbp)
10000165b:	movl	$4290936487, %eax
100001660:	leaq	-352(%rbp), %rsi
100001667:	movl	%eax, -208(%rbp)
10000166d:	movl	%eax, (%rsi)
10000166f:	movl	$2245144983, %eax
100001674:	movl	%eax, 4(%rsi)
100001677:	movl	$2095938307, %eax
10000167c:	movl	%eax, 8(%rsi)
10000167f:	movl	$163656136, %eax
100001684:	movl	%eax, 12(%rsi)
100001687:	movl	$2823697113, %eax
10000168c:	movl	%eax, 16(%rsi)
10000168f:	movl	$1768738955, %eax
100001694:	movl	%eax, 20(%rsi)
100001697:	movl	$311517464, %eax
10000169c:	movl	%eax, 24(%rsi)
10000169f:	movl	$1908762557, %eax
1000016a4:	movl	%eax, 28(%rsi)
1000016a7:	movl	$623926604, %eax
1000016ac:	movl	%eax, 32(%rsi)
1000016af:	movl	$3620632443, %eax
1000016b4:	movl	%eax, 36(%rsi)
1000016b7:	movl	$649485301, %eax
1000016bc:	movl	%eax, 40(%rsi)
1000016bf:	movl	$3867200820, %eax
1000016c4:	movl	%eax, 44(%rsi)
1000016c7:	movl	$3932375069, %eax
1000016cc:	movl	%eax, 48(%rsi)
1000016cf:	movl	$1808428599, %eax
1000016d4:	movl	%eax, 52(%rsi)
1000016d7:	movl	$2847126862, %ecx
1000016dc:	movl	$1827063745, %edi
1000016e1:	movl	$2477788100, %r13d
1000016e7:	leaq	-176(%rbp), %rax
1000016ee:	movl	%r13d, (%rax)
1000016f1:	movl	$3825147063, %r8d
1000016f7:	movl	%r8d, -224(%rbp)
1000016fe:	movl	%r8d, 4(%rax)
100001702:	movl	$1551962722, %r12d
100001708:	movl	%r12d, 8(%rax)
10000170c:	movl	$1823022309, %r8d
100001712:	movl	%r8d, -184(%rbp)
100001719:	movl	%r8d, 12(%rax)
10000171d:	movl	$3660273336, %r8d
100001723:	movl	%r8d, -204(%rbp)
10000172a:	movl	%r8d, 16(%rax)
10000172e:	movl	$103805611, %r8d
100001734:	movl	%r8d, -200(%rbp)
10000173b:	movl	%r8d, 20(%rax)
10000173f:	movl	$2096371062, %r8d
100001745:	movl	%r8d, -196(%rbp)
10000174c:	movl	%r8d, 24(%rax)
100001750:	movl	$143739593, %r8d
100001756:	movl	%r8d, -192(%rbp)
10000175d:	movl	%r8d, 28(%rax)
100001761:	movl	$84555836, %r8d
100001767:	movl	%r8d, -220(%rbp)
10000176e:	movl	%r8d, 32(%rax)
100001772:	movl	$2746618383, %r8d
100001778:	movl	%r8d, -216(%rbp)
10000177f:	movl	%r8d, 36(%rax)
100001783:	movl	$1205480410, %r8d
100001789:	movl	%r8d, -212(%rbp)
100001790:	movl	%r8d, 40(%rax)
100001794:	movl	$3332547421, %r15d
10000179a:	movl	%r15d, 44(%rax)
10000179e:	movl	$2332517680, %r8d
1000017a4:	movl	%r8d, 48(%rax)
1000017a8:	movl	$1240076099, %r8d
1000017ae:	movl	%r8d, 52(%rax)
1000017b2:	movl	%ecx, 56(%rsi)
1000017b5:	movl	%ecx, 56(%rax)
1000017b8:	movl	%edi, 60(%rsi)
1000017bb:	movl	%edi, 60(%rax)
1000017be:	xorps	%xmm0, %xmm0
1000017c1:	movups	%xmm0, (%rbx)
1000017c4:	movq	$0, 16(%rbx)
1000017cc:	movaps	(%rax), %xmm0
1000017cf:	xorps	(%rsi), %xmm0
1000017d2:	movaps	%xmm0, (%rsi)
1000017d5:	movaps	16(%rax), %xmm0
1000017d9:	xorps	16(%rsi), %xmm0
1000017dd:	movaps	%xmm0, 16(%rsi)
1000017e1:	movaps	32(%rax), %xmm0
1000017e5:	xorps	32(%rsi), %xmm0
1000017e9:	movaps	%xmm0, 32(%rsi)
1000017ed:	movaps	48(%rax), %xmm0
1000017f1:	xorps	48(%rsi), %xmm0
1000017f5:	movaps	%xmm0, 48(%rsi)
1000017f9:	leaq	-280(%rbp), %rdi
100001800:	callq	0x100012654 ## symbol stub for: __ZNSt3__1plIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_12basic_stringIT_T0_T1_EEPKS6_RKS9_
100001805:	movl	$3889703910, %eax
10000180a:	leaq	-416(%rbp), %r14
100001811:	movl	%eax, (%r14)
100001814:	movl	$3649858755, %eax
100001819:	movl	%eax, 4(%r14)
10000181d:	movl	$737033549, %eax
100001822:	movl	%eax, 8(%r14)
100001826:	movl	$499546004, %eax
10000182b:	movl	%eax, 12(%r14)
10000182f:	movl	$2873370583, %eax
100001834:	movl	%eax, 16(%r14)
100001838:	movl	$2000716740, %eax
10000183d:	movl	%eax, 20(%r14)
100001841:	movl	$327514631, %eax
100001846:	movl	%eax, 24(%r14)
10000184a:	movl	$1727554726, %eax
10000184f:	movl	%eax, 28(%r14)
100001853:	movl	$1680168794, %eax
100001858:	movl	%eax, 32(%r14)
10000185c:	movl	$3264838527, %eax
100001861:	movl	%eax, 36(%r14)
100001865:	movl	$1202603453, %eax
10000186a:	movl	%eax, 40(%r14)
10000186e:	leaq	-176(%rbp), %rax
100001875:	movl	%r13d, -188(%rbp)
10000187c:	movl	%r13d, (%rax)
10000187f:	movl	-224(%rbp), %r13d
100001886:	movl	%r13d, 4(%rax)
10000188a:	movl	%r12d, -180(%rbp)
100001891:	movl	%r12d, 8(%rax)
100001895:	movl	-184(%rbp), %ecx
10000189b:	movl	%ecx, 12(%rax)
10000189e:	movl	-204(%rbp), %ecx
1000018a4:	movl	%ecx, 16(%rax)
1000018a7:	movl	-200(%rbp), %ecx
1000018ad:	movl	%ecx, 20(%rax)
1000018b0:	movl	-196(%rbp), %ecx
1000018b6:	movl	%ecx, 24(%rax)
1000018b9:	movl	-192(%rbp), %ecx
1000018bf:	movl	%ecx, 28(%rax)
1000018c2:	movl	-220(%rbp), %ecx
1000018c8:	movl	%ecx, 32(%rax)
1000018cb:	movl	-216(%rbp), %ecx
1000018d1:	movl	%ecx, 36(%rax)
1000018d4:	movl	-212(%rbp), %ecx
1000018da:	movl	%ecx, 40(%rax)
1000018dd:	movl	%r15d, 44(%r14)
1000018e1:	movl	%r15d, 44(%rax)
1000018e5:	movaps	(%rax), %xmm0
1000018e8:	xorps	(%r14), %xmm0
1000018ec:	movaps	%xmm0, (%r14)
1000018f0:	movaps	16(%rax), %xmm0
1000018f4:	xorps	16(%r14), %xmm0
1000018f9:	movaps	%xmm0, 16(%r14)
1000018fe:	movaps	32(%rax), %xmm0
100001902:	xorps	32(%r14), %xmm0
100001907:	movaps	%xmm0, 32(%r14)
10000190c:	movq	%r14, %rdi
10000190f:	callq	0x10001278c ## symbol stub for: _strlen
100001914:	leaq	-280(%rbp), %rdi
10000191b:	movq	%r14, %rsi
10000191e:	movq	%rax, %rdx
100001921:	callq	0x10001256a ## symbol stub for: __ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendEPKcm
100001926:	movq	16(%rax), %rcx
10000192a:	movq	%rcx, -240(%rbp)
100001931:	movups	(%rax), %xmm0
100001934:	movaps	%xmm0, -256(%rbp)
10000193b:	xorps	%xmm0, %xmm0
10000193e:	movups	%xmm0, (%rax)
100001941:	movq	$0, 16(%rax)
100001949:	testb	$1, -256(%rbp)
100001950:	je	0x10000195b
100001952:	movq	-240(%rbp), %rdi
100001959:	jmp	0x100001962
10000195b:	leaq	-255(%rbp), %rdi
100001962:	movl	-188(%rbp), %r12d
100001969:	movl	-180(%rbp), %ecx
10000196f:	movl	$2477788086, %eax
100001974:	leaq	-368(%rbp), %rsi
10000197b:	movl	%eax, (%rsi)
10000197d:	movl	%r13d, 4(%rsi)
100001981:	movl	%ecx, 8(%rsi)
100001984:	movl	-184(%rbp), %edx
10000198a:	movl	%edx, 12(%rsi)
10000198d:	leaq	-176(%rbp), %rax
100001994:	movl	%r12d, (%rax)
100001997:	movl	%r13d, 4(%rax)
10000199b:	movl	%ecx, 8(%rax)
10000199e:	movl	%edx, 12(%rax)
1000019a1:	movaps	(%rax), %xmm0
1000019a4:	xorps	(%rsi), %xmm0
1000019a7:	movaps	%xmm0, (%rsi)
1000019aa:	callq	0x100012762 ## symbol stub for: _popen
1000019af:	movq	%rax, %r14
1000019b2:	testq	%rax, %rax
1000019b5:	je	0x100001a71
1000019bb:	testb	$1, (%rbx)
1000019be:	jne	0x1000019c7
1000019c0:	movw	$0, (%rbx)
1000019c5:	jmp	0x1000019d6
1000019c7:	movq	16(%rbx), %rax
1000019cb:	movb	$0, (%rax)
1000019ce:	movq	$0, 8(%rbx)
1000019d6:	leaq	-176(%rbp), %r15
1000019dd:	movq	%r15, %rdi
1000019e0:	movl	$128, %esi
1000019e5:	movq	%r14, %rdx
1000019e8:	callq	0x1000126e4 ## symbol stub for: _fgets
1000019ed:	testq	%rax, %rax
1000019f0:	je	0x100001a0a
1000019f2:	movq	%r15, %rdi
1000019f5:	callq	0x10001278c ## symbol stub for: _strlen
1000019fa:	movq	%rbx, %rdi
1000019fd:	movq	%r15, %rsi
100001a00:	movq	%rax, %rdx
100001a03:	callq	0x10001256a ## symbol stub for: __ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendEPKcm
100001a08:	jmp	0x1000019dd
100001a0a:	movq	%r14, %rdi
100001a0d:	callq	0x10001275c ## symbol stub for: _pclose
100001a12:	movl	%eax, %r15d
100001a15:	testb	$1, -256(%rbp)
100001a1c:	je	0x100001a2a
100001a1e:	movq	-240(%rbp), %rdi
100001a25:	callq	0x10001266c ## symbol stub for: __ZdlPv
100001a2a:	testb	$1, -280(%rbp)
100001a31:	je	0x100001a3f
100001a33:	movq	-264(%rbp), %rdi
100001a3a:	callq	0x10001266c ## symbol stub for: __ZdlPv
100001a3f:	testl	%r15d, %r15d
100001a42:	jne	0x100001b03
100001a48:	movq	79473(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100001a4f:	movq	(%rax), %rax
100001a52:	cmpq	-48(%rbp), %rax
100001a56:	jne	0x100001c21
100001a5c:	movq	%rbx, %rax
100001a5f:	addq	$376, %rsp
100001a66:	popq	%rbx
100001a67:	popq	%r12
100001a69:	popq	%r13
100001a6b:	popq	%r14
100001a6d:	popq	%r15
100001a6f:	popq	%rbp
100001a70:	retq
100001a71:	movl	$32, %edi
100001a76:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
100001a7b:	movq	%rax, %r14
100001a7e:	callq	0x1000126ae ## symbol stub for: ___error
100001a83:	movl	(%rax), %r15d
100001a86:	callq	0x1000125d6 ## symbol stub for: __ZNSt3__115system_categoryEv
100001a8b:	movl	$4139803828, %edx
100001a90:	leaq	-368(%rbp), %rcx
100001a97:	movl	%edx, (%rcx)
100001a99:	movl	$2191080665, %edx
100001a9e:	movl	%edx, 4(%rcx)
100001aa1:	movl	$954498571, %edx
100001aa6:	movl	%edx, 8(%rcx)
100001aa9:	movl	-184(%rbp), %edi
100001aaf:	movl	%edi, 12(%rcx)
100001ab2:	leaq	-176(%rbp), %rdx
100001ab9:	movl	-188(%rbp), %esi
100001abf:	movl	%esi, (%rdx)
100001ac1:	movl	%r13d, 4(%rdx)
100001ac5:	movl	-180(%rbp), %esi
100001acb:	movl	%esi, 8(%rdx)
100001ace:	movl	%edi, 12(%rdx)
100001ad1:	movaps	(%rdx), %xmm0
100001ad4:	xorps	(%rcx), %xmm0
100001ad7:	movaps	%xmm0, (%rcx)
100001ada:	movq	%r14, %rdi
100001add:	movl	%r15d, %esi
100001ae0:	movq	%rax, %rdx
100001ae3:	callq	0x100012588 ## symbol stub for: __ZNSt3__112system_errorC1EiRKNS_14error_categoryEPKc
100001ae8:	movq	79249(%rip), %rsi ## literal pool symbol address: __ZTINSt3__112system_errorE
100001aef:	movq	79178(%rip), %rdx ## literal pool symbol address: __ZNSt3__112system_errorD1Ev
100001af6:	movq	%r14, %rdi
100001af9:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
100001afe:	jmp	0x100001c1f
100001b03:	movl	$16, %edi
100001b08:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
100001b0d:	movq	%rax, %r14
100001b10:	movl	-208(%rbp), %eax
100001b16:	movl	%eax, -352(%rbp)
100001b1c:	movl	$2325641879, %eax
100001b21:	movl	%eax, -348(%rbp)
100001b27:	movl	$2095413006, %eax
100001b2c:	movl	%eax, -344(%rbp)
100001b32:	movl	$81622418, %eax
100001b37:	movl	%eax, -340(%rbp)
100001b3d:	movl	$3008574360, %eax
100001b42:	movl	%eax, -336(%rbp)
100001b48:	movl	$1766642399, %eax
100001b4d:	movl	%eax, -332(%rbp)
100001b53:	movl	$2094297106, %eax
100001b58:	movl	%eax, -328(%rbp)
100001b5e:	movl	-192(%rbp), %edx
100001b64:	movl	%edx, -324(%rbp)
100001b6a:	leaq	-176(%rbp), %rax
100001b71:	movl	%r12d, (%rax)
100001b74:	movl	%r13d, 4(%rax)
100001b78:	movl	-180(%rbp), %ecx
100001b7e:	movl	%ecx, 8(%rax)
100001b81:	movl	-184(%rbp), %ecx
100001b87:	movl	%ecx, 12(%rax)
100001b8a:	movl	-204(%rbp), %ecx
100001b90:	movl	%ecx, 16(%rax)
100001b93:	movl	-200(%rbp), %ecx
100001b99:	movl	%ecx, 20(%rax)
100001b9c:	movl	-196(%rbp), %ecx
100001ba2:	movl	%ecx, 24(%rax)
100001ba5:	movl	%edx, 28(%rax)
100001ba8:	movaps	(%rax), %xmm0
100001bab:	xorps	-352(%rbp), %xmm0
100001bb2:	movaps	%xmm0, -352(%rbp)
100001bb9:	movaps	16(%rax), %xmm0
100001bbd:	xorps	-336(%rbp), %xmm0
100001bc4:	movaps	%xmm0, -336(%rbp)
100001bcb:	leaq	-176(%rbp), %rdi
100001bd2:	movl	%r15d, %esi
100001bd5:	callq	0x10001264e ## symbol stub for: __ZNSt3__19to_stringEi
100001bda:	leaq	-416(%rbp), %rdi
100001be1:	leaq	-352(%rbp), %rsi
100001be8:	leaq	-176(%rbp), %rdx
100001bef:	callq	0x100001cec
100001bf4:	movb	$1, %r12b
100001bf7:	leaq	-416(%rbp), %rsi
100001bfe:	movq	%r14, %rdi
100001c01:	callq	0x10001254c ## symbol stub for: __ZNSt13runtime_errorC1ERKNSt3__112basic_stringIcNS0_11char_traitsIcEENS0_9allocatorIcEEEE
100001c06:	xorl	%r12d, %r12d
100001c09:	movq	78968(%rip), %rsi ## literal pool symbol address: __ZTISt13runtime_error
100001c10:	movq	78857(%rip), %rdx ## literal pool symbol address: __ZNSt13runtime_errorD1Ev
100001c17:	movq	%r14, %rdi
100001c1a:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
100001c1f:	ud2
100001c21:	callq	0x1000126b4 ## symbol stub for: ___stack_chk_fail
100001c26:	movq	%rax, %r15
100001c29:	testb	$1, -416(%rbp)
100001c30:	je	0x100001c3e
100001c32:	movq	-400(%rbp), %rdi
100001c39:	callq	0x10001266c ## symbol stub for: __ZdlPv
100001c3e:	testb	$1, -176(%rbp)
100001c45:	je	0x100001c53
100001c47:	movq	-160(%rbp), %rdi
100001c4e:	callq	0x10001266c ## symbol stub for: __ZdlPv
100001c53:	testb	%r12b, %r12b
100001c56:	jne	0x100001c7b
100001c58:	jmp	0x100001cd6
100001c5a:	movq	%rax, %r15
100001c5d:	testb	$1, -176(%rbp)
100001c64:	je	0x100001c7b
100001c66:	movq	-160(%rbp), %rdi
100001c6d:	callq	0x10001266c ## symbol stub for: __ZdlPv
100001c72:	jmp	0x100001c7b
100001c74:	jmp	0x100001c92
100001c76:	jmp	0x100001c85
100001c78:	movq	%rax, %r15
100001c7b:	movq	%r14, %rdi
100001c7e:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
100001c83:	jmp	0x100001cd6
100001c85:	movq	%rax, %r15
100001c88:	movq	%r14, %rdi
100001c8b:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
100001c90:	jmp	0x100001cac
100001c92:	movq	%rax, %r15
100001c95:	jmp	0x100001cac
100001c97:	movq	%rax, %r15
100001c9a:	jmp	0x100001cc1
100001c9c:	movq	%rax, %r15
100001c9f:	jmp	0x100001cd6
100001ca1:	movq	%rax, %r15
100001ca4:	movq	%r14, %rdi
100001ca7:	callq	0x10001275c ## symbol stub for: _pclose
100001cac:	testb	$1, -256(%rbp)
100001cb3:	je	0x100001cc1
100001cb5:	movq	-240(%rbp), %rdi
100001cbc:	callq	0x10001266c ## symbol stub for: __ZdlPv
100001cc1:	testb	$1, -280(%rbp)
100001cc8:	je	0x100001cd6
100001cca:	movq	-264(%rbp), %rdi
100001cd1:	callq	0x10001266c ## symbol stub for: __ZdlPv
100001cd6:	testb	$1, (%rbx)
100001cd9:	je	0x100001ce4
100001cdb:	movq	16(%rbx), %rdi
100001cdf:	callq	0x10001266c ## symbol stub for: __ZdlPv
100001ce4:	movq	%r15, %rdi
100001ce7:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100001cec:	pushq	%rbp
100001ced:	movq	%rsp, %rbp
100001cf0:	pushq	%r15
100001cf2:	pushq	%r14
100001cf4:	pushq	%rbx
100001cf5:	pushq	%rax
100001cf6:	movq	%rdx, %rbx
100001cf9:	movq	%rsi, %r14
100001cfc:	movq	%rdi, %r15
100001cff:	movq	%rsi, %rdi
100001d02:	callq	0x10001278c ## symbol stub for: _strlen
100001d07:	movq	%rbx, %rdi
100001d0a:	xorl	%esi, %esi
100001d0c:	movq	%r14, %rdx
100001d0f:	movq	%rax, %rcx
100001d12:	callq	0x100012570 ## symbol stub for: __ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6insertEmPKcm
100001d17:	movq	16(%rax), %rcx
100001d1b:	movq	%rcx, 16(%r15)
100001d1f:	movups	(%rax), %xmm0
100001d22:	movups	%xmm0, (%r15)
100001d26:	xorps	%xmm0, %xmm0
100001d29:	movups	%xmm0, (%rax)
100001d2c:	movq	$0, 16(%rax)
100001d34:	movq	%r15, %rax
100001d37:	addq	$8, %rsp
100001d3b:	popq	%rbx
100001d3c:	popq	%r14
100001d3e:	popq	%r15
100001d40:	popq	%rbp
100001d41:	retq
100001d42:	pushq	%rbp
100001d43:	movq	%rsp, %rbp
100001d46:	pushq	%r15
100001d48:	pushq	%r14
100001d4a:	pushq	%rbx
100001d4b:	subq	$104, %rsp
100001d4f:	movq	%rdi, %rbx
100001d52:	movzbl	83951(%rip), %esi
100001d59:	testb	$1, %sil
100001d5d:	je	0x100001d68
100001d5f:	movq	83946(%rip), %rsi
100001d66:	jmp	0x100001d6a
100001d68:	shrl	%esi
100001d6a:	addq	$6, %rsi
100001d6e:	leaq	-96(%rbp), %r14
100001d72:	movq	%r14, %rdi
100001d75:	callq	0x10000685a
100001d7a:	movq	(%r14), %rax
100001d7d:	movq	8(%r14), %rcx
100001d81:	subq	%rax, %rcx
100001d84:	leaq	-120(%rbp), %r14
100001d88:	movq	%rax, (%r14)
100001d8b:	movq	%rcx, 8(%r14)
100001d8f:	movq	$0, 16(%r14)
100001d97:	leaq	-48(%rbp), %rsi
100001d9b:	movl	$3710385875, (%rsi)
100001da1:	movq	%r14, %rdi
100001da4:	callq	0x1000069f6
100001da9:	roll	$22, %eax
100001dac:	leaq	-72(%rbp), %rsi
100001db0:	movl	%eax, (%rsi)
100001db2:	movq	%r14, %rdi
100001db5:	callq	0x100006900
100001dba:	imull	$1284865837, 16(%r14), %eax
100001dc2:	addl	$1140654204, %eax
100001dc7:	movzbl	%al, %r15d
100001dcb:	leaq	-72(%rbp), %rsi
100001dcf:	movl	%r15d, (%rsi)
100001dd2:	movq	%r14, %rdi
100001dd5:	callq	0x1000069f6
100001dda:	movl	%eax, %edx
100001ddc:	movl	%r15d, %ecx
100001ddf:	rolb	%cl, %dl
100001de1:	testb	$7, %r15b
100001de5:	movzbl	%dl, %ecx
100001de8:	cmovel	%eax, %ecx
100001deb:	leaq	-48(%rbp), %rsi
100001def:	movb	%cl, (%rsi)
100001df1:	movq	%r14, %rdi
100001df4:	callq	0x1000069fe
100001df9:	leaq	83784(%rip), %rsi
100001e00:	leaq	-120(%rbp), %rdi
100001e04:	callq	0x100001f84
100001e09:	movq	-96(%rbp), %r14
100001e0d:	movq	-88(%rbp), %r15
100001e11:	subq	%r14, %r15
100001e14:	je	0x100001e77
100001e16:	leaq	(%r15,%r15), %rsi
100001e1a:	leaq	-48(%rbp), %rdi
100001e1e:	xorl	%edx, %edx
100001e20:	callq	0x100006af4
100001e25:	leaq	-47(%rbp), %rax
100001e29:	xorl	%ecx, %ecx
100001e2b:	leaq	83358(%rip), %rdx
100001e32:	testb	$1, -48(%rbp)
100001e36:	movq	%rax, %rsi
100001e39:	je	0x100001e3f
100001e3b:	movq	-32(%rbp), %rsi
100001e3f:	movzbl	(%r14,%rcx), %edi
100001e44:	andl	$15, %edi
100001e47:	movb	(%rdi,%rdx), %dil
100001e4b:	movb	%dil, (%rsi,%rcx,2)
100001e4f:	testb	$1, -48(%rbp)
100001e53:	movq	%rax, %rsi
100001e56:	je	0x100001e5c
100001e58:	movq	-32(%rbp), %rsi
100001e5c:	movzbl	(%r14,%rcx), %edi
100001e61:	shrl	$4, %edi
100001e64:	movb	(%rdi,%rdx), %dil
100001e68:	movb	%dil, 1(%rsi,%rcx,2)
100001e6d:	incq	%rcx
100001e70:	cmpq	%rcx, %r15
100001e73:	jne	0x100001e32
100001e75:	jmp	0x100001e86
100001e77:	xorps	%xmm0, %xmm0
100001e7a:	movaps	%xmm0, -48(%rbp)
100001e7e:	movq	$0, -32(%rbp)
100001e86:	leaq	-72(%rbp), %rdi
100001e8a:	leaq	-48(%rbp), %rsi
100001e8e:	callq	0x100001633
100001e93:	leaq	83254(%rip), %rsi
100001e9a:	leaq	-72(%rbp), %rdx
100001e9e:	movq	%rbx, %rdi
100001ea1:	callq	0x1000021be
100001ea6:	testb	$1, -72(%rbp)
100001eaa:	je	0x100001eb5
100001eac:	movq	-56(%rbp), %rdi
100001eb0:	callq	0x10001266c ## symbol stub for: __ZdlPv
100001eb5:	testb	$1, -48(%rbp)
100001eb9:	je	0x100001ec4
100001ebb:	movq	-32(%rbp), %rdi
100001ebf:	callq	0x10001266c ## symbol stub for: __ZdlPv
100001ec4:	movq	-96(%rbp), %rdi
100001ec8:	testq	%rdi, %rdi
100001ecb:	je	0x100001ed6
100001ecd:	movq	%rdi, -88(%rbp)
100001ed1:	callq	0x10001266c ## symbol stub for: __ZdlPv
100001ed6:	movq	%rbx, %rax
100001ed9:	addq	$104, %rsp
100001edd:	popq	%rbx
100001ede:	popq	%r14
100001ee0:	popq	%r15
100001ee2:	popq	%rbp
100001ee3:	retq
100001ee4:	jmp	0x100001f0e
100001ee6:	movq	%rax, %rbx
100001ee9:	testb	$1, -72(%rbp)
100001eed:	je	0x100001efd
100001eef:	movq	-56(%rbp), %rdi
100001ef3:	callq	0x10001266c ## symbol stub for: __ZdlPv
100001ef8:	jmp	0x100001efd
100001efa:	movq	%rax, %rbx
100001efd:	testb	$1, -48(%rbp)
100001f01:	je	0x100001f11
100001f03:	movq	-32(%rbp), %rdi
100001f07:	callq	0x10001266c ## symbol stub for: __ZdlPv
100001f0c:	jmp	0x100001f11
100001f0e:	movq	%rax, %rbx
100001f11:	movq	-96(%rbp), %rdi
100001f15:	testq	%rdi, %rdi
100001f18:	je	0x100001f23
100001f1a:	movq	%rdi, -88(%rbp)
100001f1e:	callq	0x10001266c ## symbol stub for: __ZdlPv
100001f23:	movq	%rbx, %rdi
100001f26:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100001f2b:	nop
100001f2c:	pushq	%rbp
100001f2d:	movq	%rsp, %rbp
100001f30:	pushq	%r14
100001f32:	pushq	%rbx
100001f33:	subq	$16, %rsp
100001f37:	movq	%rdi, %rbx
100001f3a:	imull	$1284865837, 16(%rdi), %eax
100001f41:	addl	$1140654204, %eax
100001f46:	movzbl	%al, %r14d
100001f4a:	xorl	%r14d, %esi
100001f4d:	leaq	-24(%rbp), %rax
100001f51:	movl	%esi, (%rax)
100001f53:	movq	%rax, %rsi
100001f56:	callq	0x1000069f6
100001f5b:	movl	%eax, %edx
100001f5d:	movl	%r14d, %ecx
100001f60:	rolb	%cl, %dl
100001f62:	testb	$7, %r14b
100001f66:	movzbl	%dl, %ecx
100001f69:	cmovel	%eax, %ecx
100001f6c:	leaq	-17(%rbp), %rsi
100001f70:	movb	%cl, (%rsi)
100001f72:	movq	%rbx, %rdi
100001f75:	callq	0x1000069fe
100001f7a:	addq	$16, %rsp
100001f7e:	popq	%rbx
100001f7f:	popq	%r14
100001f81:	popq	%rbp
100001f82:	retq
100001f83:	nop
100001f84:	pushq	%rbp
100001f85:	movq	%rsp, %rbp
100001f88:	pushq	%r15
100001f8a:	pushq	%r14
100001f8c:	pushq	%r13
100001f8e:	pushq	%r12
100001f90:	pushq	%rbx
100001f91:	subq	$88, %rsp
100001f95:	movq	%rsi, %r14
100001f98:	movq	%rdi, %rbx
100001f9b:	movq	78110(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100001fa2:	movq	(%rax), %rax
100001fa5:	movq	%rax, -48(%rbp)
100001fa9:	movzbl	(%rsi), %r15d
100001fad:	testb	$1, %r15b
100001fb1:	je	0x100001fbd
100001fb3:	movq	8(%r14), %r15
100001fb7:	movq	16(%r14), %r14
100001fbb:	jmp	0x100001fc3
100001fbd:	incq	%r14
100001fc0:	shrl	%r15d
100001fc3:	movq	16(%rbx), %rax
100001fc7:	movq	%rax, -88(%rbp)
100001fcb:	testq	%r15, %r15
100001fce:	je	0x10000202f
100001fd0:	xorl	%r12d, %r12d
100001fd3:	movzbl	(%r14,%r12), %eax
100001fd8:	testl	%eax, %eax
100001fda:	je	0x10000208f
100001fe0:	imull	$1284865837, 16(%rbx), %ecx
100001fe7:	addl	$1140654204, %ecx
100001fed:	movzbl	%cl, %r13d
100001ff1:	xorl	%r13d, %eax
100001ff4:	movl	%eax, -80(%rbp)
100001ff7:	movq	%rbx, %rdi
100001ffa:	leaq	-80(%rbp), %rsi
100001ffe:	callq	0x1000069f6
100002003:	movl	%eax, %edx
100002005:	movl	%r13d, %ecx
100002008:	rolb	%cl, %dl
10000200a:	testb	$7, %r13b
10000200e:	movzbl	%dl, %ecx
100002011:	cmovel	%eax, %ecx
100002014:	movb	%cl, -128(%rbp)
100002017:	movq	%rbx, %rdi
10000201a:	leaq	-128(%rbp), %rsi
10000201e:	callq	0x1000069fe
100002023:	incq	%r12
100002026:	cmpq	%r12, %r15
100002029:	jne	0x100001fd3
10000202b:	movq	16(%rbx), %rax
10000202f:	imull	$1284865837, %eax, %eax
100002035:	addl	$1140654204, %eax
10000203a:	movzbl	%al, %r14d
10000203e:	leaq	-80(%rbp), %rsi
100002042:	movl	%r14d, (%rsi)
100002045:	movq	%rbx, %rdi
100002048:	callq	0x1000069f6
10000204d:	movl	%eax, %edx
10000204f:	movl	%r14d, %ecx
100002052:	rolb	%cl, %dl
100002054:	testb	$7, %r14b
100002058:	movzbl	%dl, %ecx
10000205b:	cmovel	%eax, %ecx
10000205e:	leaq	-128(%rbp), %rsi
100002062:	movb	%cl, (%rsi)
100002064:	movq	%rbx, %rdi
100002067:	callq	0x1000069fe
10000206c:	movq	77901(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100002073:	movq	(%rax), %rax
100002076:	cmpq	-48(%rbp), %rax
10000207a:	jne	0x100002164
100002080:	addq	$88, %rsp
100002084:	popq	%rbx
100002085:	popq	%r12
100002087:	popq	%r13
100002089:	popq	%r14
10000208b:	popq	%r15
10000208d:	popq	%rbp
10000208e:	retq
10000208f:	movl	$32, %edi
100002094:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
100002099:	movq	%rax, %r14
10000209c:	callq	0x1000125d6 ## symbol stub for: __ZNSt3__115system_categoryEv
1000020a1:	movl	$4073088429, %edx
1000020a6:	leaq	-128(%rbp), %rcx
1000020aa:	movl	%edx, (%rcx)
1000020ac:	movl	$3281745371, %edx
1000020b1:	movl	%edx, 4(%rcx)
1000020b4:	movl	$786463233, %edx
1000020b9:	movl	%edx, 8(%rcx)
1000020bc:	movl	$165511044, %edx
1000020c1:	movl	%edx, 12(%rcx)
1000020c4:	movl	$3660273354, %edx
1000020c9:	movl	%edx, 16(%rcx)
1000020cc:	movl	$103805611, %edx
1000020d1:	movl	%edx, 20(%rcx)
1000020d4:	movl	$2096371062, %esi
1000020d9:	movl	%esi, 24(%rcx)
1000020dc:	movl	$143739593, %edi
1000020e1:	movl	%edi, 28(%rcx)
1000020e4:	movl	$2477788100, %r8d
1000020ea:	leaq	-80(%rbp), %r9
1000020ee:	movl	%r8d, (%r9)
1000020f1:	movl	$3825147063, %r8d
1000020f7:	movl	%r8d, 4(%r9)
1000020fb:	movl	$1551962722, %r8d
100002101:	movl	%r8d, 8(%r9)
100002105:	movl	$1823022309, %r8d
10000210b:	movl	%r8d, 12(%r9)
10000210f:	movl	$3660273336, %r8d
100002115:	movl	%r8d, 16(%r9)
100002119:	movl	%edx, 20(%r9)
10000211d:	movl	%esi, 24(%r9)
100002121:	movl	%edi, 28(%r9)
100002125:	movaps	(%r9), %xmm0
100002129:	xorps	(%rcx), %xmm0
10000212c:	movaps	%xmm0, (%rcx)
10000212f:	movaps	16(%r9), %xmm0
100002134:	xorps	16(%rcx), %xmm0
100002138:	movaps	%xmm0, 16(%rcx)
10000213c:	movq	%r14, %rdi
10000213f:	movl	$22, %esi
100002144:	movq	%rax, %rdx
100002147:	callq	0x100012588 ## symbol stub for: __ZNSt3__112system_errorC1EiRKNS_14error_categoryEPKc
10000214c:	movq	77613(%rip), %rsi ## literal pool symbol address: __ZTINSt3__112system_errorE
100002153:	movq	77542(%rip), %rdx ## literal pool symbol address: __ZNSt3__112system_errorD1Ev
10000215a:	movq	%r14, %rdi
10000215d:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
100002162:	jmp	0x10000219a
100002164:	callq	0x1000126b4 ## symbol stub for: ___stack_chk_fail
100002169:	jmp	0x10000217e
10000216b:	jmp	0x10000217e
10000216d:	movq	%rax, %r15
100002170:	testl	%edx, %edx
100002172:	je	0x1000021ad
100002174:	movq	%r14, %rdi
100002177:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
10000217c:	jmp	0x100002185
10000217e:	movq	%rax, %r15
100002181:	testl	%edx, %edx
100002183:	je	0x1000021ad
100002185:	movq	%r15, %rdi
100002188:	callq	0x100012690 ## symbol stub for: ___cxa_begin_catch
10000218d:	movq	-88(%rbp), %rax
100002191:	movq	%rax, 16(%rbx)
100002195:	callq	0x1000126a2 ## symbol stub for: ___cxa_rethrow
10000219a:	ud2
10000219c:	movq	%rax, %r15
10000219f:	callq	0x100012696 ## symbol stub for: ___cxa_end_catch
1000021a4:	jmp	0x1000021ad
1000021a6:	movq	%rax, %r15
1000021a9:	testl	%edx, %edx
1000021ab:	jne	0x1000021b5
1000021ad:	movq	%r15, %rdi
1000021b0:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
1000021b5:	movq	%r15, %rdi
1000021b8:	callq	0x100001625
1000021bd:	nop
1000021be:	pushq	%rbp
1000021bf:	movq	%rsp, %rbp
1000021c2:	pushq	%r15
1000021c4:	pushq	%r14
1000021c6:	pushq	%rbx
1000021c7:	subq	$72, %rsp
1000021cb:	movq	%rdx, %r14
1000021ce:	movq	%rsi, %r15
1000021d1:	movq	%rdi, %rbx
1000021d4:	movq	77541(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
1000021db:	movq	(%rax), %rax
1000021de:	movq	%rax, -32(%rbp)
1000021e2:	movzbl	(%rdx), %esi
1000021e5:	testb	$1, %sil
1000021e9:	jne	0x1000021fe
1000021eb:	testq	%rsi, %rsi
1000021ee:	je	0x10000222e
1000021f0:	testb	$2, %sil
1000021f4:	jne	0x1000023ae
1000021fa:	shrl	%esi
1000021fc:	jmp	0x100002211
1000021fe:	movq	8(%r14), %rsi
100002202:	testq	%rsi, %rsi
100002205:	je	0x10000222e
100002207:	testb	$1, %sil
10000220b:	jne	0x1000023ae
100002211:	shrq	%rsi
100002214:	movq	%rbx, %rdi
100002217:	callq	0x10000685a
10000221c:	movzbl	(%r14), %eax
100002220:	testb	$1, %al
100002222:	sete	%sil
100002226:	je	0x10000223e
100002228:	movq	8(%r14), %rax
10000222c:	jmp	0x100002240
10000222e:	xorps	%xmm0, %xmm0
100002231:	movups	%xmm0, (%rbx)
100002234:	movq	$0, 16(%rbx)
10000223c:	jmp	0x1000022b9
10000223e:	shrl	%eax
100002240:	testq	%rax, %rax
100002243:	je	0x1000022af
100002245:	leaq	1(%r14), %rax
100002249:	xorl	%ecx, %ecx
10000224b:	xorl	%edx, %edx
10000224d:	movq	%rax, %rdi
100002250:	testb	$1, %sil
100002254:	jne	0x10000225a
100002256:	movq	16(%r14), %rdi
10000225a:	movsbq	(%rdi,%rcx), %rsi
10000225f:	movb	16(%r15,%rsi), %sil
100002264:	cmpb	$-1, %sil
100002268:	je	0x1000022d1
10000226a:	movsbq	1(%rdi,%rcx), %rdi
100002270:	movb	16(%r15,%rdi), %dil
100002275:	cmpb	$-1, %dil
100002279:	je	0x1000022d1
10000227b:	andb	$15, %sil
10000227f:	shlb	$4, %dil
100002283:	orb	%sil, %dil
100002286:	movq	(%rbx), %rsi
100002289:	movb	%dil, (%rsi,%rdx)
10000228d:	movzbl	(%r14), %edi
100002291:	testb	$1, %dil
100002295:	sete	%sil
100002299:	je	0x1000022a1
10000229b:	movq	8(%r14), %rdi
10000229f:	jmp	0x1000022a3
1000022a1:	shrl	%edi
1000022a3:	addq	$2, %rcx
1000022a7:	incq	%rdx
1000022aa:	cmpq	%rdi, %rcx
1000022ad:	jb	0x10000224d
1000022af:	movq	77322(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
1000022b6:	movq	(%rax), %rax
1000022b9:	cmpq	-32(%rbp), %rax
1000022bd:	jne	0x1000023a9
1000022c3:	movq	%rbx, %rax
1000022c6:	addq	$72, %rsp
1000022ca:	popq	%rbx
1000022cb:	popq	%r14
1000022cd:	popq	%r15
1000022cf:	popq	%rbp
1000022d0:	retq
1000022d1:	movl	$32, %edi
1000022d6:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
1000022db:	movq	%rax, %r14
1000022de:	callq	0x1000125d6 ## symbol stub for: __ZNSt3__115system_categoryEv
1000022e3:	movl	$4073088429, %edx
1000022e8:	leaq	-96(%rbp), %rcx
1000022ec:	movl	%edx, (%rcx)
1000022ee:	movl	$3281745371, %edx
1000022f3:	movl	%edx, 4(%rcx)
1000022f6:	movl	$786463233, %edx
1000022fb:	movl	%edx, 8(%rcx)
1000022fe:	movl	$165511044, %edx
100002303:	movl	%edx, 12(%rcx)
100002306:	movl	$3660273354, %edx
10000230b:	movl	%edx, 16(%rcx)
10000230e:	movl	$103805611, %edx
100002313:	movl	%edx, 20(%rcx)
100002316:	movl	$2096371062, %esi
10000231b:	movl	%esi, 24(%rcx)
10000231e:	movl	$143739593, %edi
100002323:	movl	%edi, 28(%rcx)
100002326:	movl	$2477788100, %r8d
10000232c:	leaq	-64(%rbp), %r9
100002330:	movl	%r8d, (%r9)
100002333:	movl	$3825147063, %r8d
100002339:	movl	%r8d, 4(%r9)
10000233d:	movl	$1551962722, %r8d
100002343:	movl	%r8d, 8(%r9)
100002347:	movl	$1823022309, %r8d
10000234d:	movl	%r8d, 12(%r9)
100002351:	movl	$3660273336, %r8d
100002357:	movl	%r8d, 16(%r9)
10000235b:	movl	%edx, 20(%r9)
10000235f:	movl	%esi, 24(%r9)
100002363:	movl	%edi, 28(%r9)
100002367:	movaps	(%r9), %xmm0
10000236b:	xorps	(%rcx), %xmm0
10000236e:	movaps	%xmm0, (%rcx)
100002371:	movaps	16(%r9), %xmm0
100002376:	xorps	16(%rcx), %xmm0
10000237a:	movaps	%xmm0, 16(%rcx)
10000237e:	movq	%r14, %rdi
100002381:	movl	$22, %esi
100002386:	movq	%rax, %rdx
100002389:	callq	0x100012588 ## symbol stub for: __ZNSt3__112system_errorC1EiRKNS_14error_categoryEPKc
10000238e:	movq	77035(%rip), %rsi ## literal pool symbol address: __ZTINSt3__112system_errorE
100002395:	movq	76964(%rip), %rdx ## literal pool symbol address: __ZNSt3__112system_errorD1Ev
10000239c:	movq	%r14, %rdi
10000239f:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
1000023a4:	jmp	0x100002481
1000023a9:	callq	0x1000126b4 ## symbol stub for: ___stack_chk_fail
1000023ae:	movl	$32, %edi
1000023b3:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
1000023b8:	movq	%rax, %rbx
1000023bb:	callq	0x1000125d6 ## symbol stub for: __ZNSt3__115system_categoryEv
1000023c0:	movl	$4073088429, %edx
1000023c5:	leaq	-96(%rbp), %rcx
1000023c9:	movl	%edx, (%rcx)
1000023cb:	movl	$3281745371, %edx
1000023d0:	movl	%edx, 4(%rcx)
1000023d3:	movl	$1039495942, %edx
1000023d8:	movl	%edx, 8(%rcx)
1000023db:	movl	$381710277, %edx
1000023e0:	movl	%edx, 12(%rcx)
1000023e3:	movl	$3660273373, %edx
1000023e8:	movl	%edx, 16(%rcx)
1000023eb:	movl	$103805611, %edx
1000023f0:	movl	%edx, 20(%rcx)
1000023f3:	movl	$2096371062, %esi
1000023f8:	movl	%esi, 24(%rcx)
1000023fb:	movl	$143739593, %edi
100002400:	movl	%edi, 28(%rcx)
100002403:	movl	$2477788100, %r8d
100002409:	leaq	-64(%rbp), %r9
10000240d:	movl	%r8d, (%r9)
100002410:	movl	$3825147063, %r8d
100002416:	movl	%r8d, 4(%r9)
10000241a:	movl	$1551962722, %r8d
100002420:	movl	%r8d, 8(%r9)
100002424:	movl	$1823022309, %r8d
10000242a:	movl	%r8d, 12(%r9)
10000242e:	movl	$3660273336, %r8d
100002434:	movl	%r8d, 16(%r9)
100002438:	movl	%edx, 20(%r9)
10000243c:	movl	%esi, 24(%r9)
100002440:	movl	%edi, 28(%r9)
100002444:	movaps	(%r9), %xmm0
100002448:	xorps	(%rcx), %xmm0
10000244b:	movaps	%xmm0, (%rcx)
10000244e:	movaps	16(%r9), %xmm0
100002453:	xorps	16(%rcx), %xmm0
100002457:	movaps	%xmm0, 16(%rcx)
10000245b:	movq	%rbx, %rdi
10000245e:	movl	$22, %esi
100002463:	movq	%rax, %rdx
100002466:	callq	0x100012588 ## symbol stub for: __ZNSt3__112system_errorC1EiRKNS_14error_categoryEPKc
10000246b:	movq	76814(%rip), %rsi ## literal pool symbol address: __ZTINSt3__112system_errorE
100002472:	movq	76743(%rip), %rdx ## literal pool symbol address: __ZNSt3__112system_errorD1Ev
100002479:	movq	%rbx, %rdi
10000247c:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
100002481:	ud2
100002483:	movq	%rax, %r15
100002486:	jmp	0x1000024b6
100002488:	movq	%rax, %r15
10000248b:	movq	%rbx, %rdi
10000248e:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
100002493:	jmp	0x1000024b6
100002495:	movq	%rax, %r15
100002498:	jmp	0x1000024a5
10000249a:	movq	%rax, %r15
10000249d:	movq	%r14, %rdi
1000024a0:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
1000024a5:	movq	(%rbx), %rdi
1000024a8:	testq	%rdi, %rdi
1000024ab:	je	0x1000024b6
1000024ad:	movq	%rdi, 8(%rbx)
1000024b1:	callq	0x10001266c ## symbol stub for: __ZdlPv
1000024b6:	movq	%r15, %rdi
1000024b9:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
1000024be:	pushq	%rbp
1000024bf:	movq	%rsp, %rbp
1000024c2:	pushq	%r15
1000024c4:	pushq	%r14
1000024c6:	pushq	%r13
1000024c8:	pushq	%r12
1000024ca:	pushq	%rbx
1000024cb:	subq	$744, %rsp
1000024d2:	movq	%rdi, %rbx
1000024d5:	movq	76772(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
1000024dc:	movq	(%rax), %rax
1000024df:	movq	%rax, -48(%rbp)
1000024e3:	imull	$1284865837, 16(%rdi), %r14d
1000024eb:	callq	0x100006b78
1000024f0:	addl	$3710385878, %r14d
1000024f7:	movl	%eax, %esi
1000024f9:	movl	%r14d, %ecx
1000024fc:	rorl	%cl, %esi
1000024fe:	testb	$31, %r14b
100002502:	cmovel	%eax, %esi
100002505:	xorl	%r14d, %esi
100002508:	leaq	-696(%rbp), %rdi
10000250f:	callq	0x100006c6c
100002514:	movq	-688(%rbp), %rax
10000251b:	cmpq	-696(%rbp), %rax
100002522:	je	0x100002584
100002524:	xorl	%r15d, %r15d
100002527:	movabsq	$6364136223846793005, %r12
100002531:	movabsq	$7806831264735756412, %r13
10000253b:	movq	16(%rbx), %r14
10000253f:	movq	%rbx, %rdi
100002542:	callq	0x100006d12
100002547:	imulq	%r12, %r14
10000254b:	addq	%r13, %r14
10000254e:	movzbl	%al, %edx
100002551:	movl	%r14d, %ecx
100002554:	rorb	%cl, %al
100002556:	testb	$7, %r14b
10000255a:	movzbl	%al, %eax
10000255d:	cmovel	%edx, %eax
100002560:	xorb	%r14b, %al
100002563:	movq	-696(%rbp), %rcx
10000256a:	movb	%al, (%rcx,%r15)
10000256e:	incq	%r15
100002571:	movq	-688(%rbp), %rax
100002578:	subq	-696(%rbp), %rax
10000257f:	cmpq	%rax, %r15
100002582:	jb	0x10000253b
100002584:	testb	$1, 81797(%rip)
10000258b:	jne	0x1000025ab
10000258d:	movq	81804(%rip), %rax
100002594:	movq	%rax, -704(%rbp)
10000259b:	movups	81774(%rip), %xmm0
1000025a2:	movaps	%xmm0, -720(%rbp)
1000025a9:	jmp	0x1000025c5
1000025ab:	movq	81774(%rip), %rsi
1000025b2:	movq	81759(%rip), %rdx
1000025b9:	leaq	-720(%rbp), %rdi
1000025c0:	callq	0x100006e08
1000025c5:	movl	$4156587754, %eax
1000025ca:	leaq	-81(%rbp), %rdx
1000025ce:	movl	%eax, 1(%rdx)
1000025d1:	movl	$3825147063, %ebx
1000025d6:	movl	%ebx, 5(%rdx)
1000025d9:	movl	$1551962722, %r14d
1000025df:	movl	%r14d, 9(%rdx)
1000025e3:	movl	$1823022309, %r13d
1000025e9:	movl	%r13d, 13(%rdx)
1000025ed:	movl	$2477788100, %r15d
1000025f3:	leaq	-656(%rbp), %rax
1000025fa:	movl	%r15d, (%rax)
1000025fd:	movl	%ebx, 4(%rax)
100002600:	movl	%r14d, 8(%rax)
100002604:	movl	%r13d, 12(%rax)
100002608:	movaps	(%rax), %xmm0
10000260b:	xorps	1(%rdx), %xmm0
10000260f:	movaps	%xmm0, 1(%rdx)
100002613:	cmpb	$0, 1(%rdx)
100002617:	leaq	1(%rdx), %rdx
10000261b:	jne	0x100002613
10000261d:	leaq	-720(%rbp), %rdi
100002624:	leaq	-80(%rbp), %rsi
100002628:	callq	0x10000e930
10000262d:	leaq	-656(%rbp), %rdi
100002634:	leaq	-720(%rbp), %rsi
10000263b:	movl	$4, %edx
100002640:	callq	0x100002992
100002645:	movq	-656(%rbp), %rax
10000264c:	movq	-24(%rax), %rax
100002650:	leaq	(%rax,%rbp), %rdi
100002654:	addq	$-656, %rdi
10000265b:	movl	$5, 36(%rdi)
100002662:	movl	32(%rdi), %esi
100002665:	callq	0x100012642 ## symbol stub for: __ZNSt3__18ios_base5clearEj
10000266a:	movq	-696(%rbp), %rsi
100002671:	movq	-688(%rbp), %rdx
100002678:	subq	%rsi, %rdx
10000267b:	leaq	-656(%rbp), %rdi
100002682:	callq	0x1000125ac ## symbol stub for: __ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE5writeEPKcl
100002687:	leaq	-656(%rbp), %rdi
10000268e:	callq	0x100002a9e
100002693:	leaq	-720(%rbp), %rdi
10000269a:	movl	$64, %esi
10000269f:	movl	$2, %edx
1000026a4:	xorl	%ecx, %ecx
1000026a6:	callq	0x1000125fa ## symbol stub for: __ZNSt3__14__fs10filesystem13__permissionsERKNS1_4pathENS1_5permsENS1_12perm_optionsEPNS_10error_codeE
1000026ab:	leaq	81502(%rip), %rsi
1000026b2:	leaq	-720(%rbp), %rdi
1000026b9:	xorl	%edx, %edx
1000026bb:	callq	0x100012600 ## symbol stub for: __ZNSt3__14__fs10filesystem8__renameERKNS1_4pathES4_PNS_10error_codeE
1000026c0:	xorps	%xmm0, %xmm0
1000026c3:	leaq	-752(%rbp), %rdi
1000026ca:	movaps	%xmm0, (%rdi)
1000026cd:	movq	$0, 16(%rdi)
1000026d5:	movq	81500(%rip), %rax
1000026dc:	subq	81485(%rip), %rax
1000026e3:	sarq	$3, %rax
1000026e7:	movabsq	$-6148914691236517205, %rsi
1000026f1:	imulq	%rax, %rsi
1000026f5:	incq	%rsi
1000026f8:	callq	0x100002ada
1000026fd:	movl	%r15d, -660(%rbp)
100002704:	movl	%r14d, -664(%rbp)
10000270b:	movl	%ebx, -668(%rbp)
100002711:	movq	81432(%rip), %r15
100002718:	movq	81433(%rip), %r12
10000271f:	cmpq	%r12, %r15
100002722:	je	0x100002757
100002724:	leaq	-752(%rbp), %rbx
10000272b:	leaq	-80(%rbp), %r14
10000272f:	testb	$1, (%r15)
100002733:	jne	0x10000273b
100002735:	leaq	1(%r15), %rax
100002739:	jmp	0x10000273f
10000273b:	movq	16(%r15), %rax
10000273f:	movq	%rax, -80(%rbp)
100002743:	movq	%rbx, %rdi
100002746:	movq	%r14, %rsi
100002749:	callq	0x100002b5e
10000274e:	addq	$24, %r15
100002752:	cmpq	%r12, %r15
100002755:	jne	0x10000272f
100002757:	leaq	-80(%rbp), %rsi
10000275b:	movq	$0, (%rsi)
100002762:	leaq	-752(%rbp), %rdi
100002769:	callq	0x100002b5e
10000276e:	testb	$1, 81307(%rip)
100002775:	jne	0x10000278f
100002777:	movq	81314(%rip), %rax
10000277e:	movq	%rax, -64(%rbp)
100002782:	movups	81287(%rip), %xmm0
100002789:	movaps	%xmm0, -80(%rbp)
10000278d:	jmp	0x1000027a6
10000278f:	movq	81290(%rip), %rsi
100002796:	movq	81275(%rip), %rdx
10000279d:	leaq	-80(%rbp), %rdi
1000027a1:	callq	0x100006e08
1000027a6:	testb	$1, -80(%rbp)
1000027aa:	je	0x1000027b2
1000027ac:	movq	-64(%rbp), %rdi
1000027b0:	jmp	0x1000027b6
1000027b2:	leaq	-79(%rbp), %rdi
1000027b6:	movq	-752(%rbp), %rsi
1000027bd:	movq	76036(%rip), %rax ## literal pool symbol address: _environ
1000027c4:	movq	(%rax), %rdx
1000027c7:	callq	0x1000126d2 ## symbol stub for: _execve
1000027cc:	testb	$1, -80(%rbp)
1000027d0:	je	0x1000027db
1000027d2:	movq	-64(%rbp), %rdi
1000027d6:	callq	0x10001266c ## symbol stub for: __ZdlPv
1000027db:	movl	$32, %edi
1000027e0:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
1000027e5:	movq	%rax, %r14
1000027e8:	callq	0x1000126ae ## symbol stub for: ___error
1000027ed:	movl	(%rax), %ebx
1000027ef:	callq	0x1000125d6 ## symbol stub for: __ZNSt3__115system_categoryEv
1000027f4:	movl	$4124864183, %edx
1000027f9:	leaq	-784(%rbp), %rcx
100002800:	movl	%edx, (%rcx)
100002802:	movl	$2426039962, %edx
100002807:	movl	%edx, 4(%rcx)
10000280a:	movl	$687043350, %edx
10000280f:	movl	%edx, 8(%rcx)
100002812:	movl	$97024709, %edx
100002817:	movl	%edx, 12(%rcx)
10000281a:	movl	$3662623700, %edx
10000281f:	movl	%edx, 16(%rcx)
100002822:	movl	$103805611, %edx
100002827:	movl	%edx, 20(%rcx)
10000282a:	movl	$2096371062, %esi
10000282f:	movl	%esi, 24(%rcx)
100002832:	movl	$143739593, %edi
100002837:	movl	%edi, 28(%rcx)
10000283a:	leaq	-80(%rbp), %r8
10000283e:	movl	-660(%rbp), %r9d
100002845:	movl	%r9d, (%r8)
100002848:	movl	-668(%rbp), %r9d
10000284f:	movl	%r9d, 4(%r8)
100002853:	movl	-664(%rbp), %r9d
10000285a:	movl	%r9d, 8(%r8)
10000285e:	movl	%r13d, 12(%r8)
100002862:	movl	$3660273336, %r9d
100002868:	movl	%r9d, 16(%r8)
10000286c:	movl	%edx, 20(%r8)
100002870:	movl	%esi, 24(%r8)
100002874:	movl	%edi, 28(%r8)
100002878:	movaps	(%r8), %xmm0
10000287c:	xorps	(%rcx), %xmm0
10000287f:	movaps	%xmm0, (%rcx)
100002882:	movaps	16(%r8), %xmm0
100002887:	xorps	16(%rcx), %xmm0
10000288b:	movaps	%xmm0, 16(%rcx)
10000288f:	movq	%r14, %rdi
100002892:	movl	%ebx, %esi
100002894:	movq	%rax, %rdx
100002897:	callq	0x100012588 ## symbol stub for: __ZNSt3__112system_errorC1EiRKNS_14error_categoryEPKc
10000289c:	movq	75741(%rip), %rsi ## literal pool symbol address: __ZTINSt3__112system_errorE
1000028a3:	movq	75670(%rip), %rdx ## literal pool symbol address: __ZNSt3__112system_errorD1Ev
1000028aa:	movq	%r14, %rdi
1000028ad:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
1000028b2:	ud2
1000028b4:	jmp	0x1000028df
1000028b6:	jmp	0x1000028b8
1000028b8:	movq	%rax, %rbx
1000028bb:	movq	%r14, %rdi
1000028be:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
1000028c3:	jmp	0x1000028e2
1000028c5:	jmp	0x1000028df
1000028c7:	movq	%rax, %rbx
1000028ca:	testb	$1, -80(%rbp)
1000028ce:	je	0x1000028e2
1000028d0:	movq	-64(%rbp), %rdi
1000028d4:	callq	0x10001266c ## symbol stub for: __ZdlPv
1000028d9:	jmp	0x1000028e2
1000028db:	jmp	0x1000028df
1000028dd:	jmp	0x1000028df
1000028df:	movq	%rax, %rbx
1000028e2:	movq	-752(%rbp), %rdi
1000028e9:	testq	%rdi, %rdi
1000028ec:	je	0x1000028ff
1000028ee:	movq	%rdi, -744(%rbp)
1000028f5:	callq	0x10001266c ## symbol stub for: __ZdlPv
1000028fa:	jmp	0x1000028ff
1000028fc:	movq	%rax, %rbx
1000028ff:	leaq	76154(%rip), %rax
100002906:	leaq	24(%rax), %rcx
10000290a:	leaq	-240(%rbp), %r14
100002911:	movq	%rcx, -416(%r14)
100002918:	addq	$64, %rax
10000291c:	movq	%rax, (%r14)
10000291f:	leaq	-648(%rbp), %rdi
100002926:	callq	0x100005ac2
10000292b:	leaq	76190(%rip), %rsi
100002932:	addq	$8, %rsi
100002936:	leaq	-656(%rbp), %rdi
10000293d:	callq	0x1000125be ## symbol stub for: __ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEED2Ev
100002942:	movq	%r14, %rdi
100002945:	callq	0x100012648 ## symbol stub for: __ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
10000294a:	jmp	0x100002958
10000294c:	jmp	0x100002955
10000294e:	jmp	0x100002950
100002950:	movq	%rax, %rbx
100002953:	jmp	0x10000296d
100002955:	movq	%rax, %rbx
100002958:	testb	$1, -720(%rbp)
10000295f:	je	0x10000296d
100002961:	movq	-704(%rbp), %rdi
100002968:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000296d:	movq	-696(%rbp), %rdi
100002974:	testq	%rdi, %rdi
100002977:	je	0x10000298a
100002979:	movq	%rdi, -688(%rbp)
100002980:	callq	0x10001266c ## symbol stub for: __ZdlPv
100002985:	jmp	0x10000298a
100002987:	movq	%rax, %rbx
10000298a:	movq	%rbx, %rdi
10000298d:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100002992:	pushq	%rbp
100002993:	movq	%rsp, %rbp
100002996:	pushq	%r15
100002998:	pushq	%r14
10000299a:	pushq	%r13
10000299c:	pushq	%r12
10000299e:	pushq	%rbx
10000299f:	pushq	%rax
1000029a0:	movl	%edx, %r12d
1000029a3:	movq	%rsi, %r13
1000029a6:	movq	%rdi, %r14
1000029a9:	testb	$1, (%rsi)
1000029ac:	je	0x1000029b4
1000029ae:	movq	16(%r13), %r13
1000029b2:	jmp	0x1000029b7
1000029b4:	incq	%r13
1000029b7:	leaq	416(%r14), %rbx
1000029be:	movq	$0, 464(%r14)
1000029c9:	leaq	8(%r14), %r15
1000029cd:	leaq	76060(%rip), %rax
1000029d4:	leaq	24(%rax), %rcx
1000029d8:	movq	%rcx, (%r14)
1000029db:	addq	$64, %rax
1000029df:	movq	%rax, 416(%r14)
1000029e6:	movq	%rbx, %rdi
1000029e9:	movq	%r15, %rsi
1000029ec:	callq	0x10001263c ## symbol stub for: __ZNSt3__18ios_base4initEPv
1000029f1:	movq	$0, 552(%r14)
1000029fc:	movl	$4294967295, 560(%r14)
100002a07:	leaq	75890(%rip), %rax
100002a0e:	leaq	24(%rax), %rcx
100002a12:	movq	%rcx, (%r14)
100002a15:	addq	$64, %rax
100002a19:	movq	%rax, 416(%r14)
100002a20:	movq	%r15, %rdi
100002a23:	callq	0x10000ebd4
100002a28:	orl	$16, %r12d
100002a2c:	movq	%r15, %rdi
100002a2f:	movq	%r13, %rsi
100002a32:	movl	%r12d, %edx
100002a35:	callq	0x10000ea86
100002a3a:	testq	%rax, %rax
100002a3d:	jne	0x100002a57
100002a3f:	movq	(%r14), %rax
100002a42:	movq	-24(%rax), %rax
100002a46:	leaq	(%r14,%rax), %rdi
100002a4a:	movl	32(%r14,%rax), %esi
100002a4f:	orl	$4, %esi
100002a52:	callq	0x100012642 ## symbol stub for: __ZNSt3__18ios_base5clearEj
100002a57:	addq	$8, %rsp
100002a5b:	popq	%rbx
100002a5c:	popq	%r12
100002a5e:	popq	%r13
100002a60:	popq	%r14
100002a62:	popq	%r15
100002a64:	popq	%rbp
100002a65:	retq
100002a66:	movq	%rax, %r12
100002a69:	jmp	0x100002a7b
100002a6b:	movq	%rax, %r12
100002a6e:	jmp	0x100002a8e
100002a70:	movq	%rax, %r12
100002a73:	movq	%r15, %rdi
100002a76:	callq	0x100005ac2
100002a7b:	leaq	75854(%rip), %rsi
100002a82:	addq	$8, %rsi
100002a86:	movq	%r14, %rdi
100002a89:	callq	0x1000125be ## symbol stub for: __ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEED2Ev
100002a8e:	movq	%rbx, %rdi
100002a91:	callq	0x100012648 ## symbol stub for: __ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
100002a96:	movq	%r12, %rdi
100002a99:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100002a9e:	pushq	%rbp
100002a9f:	movq	%rsp, %rbp
100002aa2:	pushq	%rbx
100002aa3:	pushq	%rax
100002aa4:	movq	%rdi, %rbx
100002aa7:	addq	$8, %rdi
100002aab:	callq	0x100005b44
100002ab0:	testq	%rax, %rax
100002ab3:	je	0x100002abc
100002ab5:	addq	$8, %rsp
100002ab9:	popq	%rbx
100002aba:	popq	%rbp
100002abb:	retq
100002abc:	movq	(%rbx), %rax
100002abf:	movq	-24(%rax), %rax
100002ac3:	leaq	(%rbx,%rax), %rdi
100002ac7:	movl	32(%rbx,%rax), %esi
100002acb:	orl	$4, %esi
100002ace:	addq	$8, %rsp
100002ad2:	popq	%rbx
100002ad3:	popq	%rbp
100002ad4:	jmp	0x100012642 ## symbol stub for: __ZNSt3__18ios_base5clearEj
100002ad9:	nop
100002ada:	pushq	%rbp
100002adb:	movq	%rsp, %rbp
100002ade:	pushq	%r15
100002ae0:	pushq	%r14
100002ae2:	pushq	%r12
100002ae4:	pushq	%rbx
100002ae5:	movq	(%rdi), %rax
100002ae8:	movq	16(%rdi), %rcx
100002aec:	subq	%rax, %rcx
100002aef:	sarq	$3, %rcx
100002af3:	cmpq	%rsi, %rcx
100002af6:	jae	0x100002b4f
100002af8:	movq	%rsi, %rcx
100002afb:	shrq	$61, %rcx
100002aff:	jne	0x100002b58
100002b01:	movq	%rdi, %rbx
100002b04:	movq	8(%rdi), %r15
100002b08:	subq	%rax, %r15
100002b0b:	callq	0x100006e94
100002b10:	addq	%rax, %r15
100002b13:	leaq	(%rax,%rdx,8), %r12
100002b17:	movq	(%rbx), %rsi
100002b1a:	movq	8(%rbx), %rdx
100002b1e:	subq	%rsi, %rdx
100002b21:	movq	%r15, %r14
100002b24:	subq	%rdx, %r14
100002b27:	movq	%r14, %rdi
100002b2a:	callq	0x10001273e ## symbol stub for: _memcpy
100002b2f:	movq	(%rbx), %rdi
100002b32:	movq	%r14, (%rbx)
100002b35:	movq	%r15, 8(%rbx)
100002b39:	movq	%r12, 16(%rbx)
100002b3d:	testq	%rdi, %rdi
100002b40:	je	0x100002b4f
100002b42:	popq	%rbx
100002b43:	popq	%r12
100002b45:	popq	%r14
100002b47:	popq	%r15
100002b49:	popq	%rbp
100002b4a:	jmp	0x10001266c ## symbol stub for: __ZdlPv
100002b4f:	popq	%rbx
100002b50:	popq	%r12
100002b52:	popq	%r14
100002b54:	popq	%r15
100002b56:	popq	%rbp
100002b57:	retq
100002b58:	callq	0x100006e84
100002b5d:	nop
100002b5e:	pushq	%rbp
100002b5f:	movq	%rsp, %rbp
100002b62:	pushq	%r15
100002b64:	pushq	%r14
100002b66:	pushq	%r13
100002b68:	pushq	%r12
100002b6a:	pushq	%rbx
100002b6b:	pushq	%rax
100002b6c:	movq	%rsi, %r14
100002b6f:	movq	%rdi, %rbx
100002b72:	movq	8(%rdi), %r12
100002b76:	movq	16(%rdi), %rax
100002b7a:	cmpq	%rax, %r12
100002b7d:	jae	0x100002b8f
100002b7f:	movq	(%r14), %rax
100002b82:	movq	%rax, (%r12)
100002b86:	addq	$8, %r12
100002b8a:	jmp	0x100002c2d
100002b8f:	movq	(%rbx), %rcx
100002b92:	subq	%rcx, %r12
100002b95:	sarq	$3, %r12
100002b99:	leaq	1(%r12), %rdx
100002b9e:	movq	%rdx, %rsi
100002ba1:	shrq	$61, %rsi
100002ba5:	jne	0x100002c40
100002bab:	movabsq	$2305843009213693951, %rdi
100002bb5:	subq	%rcx, %rax
100002bb8:	movq	%rax, %rsi
100002bbb:	sarq	$2, %rsi
100002bbf:	cmpq	%rdx, %rsi
100002bc2:	cmovbeq	%rdx, %rsi
100002bc6:	movabsq	$9223372036854775800, %rcx
100002bd0:	cmpq	%rcx, %rax
100002bd3:	cmovaeq	%rdi, %rsi
100002bd7:	testq	%rsi, %rsi
100002bda:	je	0x100002be6
100002bdc:	movq	%rbx, %rdi
100002bdf:	callq	0x100006e94
100002be4:	jmp	0x100002bea
100002be6:	xorl	%eax, %eax
100002be8:	xorl	%edx, %edx
100002bea:	leaq	(%rax,%r12,8), %r15
100002bee:	leaq	(%rax,%rdx,8), %r13
100002bf2:	movq	(%r14), %rcx
100002bf5:	movq	%rcx, (%r15)
100002bf8:	leaq	(%rax,%r12,8), %r12
100002bfc:	addq	$8, %r12
100002c00:	movq	(%rbx), %rsi
100002c03:	movq	8(%rbx), %rdx
100002c07:	subq	%rsi, %rdx
100002c0a:	subq	%rdx, %r15
100002c0d:	movq	%r15, %rdi
100002c10:	callq	0x10001273e ## symbol stub for: _memcpy
100002c15:	movq	(%rbx), %rdi
100002c18:	movq	%r15, (%rbx)
100002c1b:	movq	%r12, 8(%rbx)
100002c1f:	movq	%r13, 16(%rbx)
100002c23:	testq	%rdi, %rdi
100002c26:	je	0x100002c2d
100002c28:	callq	0x10001266c ## symbol stub for: __ZdlPv
100002c2d:	movq	%r12, 8(%rbx)
100002c31:	addq	$8, %rsp
100002c35:	popq	%rbx
100002c36:	popq	%r12
100002c38:	popq	%r13
100002c3a:	popq	%r14
100002c3c:	popq	%r15
100002c3e:	popq	%rbp
100002c3f:	retq
100002c40:	callq	0x100006e84
100002c45:	nop
100002c46:	pushq	%rbp
100002c47:	movq	%rsp, %rbp
100002c4a:	pushq	%r14
100002c4c:	pushq	%rbx
100002c4d:	movq	%rdi, %rbx
100002c50:	leaq	75305(%rip), %rax
100002c57:	leaq	24(%rax), %rcx
100002c5b:	movq	%rcx, (%rdi)
100002c5e:	leaq	416(%rdi), %r14
100002c65:	addq	$64, %rax
100002c69:	movq	%rax, 416(%rdi)
100002c70:	addq	$8, %rdi
100002c74:	callq	0x100005ac2
100002c79:	leaq	75344(%rip), %rsi
100002c80:	addq	$8, %rsi
100002c84:	movq	%rbx, %rdi
100002c87:	callq	0x1000125be ## symbol stub for: __ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEED2Ev
100002c8c:	movq	%r14, %rdi
100002c8f:	popq	%rbx
100002c90:	popq	%r14
100002c92:	popq	%rbp
100002c93:	jmp	0x100012648 ## symbol stub for: __ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
100002c98:	pushq	%rbp
100002c99:	movq	%rsp, %rbp
100002c9c:	pushq	%r14
100002c9e:	pushq	%rbx
100002c9f:	subq	$672, %rsp
100002ca6:	movq	%rsi, %rbx
100002ca9:	movq	%rdi, %rsi
100002cac:	movq	74765(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100002cb3:	movq	(%rax), %rax
100002cb6:	movq	%rax, -24(%rbp)
100002cba:	leaq	-616(%rbp), %rdi
100002cc1:	callq	0x100002f0e
100002cc6:	testb	$1, 79995(%rip)
100002ccd:	je	0x100002cdb
100002ccf:	movq	80002(%rip), %rdi
100002cd6:	callq	0x10001266c ## symbol stub for: __ZdlPv
100002cdb:	movq	-600(%rbp), %rax
100002ce2:	movq	%rax, 79983(%rip)
100002ce9:	movups	-616(%rbp), %xmm0
100002cf0:	movups	%xmm0, 79953(%rip)
100002cf7:	movl	$4207242474, %ecx
100002cfc:	leaq	-688(%rbp), %rax
100002d03:	movl	%ecx, (%rax)
100002d05:	movl	$3825147091, %ecx
100002d0a:	movl	%ecx, 4(%rax)
100002d0d:	movl	$1551962722, %ecx
100002d12:	movl	%ecx, 8(%rax)
100002d15:	movl	$1823022309, %edx
100002d1a:	movl	%edx, 12(%rax)
100002d1d:	movl	$2477788100, %esi
100002d22:	leaq	-48(%rbp), %rdi
100002d26:	movl	%esi, (%rdi)
100002d28:	movl	$3825147063, %esi
100002d2d:	movl	%esi, 4(%rdi)
100002d30:	movl	%ecx, 8(%rdi)
100002d33:	movl	%edx, 12(%rdi)
100002d36:	movaps	(%rdi), %xmm0
100002d39:	xorps	(%rax), %xmm0
100002d3c:	movaps	%xmm0, (%rax)
100002d3f:	leaq	-672(%rbp), %rsi
100002d46:	movq	%rax, (%rsi)
100002d49:	leaq	-640(%rbp), %rdi
100002d50:	xorl	%edx, %edx
100002d52:	callq	0x10000e8e0
100002d57:	leaq	79770(%rip), %rsi
100002d5e:	leaq	-664(%rbp), %rdi
100002d65:	leaq	-640(%rbp), %rdx
100002d6c:	callq	0x100001217
100002d71:	leaq	-616(%rbp), %rdi
100002d78:	leaq	-664(%rbp), %rsi
100002d7f:	movl	$16, %edx
100002d84:	callq	0x100002992
100002d89:	testb	$1, -664(%rbp)
100002d90:	je	0x100002d9e
100002d92:	movq	-648(%rbp), %rdi
100002d99:	callq	0x10001266c ## symbol stub for: __ZdlPv
100002d9e:	testb	$1, -640(%rbp)
100002da5:	je	0x100002db3
100002da7:	movq	-624(%rbp), %rdi
100002dae:	callq	0x10001266c ## symbol stub for: __ZdlPv
100002db3:	movq	-616(%rbp), %rax
100002dba:	movq	-24(%rax), %rax
100002dbe:	leaq	(%rax,%rbp), %rdi
100002dc2:	addq	$-616, %rdi
100002dc9:	movl	$5, 36(%rdi)
100002dd0:	movl	32(%rdi), %esi
100002dd3:	callq	0x100012642 ## symbol stub for: __ZNSt3__18ios_base5clearEj
100002dd8:	movzbl	79721(%rip), %edx
100002ddf:	testb	$1, %dl
100002de2:	je	0x100002df4
100002de4:	movq	79725(%rip), %rsi
100002deb:	movq	79710(%rip), %rdx
100002df2:	jmp	0x100002dfd
100002df4:	shrl	%edx
100002df6:	leaq	79692(%rip), %rsi
100002dfd:	leaq	-616(%rbp), %rdi
100002e04:	callq	0x10000ed82
100002e09:	imull	$1284865837, 16(%rbx), %eax
100002e10:	addl	$1140654204, %eax
100002e15:	movzbl	%al, %r14d
100002e19:	movl	%r14d, %eax
100002e1c:	xorl	$1, %eax
100002e1f:	leaq	-664(%rbp), %rsi
100002e26:	movl	%eax, (%rsi)
100002e28:	movq	%rbx, %rdi
100002e2b:	callq	0x1000069f6
100002e30:	movl	%eax, %edx
100002e32:	movl	%r14d, %ecx
100002e35:	rolb	%cl, %dl
100002e37:	testb	$7, %r14b
100002e3b:	movzbl	%dl, %ecx
100002e3e:	cmovel	%eax, %ecx
100002e41:	leaq	-640(%rbp), %rsi
100002e48:	movb	%cl, (%rsi)
100002e4a:	movq	%rbx, %rdi
100002e4d:	callq	0x1000069fe
100002e52:	leaq	74791(%rip), %rax
100002e59:	leaq	24(%rax), %rcx
100002e5d:	leaq	-200(%rbp), %rbx
100002e64:	movq	%rcx, -416(%rbx)
100002e6b:	addq	$64, %rax
100002e6f:	movq	%rax, (%rbx)
100002e72:	leaq	-608(%rbp), %rdi
100002e79:	callq	0x100005ac2
100002e7e:	leaq	74827(%rip), %rsi
100002e85:	addq	$8, %rsi
100002e89:	leaq	-616(%rbp), %rdi
100002e90:	callq	0x1000125be ## symbol stub for: __ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEED2Ev
100002e95:	movq	%rbx, %rdi
100002e98:	callq	0x100012648 ## symbol stub for: __ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
100002e9d:	movq	74268(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100002ea4:	movq	(%rax), %rax
100002ea7:	cmpq	-24(%rbp), %rax
100002eab:	jne	0x100002eb9
100002ead:	addq	$672, %rsp
100002eb4:	popq	%rbx
100002eb5:	popq	%r14
100002eb7:	popq	%rbp
100002eb8:	retq
100002eb9:	callq	0x1000126b4 ## symbol stub for: ___stack_chk_fail
100002ebe:	movq	%rax, %rbx
100002ec1:	testb	$1, -664(%rbp)
100002ec8:	je	0x100002edb
100002eca:	movq	-648(%rbp), %rdi
100002ed1:	callq	0x10001266c ## symbol stub for: __ZdlPv
100002ed6:	jmp	0x100002edb
100002ed8:	movq	%rax, %rbx
100002edb:	testb	$1, -640(%rbp)
100002ee2:	je	0x100002f06
100002ee4:	movq	-624(%rbp), %rdi
100002eeb:	callq	0x10001266c ## symbol stub for: __ZdlPv
100002ef0:	jmp	0x100002f06
100002ef2:	movq	%rax, %rbx
100002ef5:	jmp	0x100002f06
100002ef7:	movq	%rax, %rbx
100002efa:	leaq	-616(%rbp), %rdi
100002f01:	callq	0x100002c46
100002f06:	movq	%rbx, %rdi
100002f09:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100002f0e:	pushq	%rbp
100002f0f:	movq	%rsp, %rbp
100002f12:	pushq	%r15
100002f14:	pushq	%r14
100002f16:	pushq	%r13
100002f18:	pushq	%r12
100002f1a:	pushq	%rbx
100002f1b:	pushq	%rax
100002f1c:	movq	%rsi, %r14
100002f1f:	movq	%rdi, %rbx
100002f22:	movq	16(%rsi), %rax
100002f26:	movq	%rax, -48(%rbp)
100002f2a:	xorps	%xmm0, %xmm0
100002f2d:	movups	%xmm0, (%rdi)
100002f30:	movq	$0, 16(%rdi)
100002f38:	movl	$263, %esi
100002f3d:	callq	0x100006fe8
100002f42:	movabsq	$6364136223846793005, %r13
100002f4c:	movabsq	$7806831264735756412, %r12
100002f56:	movq	16(%r14), %r15
100002f5a:	movq	%r14, %rdi
100002f5d:	callq	0x100006d12
100002f62:	imulq	%r13, %r15
100002f66:	addq	%r12, %r15
100002f69:	movzbl	%al, %edx
100002f6c:	movl	%r15d, %ecx
100002f6f:	rorb	%cl, %al
100002f71:	testb	$7, %r15b
100002f75:	movzbl	%al, %eax
100002f78:	cmovel	%edx, %eax
100002f7b:	cmpb	%r15b, %al
100002f7e:	je	0x100002f90
100002f80:	xorb	%r15b, %al
100002f83:	movsbl	%al, %esi
100002f86:	movq	%rbx, %rdi
100002f89:	callq	0x10001257c ## symbol stub for: __ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE9push_backEc
100002f8e:	jmp	0x100002f56
100002f90:	movb	(%rbx), %al
100002f92:	testb	$1, %al
100002f94:	jne	0x100002fbf
100002f96:	movl	%eax, %ecx
100002f98:	shrb	%cl
100002f9a:	orb	$7, %cl
100002f9d:	cmpb	$23, %cl
100002fa0:	movzbl	%cl, %ecx
100002fa3:	movl	$25, %edx
100002fa8:	cmovnel	%ecx, %edx
100002fab:	cmpb	$45, %al
100002fad:	movl	$22, %eax
100002fb2:	cmovael	%edx, %eax
100002fb5:	movzbl	%al, %esi
100002fb8:	movl	$22, %eax
100002fbd:	jmp	0x100002fee
100002fbf:	movq	(%rbx), %rax
100002fc2:	movq	8(%rbx), %rcx
100002fc6:	movq	%rcx, %rdx
100002fc9:	orq	$7, %rdx
100002fcd:	cmpq	$23, %rdx
100002fd1:	movl	$25, %edi
100002fd6:	cmovneq	%rdx, %rdi
100002fda:	cmpq	$23, %rcx
100002fde:	movl	$22, %esi
100002fe3:	cmovaeq	%rdi, %rsi
100002fe7:	andq	$-2, %rax
100002feb:	decq	%rax
100002fee:	cmpq	%rax, %rsi
100002ff1:	je	0x100002ffb
100002ff3:	movq	%rbx, %rdi
100002ff6:	callq	0x100006fe8
100002ffb:	movq	%rbx, %rax
100002ffe:	addq	$8, %rsp
100003002:	popq	%rbx
100003003:	popq	%r12
100003005:	popq	%r13
100003007:	popq	%r14
100003009:	popq	%r15
10000300b:	popq	%rbp
10000300c:	retq
10000300d:	jmp	0x100003049
10000300f:	jmp	0x100003011
100003011:	movq	%rax, %r15
100003014:	testb	$1, (%rbx)
100003017:	je	0x100003022
100003019:	movq	16(%rbx), %rdi
10000301d:	callq	0x10001266c ## symbol stub for: __ZdlPv
100003022:	movq	%r15, %rdi
100003025:	callq	0x100012690 ## symbol stub for: ___cxa_begin_catch
10000302a:	movq	-48(%rbp), %rax
10000302e:	movq	%rax, 16(%r14)
100003032:	callq	0x1000126a2 ## symbol stub for: ___cxa_rethrow
100003037:	ud2
100003039:	movq	%rax, %rbx
10000303c:	callq	0x100012696 ## symbol stub for: ___cxa_end_catch
100003041:	movq	%rbx, %rdi
100003044:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100003049:	movq	%rax, %rdi
10000304c:	callq	0x100001625
100003051:	pushq	%rbp
100003052:	movq	%rsp, %rbp
100003055:	pushq	%r14
100003057:	pushq	%rbx
100003058:	subq	$688, %rsp
10000305f:	movq	73818(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100003066:	movq	(%rax), %rax
100003069:	movq	%rax, -24(%rbp)
10000306d:	movl	$4257703146, %ecx
100003072:	leaq	-704(%rbp), %rax
100003079:	movl	%ecx, (%rax)
10000307b:	movl	$3818616261, %ecx
100003080:	movl	%ecx, 4(%rax)
100003083:	movl	$1551962722, %ecx
100003088:	movl	$1823022309, %edx
10000308d:	movl	$2477788100, %edi
100003092:	leaq	-48(%rbp), %r8
100003096:	movl	%edi, (%r8)
100003099:	movl	$3825147063, %edi
10000309e:	movl	%edi, 4(%r8)
1000030a2:	movl	%ecx, 8(%rax)
1000030a5:	movl	%edx, 12(%rax)
1000030a8:	movl	%ecx, 8(%r8)
1000030ac:	movl	%edx, 12(%r8)
1000030b0:	movaps	(%r8), %xmm0
1000030b4:	xorps	(%rax), %xmm0
1000030b7:	movq	%rsi, %rbx
1000030ba:	movaps	%xmm0, (%rax)
1000030bd:	leaq	-680(%rbp), %rsi
1000030c4:	movq	%rax, (%rsi)
1000030c7:	leaq	-648(%rbp), %rdi
1000030ce:	xorl	%edx, %edx
1000030d0:	callq	0x10000e8e0
1000030d5:	leaq	78876(%rip), %rsi
1000030dc:	leaq	-672(%rbp), %rdi
1000030e3:	leaq	-648(%rbp), %rdx
1000030ea:	callq	0x100001217
1000030ef:	leaq	-624(%rbp), %rdi
1000030f6:	leaq	-672(%rbp), %rsi
1000030fd:	movl	$8, %edx
100003102:	callq	0x100001276
100003107:	testb	$1, -672(%rbp)
10000310e:	je	0x10000311c
100003110:	movq	-656(%rbp), %rdi
100003117:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000311c:	testb	$1, -648(%rbp)
100003123:	je	0x100003131
100003125:	movq	-632(%rbp), %rdi
10000312c:	callq	0x10001266c ## symbol stub for: __ZdlPv
100003131:	movq	-624(%rbp), %rax
100003138:	movq	-24(%rax), %rax
10000313c:	leaq	(%rax,%rbp), %rdi
100003140:	addq	$-624, %rdi
100003147:	movl	$5, 36(%rdi)
10000314e:	movl	32(%rdi), %esi
100003151:	callq	0x100012642 ## symbol stub for: __ZNSt3__18ios_base5clearEj
100003156:	leaq	-624(%rbp), %rdi
10000315d:	leaq	-48(%rbp), %rsi
100003161:	callq	0x10001259a ## symbol stub for: __ZNSt3__113basic_istreamIcNS_11char_traitsIcEEErsERj
100003166:	imull	$1284865837, 16(%rbx), %eax
10000316d:	addl	$1140654204, %eax
100003172:	movzbl	%al, %r14d
100003176:	movl	%r14d, %eax
100003179:	xorl	$1, %eax
10000317c:	leaq	-672(%rbp), %rsi
100003183:	movl	%eax, (%rsi)
100003185:	movq	%rbx, %rdi
100003188:	callq	0x1000069f6
10000318d:	movl	%eax, %edx
10000318f:	movl	%r14d, %ecx
100003192:	rolb	%cl, %dl
100003194:	testb	$7, %r14b
100003198:	movzbl	%dl, %ecx
10000319b:	cmovel	%eax, %ecx
10000319e:	leaq	-648(%rbp), %rsi
1000031a5:	movb	%cl, (%rsi)
1000031a7:	movq	%rbx, %rdi
1000031aa:	callq	0x1000069fe
1000031af:	imull	$1284865837, 16(%rbx), %r14d
1000031b7:	addl	$3710385878, %r14d
1000031be:	movl	-48(%rbp), %eax
1000031c1:	xorl	%r14d, %eax
1000031c4:	leaq	-648(%rbp), %rsi
1000031cb:	movl	%eax, (%rsi)
1000031cd:	movq	%rbx, %rdi
1000031d0:	callq	0x1000069f6
1000031d5:	movl	%eax, %edx
1000031d7:	movl	%r14d, %ecx
1000031da:	roll	%cl, %edx
1000031dc:	testb	$31, %r14b
1000031e0:	cmovel	%eax, %edx
1000031e3:	leaq	-672(%rbp), %rsi
1000031ea:	movl	%edx, (%rsi)
1000031ec:	movq	%rbx, %rdi
1000031ef:	callq	0x100006900
1000031f4:	leaq	73493(%rip), %rax
1000031fb:	leaq	24(%rax), %rcx
1000031ff:	leaq	-200(%rbp), %rbx
100003206:	movq	%rcx, -424(%rbx)
10000320d:	addq	$64, %rax
100003211:	movq	%rax, (%rbx)
100003214:	leaq	-608(%rbp), %rdi
10000321b:	callq	0x100005ac2
100003220:	leaq	73529(%rip), %rsi
100003227:	addq	$8, %rsi
10000322b:	leaq	-624(%rbp), %rdi
100003232:	callq	0x100012594 ## symbol stub for: __ZNSt3__113basic_istreamIcNS_11char_traitsIcEEED2Ev
100003237:	movq	%rbx, %rdi
10000323a:	callq	0x100012648 ## symbol stub for: __ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
10000323f:	movq	73338(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100003246:	movq	(%rax), %rax
100003249:	cmpq	-24(%rbp), %rax
10000324d:	jne	0x10000325b
10000324f:	addq	$688, %rsp
100003256:	popq	%rbx
100003257:	popq	%r14
100003259:	popq	%rbp
10000325a:	retq
10000325b:	callq	0x1000126b4 ## symbol stub for: ___stack_chk_fail
100003260:	jmp	0x10000329b
100003262:	movq	%rax, %rbx
100003265:	testb	$1, -672(%rbp)
10000326c:	je	0x10000327f
10000326e:	movq	-656(%rbp), %rdi
100003275:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000327a:	jmp	0x10000327f
10000327c:	movq	%rax, %rbx
10000327f:	testb	$1, -648(%rbp)
100003286:	je	0x1000032aa
100003288:	movq	-632(%rbp), %rdi
10000328f:	callq	0x10001266c ## symbol stub for: __ZdlPv
100003294:	jmp	0x1000032aa
100003296:	movq	%rax, %rbx
100003299:	jmp	0x1000032aa
10000329b:	movq	%rax, %rbx
10000329e:	leaq	-624(%rbp), %rdi
1000032a5:	callq	0x100001552
1000032aa:	movq	%rbx, %rdi
1000032ad:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
1000032b2:	pushq	%rbp
1000032b3:	movq	%rsp, %rbp
1000032b6:	pushq	%r14
1000032b8:	pushq	%rbx
1000032b9:	subq	$688, %rsp
1000032c0:	movq	73209(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
1000032c7:	movq	(%rax), %rax
1000032ca:	movq	%rax, -24(%rbp)
1000032ce:	movl	$3771825130, %ecx
1000032d3:	leaq	-704(%rbp), %rax
1000032da:	movl	%ecx, (%rax)
1000032dc:	movl	$3818613700, %ecx
1000032e1:	movl	%ecx, 4(%rax)
1000032e4:	movl	$1551962722, %ecx
1000032e9:	movl	$1823022309, %edx
1000032ee:	movl	$2477788100, %edi
1000032f3:	leaq	-48(%rbp), %r8
1000032f7:	movl	%edi, (%r8)
1000032fa:	movl	$3825147063, %edi
1000032ff:	movl	%edi, 4(%r8)
100003303:	movl	%ecx, 8(%rax)
100003306:	movl	%edx, 12(%rax)
100003309:	movl	%ecx, 8(%r8)
10000330d:	movl	%edx, 12(%r8)
100003311:	movaps	(%r8), %xmm0
100003315:	xorps	(%rax), %xmm0
100003318:	movq	%rsi, %rbx
10000331b:	movaps	%xmm0, (%rax)
10000331e:	leaq	-688(%rbp), %rsi
100003325:	movq	%rax, (%rsi)
100003328:	leaq	-680(%rbp), %rdi
10000332f:	xorl	%edx, %edx
100003331:	callq	0x10000e8e0
100003336:	leaq	78267(%rip), %rsi
10000333d:	leaq	-656(%rbp), %rdi
100003344:	leaq	-680(%rbp), %rdx
10000334b:	callq	0x100001217
100003350:	leaq	-624(%rbp), %rdi
100003357:	leaq	-656(%rbp), %rsi
10000335e:	movl	$8, %edx
100003363:	callq	0x100001276
100003368:	testb	$1, -656(%rbp)
10000336f:	je	0x10000337d
100003371:	movq	-640(%rbp), %rdi
100003378:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000337d:	testb	$1, -680(%rbp)
100003384:	je	0x100003392
100003386:	movq	-664(%rbp), %rdi
10000338d:	callq	0x10001266c ## symbol stub for: __ZdlPv
100003392:	movq	-624(%rbp), %rax
100003399:	movq	-24(%rax), %rax
10000339d:	leaq	(%rax,%rbp), %rdi
1000033a1:	addq	$-624, %rdi
1000033a8:	movl	$5, 36(%rdi)
1000033af:	movl	32(%rdi), %esi
1000033b2:	callq	0x100012642 ## symbol stub for: __ZNSt3__18ios_base5clearEj
1000033b7:	xorps	%xmm0, %xmm0
1000033ba:	leaq	-656(%rbp), %rsi
1000033c1:	movaps	%xmm0, (%rsi)
1000033c4:	movq	$0, 16(%rsi)
1000033cc:	leaq	-624(%rbp), %rdi
1000033d3:	callq	0x100001384
1000033d8:	imull	$1284865837, 16(%rbx), %eax
1000033df:	addl	$1140654204, %eax
1000033e4:	movzbl	%al, %r14d
1000033e8:	movl	%r14d, %eax
1000033eb:	xorl	$1, %eax
1000033ee:	leaq	-680(%rbp), %rsi
1000033f5:	movl	%eax, (%rsi)
1000033f7:	movq	%rbx, %rdi
1000033fa:	callq	0x1000069f6
1000033ff:	movl	%eax, %edx
100003401:	movl	%r14d, %ecx
100003404:	rolb	%cl, %dl
100003406:	testb	$7, %r14b
10000340a:	movzbl	%dl, %ecx
10000340d:	cmovel	%eax, %ecx
100003410:	leaq	-48(%rbp), %rsi
100003414:	movb	%cl, (%rsi)
100003416:	movq	%rbx, %rdi
100003419:	callq	0x1000069fe
10000341e:	leaq	-656(%rbp), %rsi
100003425:	movq	%rbx, %rdi
100003428:	callq	0x100001f84
10000342d:	testb	$1, -656(%rbp)
100003434:	je	0x100003442
100003436:	movq	-640(%rbp), %rdi
10000343d:	callq	0x10001266c ## symbol stub for: __ZdlPv
100003442:	leaq	72903(%rip), %rax
100003449:	leaq	24(%rax), %rcx
10000344d:	leaq	-200(%rbp), %rbx
100003454:	movq	%rcx, -424(%rbx)
10000345b:	addq	$64, %rax
10000345f:	movq	%rax, (%rbx)
100003462:	leaq	-608(%rbp), %rdi
100003469:	callq	0x100005ac2
10000346e:	leaq	72939(%rip), %rsi
100003475:	addq	$8, %rsi
100003479:	leaq	-624(%rbp), %rdi
100003480:	callq	0x100012594 ## symbol stub for: __ZNSt3__113basic_istreamIcNS_11char_traitsIcEEED2Ev
100003485:	movq	%rbx, %rdi
100003488:	callq	0x100012648 ## symbol stub for: __ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
10000348d:	movq	72748(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100003494:	movq	(%rax), %rax
100003497:	cmpq	-24(%rbp), %rax
10000349b:	jne	0x1000034a9
10000349d:	addq	$688, %rsp
1000034a4:	popq	%rbx
1000034a5:	popq	%r14
1000034a7:	popq	%rbp
1000034a8:	retq
1000034a9:	callq	0x1000126b4 ## symbol stub for: ___stack_chk_fail
1000034ae:	movq	%rax, %rbx
1000034b1:	jmp	0x100003504
1000034b3:	movq	%rax, %rbx
1000034b6:	testb	$1, -656(%rbp)
1000034bd:	je	0x1000034d0
1000034bf:	movq	-640(%rbp), %rdi
1000034c6:	callq	0x10001266c ## symbol stub for: __ZdlPv
1000034cb:	jmp	0x1000034d0
1000034cd:	movq	%rax, %rbx
1000034d0:	testb	$1, -680(%rbp)
1000034d7:	je	0x100003510
1000034d9:	movq	-664(%rbp), %rdi
1000034e0:	callq	0x10001266c ## symbol stub for: __ZdlPv
1000034e5:	jmp	0x100003510
1000034e7:	movq	%rax, %rbx
1000034ea:	jmp	0x100003510
1000034ec:	movq	%rax, %rbx
1000034ef:	testb	$1, -656(%rbp)
1000034f6:	je	0x100003504
1000034f8:	movq	-640(%rbp), %rdi
1000034ff:	callq	0x10001266c ## symbol stub for: __ZdlPv
100003504:	leaq	-624(%rbp), %rdi
10000350b:	callq	0x100001552
100003510:	movq	%rbx, %rdi
100003513:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100003518:	pushq	%rbp
100003519:	movq	%rsp, %rbp
10000351c:	pushq	%r15
10000351e:	pushq	%r14
100003520:	pushq	%r13
100003522:	pushq	%r12
100003524:	pushq	%rbx
100003525:	subq	$328, %rsp
10000352c:	movq	%rsi, %r14
10000352f:	movq	72586(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100003536:	movq	(%rax), %rax
100003539:	movq	%rax, -48(%rbp)
10000353d:	movl	$3888345783, %r13d
100003543:	leaq	-352(%rbp), %rsi
10000354a:	movl	%r13d, (%rsi)
10000354d:	movl	$2476765650, %eax
100003552:	movl	%eax, -284(%rbp)
100003558:	movl	%eax, 4(%rsi)
10000355b:	movl	$904363280, %eax
100003560:	movl	%eax, -280(%rbp)
100003566:	movl	%eax, 8(%rsi)
100003569:	movl	$1289451913, %eax
10000356e:	movl	%eax, -276(%rbp)
100003574:	movl	%eax, 12(%rsi)
100003577:	movl	$3042458773, %eax
10000357c:	movl	%eax, 16(%rsi)
10000357f:	movl	$1451020997, %eax
100003584:	movl	%eax, 20(%rsi)
100003587:	movl	$143817253, %eax
10000358c:	movl	%eax, 24(%rsi)
10000358f:	movl	$1843604414, %eax
100003594:	movl	%eax, 28(%rsi)
100003597:	movl	$1686002040, %eax
10000359c:	movl	%eax, 32(%rsi)
10000359f:	movl	$3334892379, %eax
1000035a4:	movl	%eax, 36(%rsi)
1000035a7:	movl	$260733178, %eax
1000035ac:	movl	%eax, 40(%rsi)
1000035af:	movl	$2982596924, %eax
1000035b4:	movl	%eax, 44(%rsi)
1000035b7:	movl	$3479312209, %eax
1000035bc:	movl	%eax, 48(%rsi)
1000035bf:	movl	$495680290, %eax
1000035c4:	movl	%eax, 52(%rsi)
1000035c7:	movl	$2849424695, %eax
1000035cc:	movl	%eax, 56(%rsi)
1000035cf:	movl	$1827063745, %ecx
1000035d4:	movl	$2477788100, %r12d
1000035da:	leaq	-176(%rbp), %rax
1000035e1:	movl	%r12d, (%rax)
1000035e4:	movl	$3825147063, %r15d
1000035ea:	movl	%r15d, 4(%rax)
1000035ee:	movl	$1551962722, %edx
1000035f3:	movl	%edx, -180(%rbp)
1000035f9:	movl	%edx, 8(%rax)
1000035fc:	movl	$1823022309, %ebx
100003601:	movl	%ebx, 12(%rax)
100003604:	movl	$3660273336, %edx
100003609:	movl	%edx, -272(%rbp)
10000360f:	movl	%edx, 16(%rax)
100003612:	movl	$103805611, %edx
100003617:	movl	%edx, -268(%rbp)
10000361d:	movl	%edx, 20(%rax)
100003620:	movl	$2096371062, %edx
100003625:	movl	%edx, -264(%rbp)
10000362b:	movl	%edx, 24(%rax)
10000362e:	movl	$143739593, %edx
100003633:	movl	%edx, -260(%rbp)
100003639:	movl	%edx, 28(%rax)
10000363c:	movl	$84555836, %edx
100003641:	movl	%edx, -256(%rbp)
100003647:	movl	%edx, 32(%rax)
10000364a:	movl	$2746618383, %edx
10000364f:	movl	%edx, -252(%rbp)
100003655:	movl	%edx, 36(%rax)
100003658:	movl	$1205480410, %edx
10000365d:	movl	%edx, -248(%rbp)
100003663:	movl	%edx, 40(%rax)
100003666:	movl	$3332547421, %edx
10000366b:	movl	%edx, -244(%rbp)
100003671:	movl	%edx, 44(%rax)
100003674:	movl	$2332517680, %edx
100003679:	movl	%edx, 48(%rax)
10000367c:	movl	$1240076099, %edx
100003681:	movl	%edx, 52(%rax)
100003684:	movl	$2847126862, %edx
100003689:	movl	%edx, 56(%rax)
10000368c:	movl	%ecx, 60(%rsi)
10000368f:	movl	%ecx, 60(%rax)
100003692:	xorps	%xmm0, %xmm0
100003695:	movaps	%xmm0, -208(%rbp)
10000369c:	movq	$0, -192(%rbp)
1000036a7:	movaps	(%rax), %xmm0
1000036aa:	xorps	(%rsi), %xmm0
1000036ad:	movaps	%xmm0, (%rsi)
1000036b0:	movaps	16(%rax), %xmm0
1000036b4:	xorps	16(%rsi), %xmm0
1000036b8:	movaps	%xmm0, 16(%rsi)
1000036bc:	movaps	32(%rax), %xmm0
1000036c0:	xorps	32(%rsi), %xmm0
1000036c4:	movaps	%xmm0, 32(%rsi)
1000036c8:	movaps	48(%rax), %xmm0
1000036cc:	xorps	48(%rsi), %xmm0
1000036d0:	movaps	%xmm0, 48(%rsi)
1000036d4:	leaq	-232(%rbp), %rdi
1000036db:	callq	0x100000b40
1000036e0:	testb	$1, -232(%rbp)
1000036e7:	je	0x1000036f2
1000036e9:	movq	-216(%rbp), %rdi
1000036f0:	jmp	0x1000036f9
1000036f2:	leaq	-231(%rbp), %rdi
1000036f9:	movl	$2477788086, %eax
1000036fe:	leaq	-368(%rbp), %rsi
100003705:	movl	%eax, (%rsi)
100003707:	movl	%r15d, 4(%rsi)
10000370b:	movl	-180(%rbp), %ecx
100003711:	movl	%ecx, 8(%rsi)
100003714:	movl	%ebx, 12(%rsi)
100003717:	leaq	-176(%rbp), %rax
10000371e:	movl	%r12d, (%rax)
100003721:	movl	%r15d, -184(%rbp)
100003728:	movl	%r15d, 4(%rax)
10000372c:	movl	%ecx, 8(%rax)
10000372f:	movl	%ebx, 12(%rax)
100003732:	movaps	(%rax), %xmm0
100003735:	xorps	(%rsi), %xmm0
100003738:	movaps	%xmm0, (%rsi)
10000373b:	callq	0x100012762 ## symbol stub for: _popen
100003740:	movq	%rax, %r15
100003743:	testq	%rax, %rax
100003746:	je	0x10000387e
10000374c:	movl	%r13d, -236(%rbp)
100003753:	testb	$1, -208(%rbp)
10000375a:	movl	%r12d, -240(%rbp)
100003761:	movq	%r14, %r13
100003764:	jne	0x100003771
100003766:	movw	$0, -208(%rbp)
10000376f:	jmp	0x100003786
100003771:	movq	-192(%rbp), %rax
100003778:	movb	$0, (%rax)
10000377b:	movq	$0, -200(%rbp)
100003786:	leaq	-176(%rbp), %r14
10000378d:	leaq	-208(%rbp), %r12
100003794:	movq	%r14, %rdi
100003797:	movl	$128, %esi
10000379c:	movq	%r15, %rdx
10000379f:	callq	0x1000126e4 ## symbol stub for: _fgets
1000037a4:	testq	%rax, %rax
1000037a7:	je	0x1000037c1
1000037a9:	movq	%r14, %rdi
1000037ac:	callq	0x10001278c ## symbol stub for: _strlen
1000037b1:	movq	%r12, %rdi
1000037b4:	movq	%r14, %rsi
1000037b7:	movq	%rax, %rdx
1000037ba:	callq	0x10001256a ## symbol stub for: __ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendEPKcm
1000037bf:	jmp	0x100003794
1000037c1:	movq	%r15, %rdi
1000037c4:	callq	0x10001275c ## symbol stub for: _pclose
1000037c9:	movl	%eax, %r14d
1000037cc:	testb	$1, -232(%rbp)
1000037d3:	je	0x1000037e1
1000037d5:	movq	-216(%rbp), %rdi
1000037dc:	callq	0x10001266c ## symbol stub for: __ZdlPv
1000037e1:	testl	%r14d, %r14d
1000037e4:	jne	0x10000390a
1000037ea:	imull	$1284865837, 16(%r13), %eax
1000037f2:	addl	$1140654204, %eax
1000037f7:	movzbl	%al, %r14d
1000037fb:	movl	%r14d, %eax
1000037fe:	xorl	$1, %eax
100003801:	leaq	-176(%rbp), %rsi
100003808:	movl	%eax, (%rsi)
10000380a:	movq	%r13, %rdi
10000380d:	callq	0x1000069f6
100003812:	movl	%eax, %edx
100003814:	movl	%r14d, %ecx
100003817:	rolb	%cl, %dl
100003819:	testb	$7, %r14b
10000381d:	movzbl	%dl, %ecx
100003820:	cmovel	%eax, %ecx
100003823:	leaq	-352(%rbp), %rsi
10000382a:	movb	%cl, (%rsi)
10000382c:	movq	%r13, %rdi
10000382f:	callq	0x1000069fe
100003834:	leaq	-208(%rbp), %rsi
10000383b:	movq	%r13, %rdi
10000383e:	callq	0x100001f84
100003843:	testb	$1, -208(%rbp)
10000384a:	je	0x100003858
10000384c:	movq	-192(%rbp), %rdi
100003853:	callq	0x10001266c ## symbol stub for: __ZdlPv
100003858:	movq	71777(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
10000385f:	movq	(%rax), %rax
100003862:	cmpq	-48(%rbp), %rax
100003866:	jne	0x100003a8a
10000386c:	addq	$328, %rsp
100003873:	popq	%rbx
100003874:	popq	%r12
100003876:	popq	%r13
100003878:	popq	%r14
10000387a:	popq	%r15
10000387c:	popq	%rbp
10000387d:	retq
10000387e:	movl	$32, %edi
100003883:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
100003888:	movq	%rax, %r15
10000388b:	callq	0x1000126ae ## symbol stub for: ___error
100003890:	movl	(%rax), %r14d
100003893:	callq	0x1000125d6 ## symbol stub for: __ZNSt3__115system_categoryEv
100003898:	movl	$4139803828, %edx
10000389d:	leaq	-368(%rbp), %rcx
1000038a4:	movl	%edx, (%rcx)
1000038a6:	movl	$2191080665, %edx
1000038ab:	movl	%edx, 4(%rcx)
1000038ae:	movl	$954498571, %edx
1000038b3:	movl	%edx, 8(%rcx)
1000038b6:	movl	%ebx, 12(%rcx)
1000038b9:	leaq	-176(%rbp), %rdx
1000038c0:	movl	%r12d, (%rdx)
1000038c3:	movl	-184(%rbp), %esi
1000038c9:	movl	%esi, 4(%rdx)
1000038cc:	movl	-180(%rbp), %esi
1000038d2:	movl	%esi, 8(%rdx)
1000038d5:	movl	%ebx, 12(%rdx)
1000038d8:	movaps	(%rdx), %xmm0
1000038db:	xorps	(%rcx), %xmm0
1000038de:	movaps	%xmm0, (%rcx)
1000038e1:	movq	%r15, %rdi
1000038e4:	movl	%r14d, %esi
1000038e7:	movq	%rax, %rdx
1000038ea:	callq	0x100012588 ## symbol stub for: __ZNSt3__112system_errorC1EiRKNS_14error_categoryEPKc
1000038ef:	movq	71562(%rip), %rsi ## literal pool symbol address: __ZTINSt3__112system_errorE
1000038f6:	movq	71491(%rip), %rdx ## literal pool symbol address: __ZNSt3__112system_errorD1Ev
1000038fd:	movq	%r15, %rdi
100003900:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
100003905:	jmp	0x100003a88
10000390a:	movl	$16, %edi
10000390f:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
100003914:	movq	%rax, %r15
100003917:	movl	-236(%rbp), %eax
10000391d:	movl	%eax, -352(%rbp)
100003923:	movl	-284(%rbp), %eax
100003929:	movl	%eax, -348(%rbp)
10000392f:	movl	-280(%rbp), %eax
100003935:	movl	%eax, -344(%rbp)
10000393b:	movl	-276(%rbp), %eax
100003941:	movl	%eax, -340(%rbp)
100003947:	movl	$3057792990, %eax
10000394c:	movl	%eax, -336(%rbp)
100003952:	movl	$1896847054, %eax
100003957:	movl	%eax, -332(%rbp)
10000395d:	movl	$1553752351, %eax
100003962:	movl	%eax, -328(%rbp)
100003968:	movl	$2096640684, %eax
10000396d:	movl	%eax, -324(%rbp)
100003973:	movl	$1634032412, %eax
100003978:	movl	%eax, -320(%rbp)
10000397e:	movl	$2746626666, %eax
100003983:	movl	%eax, -316(%rbp)
100003989:	leaq	-176(%rbp), %rax
100003990:	movl	-240(%rbp), %ecx
100003996:	movl	%ecx, (%rax)
100003998:	movl	-184(%rbp), %ecx
10000399e:	movl	%ecx, 4(%rax)
1000039a1:	movl	-180(%rbp), %ecx
1000039a7:	movl	%ecx, 8(%rax)
1000039aa:	movl	%ebx, 12(%rax)
1000039ad:	movl	-272(%rbp), %ecx
1000039b3:	movl	%ecx, 16(%rax)
1000039b6:	movl	-268(%rbp), %ecx
1000039bc:	movl	%ecx, 20(%rax)
1000039bf:	movl	-264(%rbp), %ecx
1000039c5:	movl	%ecx, 24(%rax)
1000039c8:	movl	-260(%rbp), %ecx
1000039ce:	movl	%ecx, 28(%rax)
1000039d1:	movl	-256(%rbp), %ecx
1000039d7:	movl	%ecx, 32(%rax)
1000039da:	movl	-252(%rbp), %ecx
1000039e0:	movl	%ecx, 36(%rax)
1000039e3:	movl	-248(%rbp), %ecx
1000039e9:	movl	%ecx, -312(%rbp)
1000039ef:	movl	%ecx, 40(%rax)
1000039f2:	movl	-244(%rbp), %ecx
1000039f8:	movl	%ecx, -308(%rbp)
1000039fe:	movl	%ecx, 44(%rax)
100003a01:	movaps	(%rax), %xmm0
100003a04:	xorps	-352(%rbp), %xmm0
100003a0b:	movaps	%xmm0, -352(%rbp)
100003a12:	movaps	16(%rax), %xmm0
100003a16:	xorps	-336(%rbp), %xmm0
100003a1d:	movaps	%xmm0, -336(%rbp)
100003a24:	movaps	32(%rax), %xmm0
100003a28:	xorps	-320(%rbp), %xmm0
100003a2f:	movaps	%xmm0, -320(%rbp)
100003a36:	leaq	-176(%rbp), %rdi
100003a3d:	movl	%r14d, %esi
100003a40:	callq	0x10001264e ## symbol stub for: __ZNSt3__19to_stringEi
100003a45:	leaq	-232(%rbp), %rdi
100003a4c:	leaq	-352(%rbp), %rsi
100003a53:	leaq	-176(%rbp), %rdx
100003a5a:	callq	0x100001cec
100003a5f:	movb	$1, %bl
100003a61:	leaq	-232(%rbp), %rsi
100003a68:	movq	%r15, %rdi
100003a6b:	callq	0x10001254c ## symbol stub for: __ZNSt13runtime_errorC1ERKNSt3__112basic_stringIcNS0_11char_traitsIcEENS0_9allocatorIcEEEE
100003a70:	xorl	%ebx, %ebx
100003a72:	movq	71183(%rip), %rsi ## literal pool symbol address: __ZTISt13runtime_error
100003a79:	movq	71072(%rip), %rdx ## literal pool symbol address: __ZNSt13runtime_errorD1Ev
100003a80:	movq	%r15, %rdi
100003a83:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
100003a88:	ud2
100003a8a:	callq	0x1000126b4 ## symbol stub for: ___stack_chk_fail
100003a8f:	movq	%rax, %r14
100003a92:	testb	$1, -232(%rbp)
100003a99:	je	0x100003aa7
100003a9b:	movq	-216(%rbp), %rdi
100003aa2:	callq	0x10001266c ## symbol stub for: __ZdlPv
100003aa7:	testb	$1, -176(%rbp)
100003aae:	je	0x100003abc
100003ab0:	movq	-160(%rbp), %rdi
100003ab7:	callq	0x10001266c ## symbol stub for: __ZdlPv
100003abc:	testb	%bl, %bl
100003abe:	jne	0x100003ae3
100003ac0:	jmp	0x100003b26
100003ac2:	movq	%rax, %r14
100003ac5:	testb	$1, -176(%rbp)
100003acc:	je	0x100003ae3
100003ace:	movq	-160(%rbp), %rdi
100003ad5:	callq	0x10001266c ## symbol stub for: __ZdlPv
100003ada:	jmp	0x100003ae3
100003adc:	jmp	0x100003afa
100003ade:	jmp	0x100003aed
100003ae0:	movq	%rax, %r14
100003ae3:	movq	%r15, %rdi
100003ae6:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
100003aeb:	jmp	0x100003b26
100003aed:	movq	%rax, %r14
100003af0:	movq	%r15, %rdi
100003af3:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
100003af8:	jmp	0x100003b11
100003afa:	movq	%rax, %r14
100003afd:	jmp	0x100003b11
100003aff:	jmp	0x100003b01
100003b01:	movq	%rax, %r14
100003b04:	jmp	0x100003b26
100003b06:	movq	%rax, %r14
100003b09:	movq	%r15, %rdi
100003b0c:	callq	0x10001275c ## symbol stub for: _pclose
100003b11:	testb	$1, -232(%rbp)
100003b18:	je	0x100003b26
100003b1a:	movq	-216(%rbp), %rdi
100003b21:	callq	0x10001266c ## symbol stub for: __ZdlPv
100003b26:	testb	$1, -208(%rbp)
100003b2d:	je	0x100003b3b
100003b2f:	movq	-192(%rbp), %rdi
100003b36:	callq	0x10001266c ## symbol stub for: __ZdlPv
100003b3b:	movq	%r14, %rdi
100003b3e:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100003b43:	pushq	%rbp
100003b44:	movq	%rsp, %rbp
100003b47:	pushq	%r14
100003b49:	pushq	%rbx
100003b4a:	subq	$112, %rsp
100003b4e:	movq	%rsi, %rbx
100003b51:	movq	%rdi, %rsi
100003b54:	movq	71013(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100003b5b:	movq	(%rax), %rax
100003b5e:	movq	%rax, -24(%rbp)
100003b62:	leaq	-88(%rbp), %rdi
100003b66:	callq	0x100002f0e
100003b6b:	leaq	76278(%rip), %rdi
100003b72:	leaq	-88(%rbp), %rsi
100003b76:	callq	0x10000efde
100003b7b:	testq	%rax, %rax
100003b7e:	jne	0x100003c37
100003b84:	leaq	-64(%rbp), %rcx
100003b88:	movl	$4294967295, (%rcx)
100003b8e:	leaq	76243(%rip), %rdi
100003b95:	leaq	-88(%rbp), %rdx
100003b99:	movq	%rdx, %rsi
100003b9c:	callq	0x10000f67c
100003ba1:	movl	-64(%rbp), %edi
100003ba4:	cmpl	$-1, %edi
100003ba7:	je	0x100003bc8
100003ba9:	movl	$9, %esi
100003bae:	callq	0x10001272c ## symbol stub for: _kill
100003bb3:	movl	-64(%rbp), %edi
100003bb6:	movl	$4294967295, -64(%rbp)
100003bbd:	xorl	%esi, %esi
100003bbf:	xorl	%edx, %edx
100003bc1:	xorl	%ecx, %ecx
100003bc3:	callq	0x100012792 ## symbol stub for: _wait4
100003bc8:	imull	$1284865837, 16(%rbx), %eax
100003bcf:	addl	$1140654204, %eax
100003bd4:	movzbl	%al, %r14d
100003bd8:	movl	%r14d, %eax
100003bdb:	xorl	$1, %eax
100003bde:	leaq	-64(%rbp), %rsi
100003be2:	movl	%eax, (%rsi)
100003be4:	movq	%rbx, %rdi
100003be7:	callq	0x1000069f6
100003bec:	movl	%eax, %edx
100003bee:	movl	%r14d, %ecx
100003bf1:	rolb	%cl, %dl
100003bf3:	testb	$7, %r14b
100003bf7:	movzbl	%dl, %ecx
100003bfa:	cmovel	%eax, %ecx
100003bfd:	leaq	-128(%rbp), %rsi
100003c01:	movb	%cl, (%rsi)
100003c03:	movq	%rbx, %rdi
100003c06:	callq	0x1000069fe
100003c0b:	testb	$1, -88(%rbp)
100003c0f:	je	0x100003c1a
100003c11:	movq	-72(%rbp), %rdi
100003c15:	callq	0x10001266c ## symbol stub for: __ZdlPv
100003c1a:	movq	70815(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100003c21:	movq	(%rax), %rax
100003c24:	cmpq	-24(%rbp), %rax
100003c28:	jne	0x100003cff
100003c2e:	addq	$112, %rsp
100003c32:	popq	%rbx
100003c33:	popq	%r14
100003c35:	popq	%rbp
100003c36:	retq
100003c37:	movl	$16, %edi
100003c3c:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
100003c41:	movq	%rax, %rbx
100003c44:	movl	$4140199606, %eax
100003c49:	leaq	-128(%rbp), %rsi
100003c4d:	movl	%eax, (%rsi)
100003c4f:	movl	$3281678277, %eax
100003c54:	movl	%eax, 4(%rsi)
100003c57:	movl	$820279825, %eax
100003c5c:	movl	%eax, 8(%rsi)
100003c5f:	movl	$13122697, %eax
100003c64:	movl	%eax, 12(%rsi)
100003c67:	movl	$3192533962, %eax
100003c6c:	movl	%eax, 16(%rsi)
100003c6f:	movl	$1951191762, %eax
100003c74:	movl	%eax, 20(%rsi)
100003c77:	movl	$427848723, %eax
100003c7c:	movl	%eax, 24(%rsi)
100003c7f:	movl	$143739565, %eax
100003c84:	movl	%eax, 28(%rsi)
100003c87:	movl	$2477788100, %ecx
100003c8c:	leaq	-64(%rbp), %rax
100003c90:	movl	%ecx, (%rax)
100003c92:	movl	$3825147063, %ecx
100003c97:	movl	%ecx, 4(%rax)
100003c9a:	movl	$1551962722, %ecx
100003c9f:	movl	%ecx, 8(%rax)
100003ca2:	movl	$1823022309, %ecx
100003ca7:	movl	%ecx, 12(%rax)
100003caa:	movl	$3660273336, %ecx
100003caf:	movl	%ecx, 16(%rax)
100003cb2:	movl	$103805611, %ecx
100003cb7:	movl	%ecx, 20(%rax)
100003cba:	movl	$2096371062, %ecx
100003cbf:	movl	%ecx, 24(%rax)
100003cc2:	movl	$143739593, %ecx
100003cc7:	movl	%ecx, 28(%rax)
100003cca:	movaps	(%rax), %xmm0
100003ccd:	xorps	(%rsi), %xmm0
100003cd0:	movaps	%xmm0, (%rsi)
100003cd3:	movaps	16(%rax), %xmm0
100003cd7:	xorps	16(%rsi), %xmm0
100003cdb:	movaps	%xmm0, 16(%rsi)
100003cdf:	movq	%rbx, %rdi
100003ce2:	callq	0x100012546 ## symbol stub for: __ZNSt13runtime_errorC1EPKc
100003ce7:	movq	70554(%rip), %rsi ## literal pool symbol address: __ZTISt13runtime_error
100003cee:	movq	70443(%rip), %rdx ## literal pool symbol address: __ZNSt13runtime_errorD1Ev
100003cf5:	movq	%rbx, %rdi
100003cf8:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
100003cfd:	ud2
100003cff:	callq	0x1000126b4 ## symbol stub for: ___stack_chk_fail
100003d04:	jmp	0x100003d35
100003d06:	movq	%rax, %r14
100003d09:	movq	%rbx, %rdi
100003d0c:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
100003d11:	jmp	0x100003d38
100003d13:	movq	%rax, %r14
100003d16:	leaq	-64(%rbp), %rdi
100003d1a:	callq	0x100003d50
100003d1f:	jmp	0x100003d38
100003d21:	movq	%rax, %r14
100003d24:	jmp	0x100003d47
100003d26:	movq	%rax, %r14
100003d29:	testl	%edx, %edx
100003d2b:	je	0x100003d47
100003d2d:	movq	%r14, %rdi
100003d30:	callq	0x100001625
100003d35:	movq	%rax, %r14
100003d38:	testb	$1, -88(%rbp)
100003d3c:	je	0x100003d47
100003d3e:	movq	-72(%rbp), %rdi
100003d42:	callq	0x10001266c ## symbol stub for: __ZdlPv
100003d47:	movq	%r14, %rdi
100003d4a:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100003d4f:	nop
100003d50:	pushq	%rbp
100003d51:	movq	%rsp, %rbp
100003d54:	pushq	%rbx
100003d55:	pushq	%rax
100003d56:	movq	%rdi, %rbx
100003d59:	movl	(%rdi), %edi
100003d5b:	cmpl	$-1, %edi
100003d5e:	je	0x100003d7d
100003d60:	movl	$9, %esi
100003d65:	callq	0x10001272c ## symbol stub for: _kill
100003d6a:	movl	(%rbx), %edi
100003d6c:	movl	$4294967295, (%rbx)
100003d72:	xorl	%esi, %esi
100003d74:	xorl	%edx, %edx
100003d76:	xorl	%ecx, %ecx
100003d78:	callq	0x100012792 ## symbol stub for: _wait4
100003d7d:	addq	$8, %rsp
100003d81:	popq	%rbx
100003d82:	popq	%rbp
100003d83:	retq
100003d84:	movq	%rax, %rdi
100003d87:	callq	0x100001625
100003d8c:	pushq	%rbp
100003d8d:	movq	%rsp, %rbp
100003d90:	pushq	%r14
100003d92:	pushq	%rbx
100003d93:	subq	$112, %rsp
100003d97:	movq	%rsi, %rbx
100003d9a:	movq	%rdi, %rsi
100003d9d:	movq	70428(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100003da4:	movq	(%rax), %rax
100003da7:	movq	%rax, -24(%rbp)
100003dab:	leaq	-88(%rbp), %rdi
100003daf:	callq	0x100002f0e
100003db4:	leaq	75693(%rip), %rdi
100003dbb:	leaq	-88(%rbp), %rsi
100003dbf:	callq	0x10000fd00
100003dc4:	testq	%rax, %rax
100003dc7:	je	0x100003e47
100003dc9:	leaq	75672(%rip), %rdi
100003dd0:	movq	%rax, %rsi
100003dd3:	callq	0x10000fe30
100003dd8:	imull	$1284865837, 16(%rbx), %eax
100003ddf:	addl	$1140654204, %eax
100003de4:	movzbl	%al, %r14d
100003de8:	movl	%r14d, %eax
100003deb:	xorl	$1, %eax
100003dee:	leaq	-64(%rbp), %rsi
100003df2:	movl	%eax, (%rsi)
100003df4:	movq	%rbx, %rdi
100003df7:	callq	0x1000069f6
100003dfc:	movl	%eax, %edx
100003dfe:	movl	%r14d, %ecx
100003e01:	rolb	%cl, %dl
100003e03:	testb	$7, %r14b
100003e07:	movzbl	%dl, %ecx
100003e0a:	cmovel	%eax, %ecx
100003e0d:	leaq	-128(%rbp), %rsi
100003e11:	movb	%cl, (%rsi)
100003e13:	movq	%rbx, %rdi
100003e16:	callq	0x1000069fe
100003e1b:	testb	$1, -88(%rbp)
100003e1f:	je	0x100003e2a
100003e21:	movq	-72(%rbp), %rdi
100003e25:	callq	0x10001266c ## symbol stub for: __ZdlPv
100003e2a:	movq	70287(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100003e31:	movq	(%rax), %rax
100003e34:	cmpq	-24(%rbp), %rax
100003e38:	jne	0x100003f05
100003e3e:	addq	$112, %rsp
100003e42:	popq	%rbx
100003e43:	popq	%r14
100003e45:	popq	%rbp
100003e46:	retq
100003e47:	movl	$16, %edi
100003e4c:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
100003e51:	movq	%rax, %rbx
100003e54:	movl	$4140199606, %eax
100003e59:	leaq	-128(%rbp), %rsi
100003e5d:	movl	%eax, (%rsi)
100003e5f:	movl	$3281678277, %eax
100003e64:	movl	%eax, 4(%rsi)
100003e67:	movl	$820279825, %eax
100003e6c:	movl	%eax, 8(%rsi)
100003e6f:	movl	$63388809, %eax
100003e74:	movl	%eax, 12(%rsi)
100003e77:	movl	$3041752780, %eax
100003e7c:	movl	%eax, 16(%rsi)
100003e7f:	movl	$105618654, %eax
100003e84:	movl	%eax, 20(%rsi)
100003e87:	movl	$2096371062, %eax
100003e8c:	movl	%eax, 24(%rsi)
100003e8f:	movl	$143739593, %edx
100003e94:	movl	%edx, 28(%rsi)
100003e97:	movl	$2477788100, %edi
100003e9c:	leaq	-64(%rbp), %rcx
100003ea0:	movl	%edi, (%rcx)
100003ea2:	movl	$3825147063, %edi
100003ea7:	movl	%edi, 4(%rcx)
100003eaa:	movl	$1551962722, %edi
100003eaf:	movl	%edi, 8(%rcx)
100003eb2:	movl	$1823022309, %edi
100003eb7:	movl	%edi, 12(%rcx)
100003eba:	movl	$3660273336, %edi
100003ebf:	movl	%edi, 16(%rcx)
100003ec2:	movl	$103805611, %edi
100003ec7:	movl	%edi, 20(%rcx)
100003eca:	movl	%eax, 24(%rcx)
100003ecd:	movl	%edx, 28(%rcx)
100003ed0:	movaps	(%rcx), %xmm0
100003ed3:	xorps	(%rsi), %xmm0
100003ed6:	movaps	%xmm0, (%rsi)
100003ed9:	movaps	16(%rcx), %xmm0
100003edd:	xorps	16(%rsi), %xmm0
100003ee1:	movaps	%xmm0, 16(%rsi)
100003ee5:	movq	%rbx, %rdi
100003ee8:	callq	0x100012546 ## symbol stub for: __ZNSt13runtime_errorC1EPKc
100003eed:	movq	70036(%rip), %rsi ## literal pool symbol address: __ZTISt13runtime_error
100003ef4:	movq	69925(%rip), %rdx ## literal pool symbol address: __ZNSt13runtime_errorD1Ev
100003efb:	movq	%rbx, %rdi
100003efe:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
100003f03:	ud2
100003f05:	callq	0x1000126b4 ## symbol stub for: ___stack_chk_fail
100003f0a:	jmp	0x100003f1e
100003f0c:	movq	%rax, %r14
100003f0f:	movq	%rbx, %rdi
100003f12:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
100003f17:	jmp	0x100003f21
100003f19:	movq	%rax, %r14
100003f1c:	jmp	0x100003f30
100003f1e:	movq	%rax, %r14
100003f21:	testb	$1, -88(%rbp)
100003f25:	je	0x100003f30
100003f27:	movq	-72(%rbp), %rdi
100003f2b:	callq	0x10001266c ## symbol stub for: __ZdlPv
100003f30:	movq	%r14, %rdi
100003f33:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100003f38:	pushq	%rbp
100003f39:	movq	%rsp, %rbp
100003f3c:	pushq	%r15
100003f3e:	pushq	%r14
100003f40:	pushq	%rbx
100003f41:	subq	$152, %rsp
100003f48:	movq	%rsi, %rbx
100003f4b:	movq	%rdi, %r15
100003f4e:	movq	69995(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100003f55:	movq	(%rax), %rax
100003f58:	movq	%rax, -32(%rbp)
100003f5c:	leaq	-136(%rbp), %rdi
100003f63:	movq	%r15, %rsi
100003f66:	callq	0x100002f0e
100003f6b:	leaq	75254(%rip), %rdi
100003f72:	leaq	-136(%rbp), %rsi
100003f79:	callq	0x10000fd00
100003f7e:	movq	%rax, %r14
100003f81:	testq	%rax, %rax
100003f84:	je	0x10000406e
100003f8a:	leaq	-112(%rbp), %rdi
100003f8e:	movq	%r15, %rsi
100003f91:	callq	0x100002f0e
100003f96:	leaq	-88(%rbp), %rdi
100003f9a:	movq	%r15, %rsi
100003f9d:	callq	0x100002f0e
100003fa2:	testb	$1, -112(%rbp)
100003fa6:	je	0x100003fae
100003fa8:	movq	-96(%rbp), %rsi
100003fac:	jmp	0x100003fb2
100003fae:	leaq	-111(%rbp), %rsi
100003fb2:	addq	$40, %r14
100003fb6:	testb	$1, -88(%rbp)
100003fba:	je	0x100003fc2
100003fbc:	movq	-72(%rbp), %rdx
100003fc0:	jmp	0x100003fc6
100003fc2:	leaq	-87(%rbp), %rdx
100003fc6:	movq	%r14, %rdi
100003fc9:	callq	0x10000427c
100003fce:	testb	%al, %al
100003fd0:	je	0x100004132
100003fd6:	imull	$1284865837, 16(%rbx), %eax
100003fdd:	addl	$1140654204, %eax
100003fe2:	movzbl	%al, %r14d
100003fe6:	movl	%r14d, %eax
100003fe9:	xorl	$1, %eax
100003fec:	leaq	-64(%rbp), %rsi
100003ff0:	movl	%eax, (%rsi)
100003ff2:	movq	%rbx, %rdi
100003ff5:	callq	0x1000069f6
100003ffa:	movl	%eax, %edx
100003ffc:	movl	%r14d, %ecx
100003fff:	rolb	%cl, %dl
100004001:	testb	$7, %r14b
100004005:	movzbl	%dl, %ecx
100004008:	cmovel	%eax, %ecx
10000400b:	leaq	-176(%rbp), %rsi
100004012:	movb	%cl, (%rsi)
100004014:	movq	%rbx, %rdi
100004017:	callq	0x1000069fe
10000401c:	testb	$1, -88(%rbp)
100004020:	je	0x10000402b
100004022:	movq	-72(%rbp), %rdi
100004026:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000402b:	testb	$1, -112(%rbp)
10000402f:	je	0x10000403a
100004031:	movq	-96(%rbp), %rdi
100004035:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000403a:	testb	$1, -136(%rbp)
100004041:	je	0x10000404c
100004043:	movq	-120(%rbp), %rdi
100004047:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000404c:	movq	69741(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100004053:	movq	(%rax), %rax
100004056:	cmpq	-32(%rbp), %rax
10000405a:	jne	0x10000420b
100004060:	addq	$152, %rsp
100004067:	popq	%rbx
100004068:	popq	%r14
10000406a:	popq	%r15
10000406c:	popq	%rbp
10000406d:	retq
10000406e:	movl	$16, %edi
100004073:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
100004078:	movq	%rax, %rbx
10000407b:	movl	$4140199606, %eax
100004080:	leaq	-176(%rbp), %rsi
100004087:	movl	%eax, (%rsi)
100004089:	movl	$3281678277, %eax
10000408e:	movl	%eax, 4(%rsi)
100004091:	movl	$820279825, %eax
100004096:	movl	%eax, 8(%rsi)
100004099:	movl	$63388809, %eax
10000409e:	movl	%eax, 12(%rsi)
1000040a1:	movl	$3041752780, %eax
1000040a6:	movl	%eax, 16(%rsi)
1000040a9:	movl	$105618654, %eax
1000040ae:	movl	%eax, 20(%rsi)
1000040b1:	movl	$2096371062, %eax
1000040b6:	movl	%eax, 24(%rsi)
1000040b9:	movl	$143739593, %edx
1000040be:	movl	%edx, 28(%rsi)
1000040c1:	movl	$2477788100, %edi
1000040c6:	leaq	-64(%rbp), %rcx
1000040ca:	movl	%edi, (%rcx)
1000040cc:	movl	$3825147063, %edi
1000040d1:	movl	%edi, 4(%rcx)
1000040d4:	movl	$1551962722, %edi
1000040d9:	movl	%edi, 8(%rcx)
1000040dc:	movl	$1823022309, %edi
1000040e1:	movl	%edi, 12(%rcx)
1000040e4:	movl	$3660273336, %edi
1000040e9:	movl	%edi, 16(%rcx)
1000040ec:	movl	$103805611, %edi
1000040f1:	movl	%edi, 20(%rcx)
1000040f4:	movl	%eax, 24(%rcx)
1000040f7:	movl	%edx, 28(%rcx)
1000040fa:	movaps	(%rcx), %xmm0
1000040fd:	xorps	(%rsi), %xmm0
100004100:	movaps	%xmm0, (%rsi)
100004103:	movaps	16(%rcx), %xmm0
100004107:	xorps	16(%rsi), %xmm0
10000410b:	movaps	%xmm0, 16(%rsi)
10000410f:	movq	%rbx, %rdi
100004112:	callq	0x100012546 ## symbol stub for: __ZNSt13runtime_errorC1EPKc
100004117:	movq	69482(%rip), %rsi ## literal pool symbol address: __ZTISt13runtime_error
10000411e:	movq	69371(%rip), %rdx ## literal pool symbol address: __ZNSt13runtime_errorD1Ev
100004125:	movq	%rbx, %rdi
100004128:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
10000412d:	jmp	0x100004209
100004132:	movl	$32, %edi
100004137:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
10000413c:	movq	%rax, %rbx
10000413f:	callq	0x1000126ae ## symbol stub for: ___error
100004144:	movl	(%rax), %r14d
100004147:	callq	0x1000125d6 ## symbol stub for: __ZNSt3__115system_categoryEv
10000414c:	movl	$4292438690, %edx
100004151:	leaq	-176(%rbp), %rcx
100004158:	movl	%edx, (%rcx)
10000415a:	movl	$2548005074, %edx
10000415f:	movl	%edx, 4(%rcx)
100004162:	movl	$753807885, %edx
100004167:	movl	%edx, 8(%rcx)
10000416a:	movl	$512324224, %edx
10000416f:	movl	%edx, 12(%rcx)
100004172:	movl	$2823692509, %edx
100004177:	movl	%edx, 16(%rcx)
10000417a:	movl	$1963956184, %edx
10000417f:	movl	%edx, 20(%rcx)
100004182:	movl	$278425630, %edx
100004187:	movl	%edx, 24(%rcx)
10000418a:	movl	$143739593, %esi
10000418f:	movl	%esi, 28(%rcx)
100004192:	movl	$2477788100, %edi
100004197:	leaq	-64(%rbp), %rdx
10000419b:	movl	%edi, (%rdx)
10000419d:	movl	$3825147063, %edi
1000041a2:	movl	%edi, 4(%rdx)
1000041a5:	movl	$1551962722, %edi
1000041aa:	movl	%edi, 8(%rdx)
1000041ad:	movl	$1823022309, %edi
1000041b2:	movl	%edi, 12(%rdx)
1000041b5:	movl	$3660273336, %edi
1000041ba:	movl	%edi, 16(%rdx)
1000041bd:	movl	$103805611, %edi
1000041c2:	movl	%edi, 20(%rdx)
1000041c5:	movl	$2096371062, %edi
1000041ca:	movl	%edi, 24(%rdx)
1000041cd:	movl	%esi, 28(%rdx)
1000041d0:	movaps	(%rdx), %xmm0
1000041d3:	xorps	(%rcx), %xmm0
1000041d6:	movaps	%xmm0, (%rcx)
1000041d9:	movaps	16(%rdx), %xmm0
1000041dd:	xorps	16(%rcx), %xmm0
1000041e1:	movaps	%xmm0, 16(%rcx)
1000041e5:	movq	%rbx, %rdi
1000041e8:	movl	%r14d, %esi
1000041eb:	movq	%rax, %rdx
1000041ee:	callq	0x100012588 ## symbol stub for: __ZNSt3__112system_errorC1EiRKNS_14error_categoryEPKc
1000041f3:	movq	69254(%rip), %rsi ## literal pool symbol address: __ZTINSt3__112system_errorE
1000041fa:	movq	69183(%rip), %rdx ## literal pool symbol address: __ZNSt3__112system_errorD1Ev
100004201:	movq	%rbx, %rdi
100004204:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
100004209:	ud2
10000420b:	callq	0x1000126b4 ## symbol stub for: ___stack_chk_fail
100004210:	jmp	0x100004241
100004212:	jmp	0x100004214
100004214:	movq	%rax, %r14
100004217:	movq	%rbx, %rdi
10000421a:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
10000421f:	jmp	0x100004244
100004221:	jmp	0x100004237
100004223:	movq	%rax, %r14
100004226:	movq	%rbx, %rdi
100004229:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
10000422e:	jmp	0x100004262
100004230:	movq	%rax, %r14
100004233:	jmp	0x100004253
100004235:	jmp	0x100004237
100004237:	movq	%rax, %r14
10000423a:	jmp	0x100004262
10000423c:	movq	%rax, %r14
10000423f:	jmp	0x100004274
100004241:	movq	%rax, %r14
100004244:	testb	$1, -88(%rbp)
100004248:	je	0x100004253
10000424a:	movq	-72(%rbp), %rdi
10000424e:	callq	0x10001266c ## symbol stub for: __ZdlPv
100004253:	testb	$1, -112(%rbp)
100004257:	je	0x100004262
100004259:	movq	-96(%rbp), %rdi
10000425d:	callq	0x10001266c ## symbol stub for: __ZdlPv
100004262:	testb	$1, -136(%rbp)
100004269:	je	0x100004274
10000426b:	movq	-120(%rbp), %rdi
10000426f:	callq	0x10001266c ## symbol stub for: __ZdlPv
100004274:	movq	%r14, %rdi
100004277:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000427c:	pushq	%rbp
10000427d:	movq	%rsp, %rbp
100004280:	pushq	%r15
100004282:	pushq	%r14
100004284:	pushq	%r12
100004286:	pushq	%rbx
100004287:	subq	$112, %rsp
10000428b:	movq	%rdx, %rbx
10000428e:	movq	%rsi, %r15
100004291:	movq	%rdi, %r14
100004294:	movq	69157(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
10000429b:	movq	(%rax), %rax
10000429e:	movq	%rax, -40(%rbp)
1000042a2:	movq	$0, -104(%rbp)
1000042aa:	movl	(%rdi), %edi
1000042ac:	cmpl	$-1, %edi
1000042af:	je	0x1000042d0
1000042b1:	movl	$9, %esi
1000042b6:	callq	0x10001272c ## symbol stub for: _kill
1000042bb:	movl	(%r14), %edi
1000042be:	movl	$4294967295, (%r14)
1000042c5:	xorl	%esi, %esi
1000042c7:	xorl	%edx, %edx
1000042c9:	xorl	%ecx, %ecx
1000042cb:	callq	0x100012792 ## symbol stub for: _wait4
1000042d0:	leaq	-104(%rbp), %rcx
1000042d4:	movq	%r15, %rdi
1000042d7:	movq	%rbx, %rsi
1000042da:	xorl	%edx, %edx
1000042dc:	callq	0x10001271a ## symbol stub for: _getaddrinfo
1000042e1:	movl	$4294967295, %ebx
1000042e6:	testl	%eax, %eax
1000042e8:	je	0x10000433b
1000042ea:	xorl	%r14d, %r14d
1000042ed:	callq	0x1000126ae ## symbol stub for: ___error
1000042f2:	movl	(%rax), %r15d
1000042f5:	movq	-104(%rbp), %rdi
1000042f9:	testq	%rdi, %rdi
1000042fc:	je	0x100004303
1000042fe:	callq	0x1000126fc ## symbol stub for: _freeaddrinfo
100004303:	cmpl	$-1, %ebx
100004306:	je	0x10000430f
100004308:	movl	%ebx, %edi
10000430a:	callq	0x1000126c0 ## symbol stub for: _close
10000430f:	callq	0x1000126ae ## symbol stub for: ___error
100004314:	movl	%r15d, (%rax)
100004317:	movq	69026(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
10000431e:	movq	(%rax), %rax
100004321:	cmpq	-40(%rbp), %rax
100004325:	jne	0x1000043fa
10000432b:	movl	%r14d, %eax
10000432e:	addq	$112, %rsp
100004332:	popq	%rbx
100004333:	popq	%r12
100004335:	popq	%r14
100004337:	popq	%r15
100004339:	popq	%rbp
10000433a:	retq
10000433b:	movq	-104(%rbp), %r12
10000433f:	testq	%r12, %r12
100004342:	je	0x1000043e3
100004348:	cmpl	$1, 8(%r12)
10000434e:	jne	0x100004393
100004350:	cmpl	$6, 12(%r12)
100004356:	jne	0x100004393
100004358:	movl	4(%r12), %edi
10000435d:	movl	$1, %esi
100004362:	movl	$6, %edx
100004367:	callq	0x100012786 ## symbol stub for: _socket
10000436c:	movl	%eax, %r15d
10000436f:	cmpl	$-1, %eax
100004372:	je	0x100004393
100004374:	movq	32(%r12), %rsi
100004379:	movl	16(%r12), %edx
10000437e:	movl	%r15d, %edi
100004381:	callq	0x1000126c6 ## symbol stub for: _connect
100004386:	cmpl	$-1, %eax
100004389:	jne	0x1000043a3
10000438b:	movl	%r15d, %edi
10000438e:	callq	0x1000126c0 ## symbol stub for: _close
100004393:	movq	40(%r12), %r12
100004398:	testq	%r12, %r12
10000439b:	jne	0x100004348
10000439d:	movl	$4294967295, %r15d
1000043a3:	movq	-104(%rbp), %rdi
1000043a7:	movq	$0, -104(%rbp)
1000043af:	callq	0x1000126fc ## symbol stub for: _freeaddrinfo
1000043b4:	cmpl	$-1, %r15d
1000043b8:	je	0x1000042ea
1000043be:	callq	0x1000126f0 ## symbol stub for: _fork
1000043c3:	movl	%eax, %r12d
1000043c6:	cmpl	$-1, %eax
1000043c9:	je	0x1000043ef
1000043cb:	testl	%r12d, %r12d
1000043ce:	je	0x1000043ff
1000043d0:	movl	%r15d, %edi
1000043d3:	callq	0x1000126c0 ## symbol stub for: _close
1000043d8:	movl	%r12d, (%r14)
1000043db:	movb	$1, %r14b
1000043de:	jmp	0x1000042ed
1000043e3:	xorl	%edi, %edi
1000043e5:	callq	0x1000126fc ## symbol stub for: _freeaddrinfo
1000043ea:	jmp	0x1000042ea
1000043ef:	xorl	%r14d, %r14d
1000043f2:	movl	%r15d, %ebx
1000043f5:	jmp	0x1000042ed
1000043fa:	callq	0x1000126b4 ## symbol stub for: ___stack_chk_fail
1000043ff:	callq	0x10001277a ## symbol stub for: _setsid
100004404:	cmpl	$-1, %eax
100004407:	je	0x100004501
10000440d:	movl	%r15d, %edi
100004410:	xorl	%esi, %esi
100004412:	callq	0x1000126cc ## symbol stub for: _dup2
100004417:	cmpl	$-1, %eax
10000441a:	je	0x100004501
100004420:	movl	%r15d, %edi
100004423:	movl	$1, %esi
100004428:	callq	0x1000126cc ## symbol stub for: _dup2
10000442d:	cmpl	$-1, %eax
100004430:	je	0x100004501
100004436:	movl	%r15d, %edi
100004439:	movl	$2, %esi
10000443e:	callq	0x1000126cc ## symbol stub for: _dup2
100004443:	cmpl	$-1, %eax
100004446:	je	0x100004501
10000444c:	movl	%r15d, %edi
10000444f:	callq	0x1000126c0 ## symbol stub for: _close
100004454:	cmpl	$-1, %eax
100004457:	je	0x100004501
10000445d:	movl	$4258884075, %eax
100004462:	leaq	-144(%rbp), %rdi
100004469:	movl	%eax, (%rdi)
10000446b:	movl	$2341234328, %eax
100004470:	movl	%eax, 4(%rdi)
100004473:	movl	$1551962722, %eax
100004478:	movl	%eax, 8(%rdi)
10000447b:	movl	$1823022309, %edx
100004480:	movl	%edx, 12(%rdi)
100004483:	movl	$2477810409, %esi
100004488:	leaq	-128(%rbp), %rcx
10000448c:	movl	%esi, (%rcx)
10000448e:	movl	$3825147063, %esi
100004493:	movl	%esi, 4(%rcx)
100004496:	movl	%eax, 8(%rcx)
100004499:	movl	%edx, 12(%rcx)
10000449c:	movl	$2477788100, %r8d
1000044a2:	leaq	-96(%rbp), %r9
1000044a6:	movl	%r8d, (%r9)
1000044a9:	movl	%esi, 4(%r9)
1000044ad:	movl	%eax, 8(%r9)
1000044b1:	movl	%edx, 12(%r9)
1000044b5:	movq	%r9, %r10
1000044b8:	movaps	(%r10), %xmm0
1000044bc:	xorps	(%rdi), %xmm0
1000044bf:	movaps	%xmm0, (%rdi)
1000044c2:	movq	%rdi, (%r9)
1000044c5:	leaq	-64(%rbp), %r10
1000044c9:	movl	%r8d, (%r10)
1000044cc:	movl	%esi, 4(%r10)
1000044d0:	movl	%eax, 8(%r10)
1000044d4:	movl	%edx, 12(%r10)
1000044d8:	movaps	(%r10), %xmm0
1000044dc:	xorps	(%rcx), %xmm0
1000044df:	movaps	%xmm0, (%rcx)
1000044e2:	movq	%rcx, 8(%r9)
1000044e6:	movq	$0, 16(%r9)
1000044ee:	movq	68563(%rip), %rax ## literal pool symbol address: _environ
1000044f5:	movq	(%rax), %rdx
1000044f8:	leaq	-96(%rbp), %rsi
1000044fc:	callq	0x1000126d2 ## symbol stub for: _execve
100004501:	movl	$127, %edi
100004506:	callq	0x1000126ba ## symbol stub for: __exit
10000450b:	ud2
10000450d:	movq	%rax, %rdi
100004510:	testl	%edx, %edx
100004512:	je	0x10000451c
100004514:	callq	0x100001625
100004519:	movq	%rax, %rdi
10000451c:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100004521:	pushq	%rbp
100004522:	movq	%rsp, %rbp
100004525:	pushq	%r14
100004527:	pushq	%rbx
100004528:	subq	$112, %rsp
10000452c:	movq	%rsi, %rbx
10000452f:	movq	%rdi, %rsi
100004532:	movq	68487(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100004539:	movq	(%rax), %rax
10000453c:	movq	%rax, -24(%rbp)
100004540:	leaq	-88(%rbp), %rdi
100004544:	callq	0x100002f0e
100004549:	leaq	73752(%rip), %rdi
100004550:	leaq	-88(%rbp), %rsi
100004554:	callq	0x10000fd00
100004559:	movq	%rax, %r14
10000455c:	testq	%rax, %rax
10000455f:	je	0x1000045fe
100004565:	movl	40(%r14), %edi
100004569:	cmpl	$-1, %edi
10000456c:	je	0x10000458f
10000456e:	movl	$9, %esi
100004573:	callq	0x10001272c ## symbol stub for: _kill
100004578:	movl	40(%r14), %edi
10000457c:	movl	$4294967295, 40(%r14)
100004584:	xorl	%esi, %esi
100004586:	xorl	%edx, %edx
100004588:	xorl	%ecx, %ecx
10000458a:	callq	0x100012792 ## symbol stub for: _wait4
10000458f:	imull	$1284865837, 16(%rbx), %eax
100004596:	addl	$1140654204, %eax
10000459b:	movzbl	%al, %r14d
10000459f:	movl	%r14d, %eax
1000045a2:	xorl	$1, %eax
1000045a5:	leaq	-64(%rbp), %rsi
1000045a9:	movl	%eax, (%rsi)
1000045ab:	movq	%rbx, %rdi
1000045ae:	callq	0x1000069f6
1000045b3:	movl	%eax, %edx
1000045b5:	movl	%r14d, %ecx
1000045b8:	rolb	%cl, %dl
1000045ba:	testb	$7, %r14b
1000045be:	movzbl	%dl, %ecx
1000045c1:	cmovel	%eax, %ecx
1000045c4:	leaq	-128(%rbp), %rsi
1000045c8:	movb	%cl, (%rsi)
1000045ca:	movq	%rbx, %rdi
1000045cd:	callq	0x1000069fe
1000045d2:	testb	$1, -88(%rbp)
1000045d6:	je	0x1000045e1
1000045d8:	movq	-72(%rbp), %rdi
1000045dc:	callq	0x10001266c ## symbol stub for: __ZdlPv
1000045e1:	movq	68312(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
1000045e8:	movq	(%rax), %rax
1000045eb:	cmpq	-24(%rbp), %rax
1000045ef:	jne	0x1000046bc
1000045f5:	addq	$112, %rsp
1000045f9:	popq	%rbx
1000045fa:	popq	%r14
1000045fc:	popq	%rbp
1000045fd:	retq
1000045fe:	movl	$16, %edi
100004603:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
100004608:	movq	%rax, %rbx
10000460b:	movl	$4140199606, %eax
100004610:	leaq	-128(%rbp), %rsi
100004614:	movl	%eax, (%rsi)
100004616:	movl	$3281678277, %eax
10000461b:	movl	%eax, 4(%rsi)
10000461e:	movl	$820279825, %eax
100004623:	movl	%eax, 8(%rsi)
100004626:	movl	$63388809, %eax
10000462b:	movl	%eax, 12(%rsi)
10000462e:	movl	$3041752780, %eax
100004633:	movl	%eax, 16(%rsi)
100004636:	movl	$105618654, %eax
10000463b:	movl	%eax, 20(%rsi)
10000463e:	movl	$2096371062, %eax
100004643:	movl	%eax, 24(%rsi)
100004646:	movl	$143739593, %edx
10000464b:	movl	%edx, 28(%rsi)
10000464e:	movl	$2477788100, %edi
100004653:	leaq	-64(%rbp), %rcx
100004657:	movl	%edi, (%rcx)
100004659:	movl	$3825147063, %edi
10000465e:	movl	%edi, 4(%rcx)
100004661:	movl	$1551962722, %edi
100004666:	movl	%edi, 8(%rcx)
100004669:	movl	$1823022309, %edi
10000466e:	movl	%edi, 12(%rcx)
100004671:	movl	$3660273336, %edi
100004676:	movl	%edi, 16(%rcx)
100004679:	movl	$103805611, %edi
10000467e:	movl	%edi, 20(%rcx)
100004681:	movl	%eax, 24(%rcx)
100004684:	movl	%edx, 28(%rcx)
100004687:	movaps	(%rcx), %xmm0
10000468a:	xorps	(%rsi), %xmm0
10000468d:	movaps	%xmm0, (%rsi)
100004690:	movaps	16(%rcx), %xmm0
100004694:	xorps	16(%rsi), %xmm0
100004698:	movaps	%xmm0, 16(%rsi)
10000469c:	movq	%rbx, %rdi
10000469f:	callq	0x100012546 ## symbol stub for: __ZNSt13runtime_errorC1EPKc
1000046a4:	movq	68061(%rip), %rsi ## literal pool symbol address: __ZTISt13runtime_error
1000046ab:	movq	67950(%rip), %rdx ## literal pool symbol address: __ZNSt13runtime_errorD1Ev
1000046b2:	movq	%rbx, %rdi
1000046b5:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
1000046ba:	ud2
1000046bc:	callq	0x1000126b4 ## symbol stub for: ___stack_chk_fail
1000046c1:	jmp	0x1000046e4
1000046c3:	movq	%rax, %r14
1000046c6:	movq	%rbx, %rdi
1000046c9:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
1000046ce:	jmp	0x1000046e7
1000046d0:	movq	%rax, %r14
1000046d3:	jmp	0x1000046f6
1000046d5:	movq	%rax, %r14
1000046d8:	testl	%edx, %edx
1000046da:	je	0x1000046f6
1000046dc:	movq	%r14, %rdi
1000046df:	callq	0x100001625
1000046e4:	movq	%rax, %r14
1000046e7:	testb	$1, -88(%rbp)
1000046eb:	je	0x1000046f6
1000046ed:	movq	-72(%rbp), %rdi
1000046f1:	callq	0x10001266c ## symbol stub for: __ZdlPv
1000046f6:	movq	%r14, %rdi
1000046f9:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
1000046fe:	pushq	%rbp
1000046ff:	movq	%rsp, %rbp
100004702:	pushq	%r15
100004704:	pushq	%r14
100004706:	pushq	%r13
100004708:	pushq	%r12
10000470a:	pushq	%rbx
10000470b:	subq	$184, %rsp
100004712:	movq	%rsi, -120(%rbp)
100004716:	movq	%rdi, %r12
100004719:	imull	$1284865837, 16(%rdi), %ebx
100004720:	callq	0x100006b78
100004725:	addl	$3710385878, %ebx
10000472b:	movl	%eax, %esi
10000472d:	movl	%ebx, %ecx
10000472f:	rorl	%cl, %esi
100004731:	testb	$31, %bl
100004734:	cmovel	%eax, %esi
100004737:	xorl	%ebx, %esi
100004739:	leaq	-64(%rbp), %rbx
10000473d:	movq	%rbx, %rdi
100004740:	callq	0x100007126
100004745:	movq	8(%rbx), %rax
100004749:	cmpq	(%rbx), %rax
10000474c:	je	0x1000048b9
100004752:	movl	$40, %r14d
100004758:	xorl	%r13d, %r13d
10000475b:	leaq	-112(%rbp), %rbx
10000475f:	leaq	-88(%rbp), %r15
100004763:	movq	%r12, -128(%rbp)
100004767:	movq	%rbx, %rdi
10000476a:	movq	%r12, %rsi
10000476d:	callq	0x100002f0e
100004772:	movq	%r15, %rdi
100004775:	movq	%r12, %rsi
100004778:	callq	0x100002f0e
10000477d:	movq	%r15, %rdx
100004780:	movq	%r13, %r15
100004783:	leaq	-224(%rbp), %r12
10000478a:	movq	%r12, %rdi
10000478d:	movq	%rbx, %rsi
100004790:	callq	0x1000072ae
100004795:	movq	-64(%rbp), %rbx
100004799:	leaq	(%rbx,%r14), %rax
10000479d:	movq	%rax, -136(%rbp)
1000047a4:	leaq	(%rbx,%r14), %r13
1000047a8:	addq	$-40, %r13
1000047ac:	movq	%r13, %rdi
1000047af:	movq	%r12, %rsi
1000047b2:	callq	0x100012624 ## symbol stub for: __ZNSt3__16localeaSERKS0_
1000047b7:	leaq	-216(%rbp), %rax
1000047be:	movups	(%rax), %xmm0
1000047c1:	movups	%xmm0, 8(%r13)
1000047c6:	movups	16(%rax), %xmm0
1000047ca:	movups	%xmm0, 24(%r13)
1000047cf:	movq	-136(%rbp), %rdi
1000047d6:	leaq	-184(%rbp), %rsi
1000047dd:	callq	0x10000e4d2
1000047e2:	movq	-168(%rbp), %rax
1000047e9:	movq	%rax, 56(%r13)
1000047ed:	testb	$1, 64(%r13)
1000047f2:	je	0x1000047fe
1000047f4:	movq	40(%rbx,%r14), %rdi
1000047f9:	callq	0x10001266c ## symbol stub for: __ZdlPv
1000047fe:	leaq	(%rbx,%r14), %rax
100004802:	addq	$24, %rax
100004806:	leaq	-216(%rbp), %rdx
10000480d:	movq	72(%rdx), %rcx
100004811:	movq	%rcx, 16(%rax)
100004815:	movups	56(%rdx), %xmm0
100004819:	movups	%xmm0, (%rax)
10000481c:	movw	$0, -160(%rbp)
100004825:	movq	-176(%rbp), %r12
10000482c:	testq	%r12, %r12
10000482f:	movq	%r15, %r13
100004832:	je	0x100004859
100004834:	movq	$-1, %rax
10000483b:	lock
10000483c:	xaddq	%rax, 8(%r12)
100004842:	testq	%rax, %rax
100004845:	jne	0x100004859
100004847:	movq	(%r12), %rax
10000484b:	movq	%r12, %rdi
10000484e:	callq	*16(%rax)
100004851:	movq	%r12, %rdi
100004854:	callq	0x1000125dc ## symbol stub for: __ZNSt3__119__shared_weak_count14__release_weakEv
100004859:	leaq	-224(%rbp), %rdi
100004860:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
100004865:	testb	$1, -88(%rbp)
100004869:	leaq	-112(%rbp), %rbx
10000486d:	leaq	-88(%rbp), %r15
100004871:	je	0x10000487c
100004873:	movq	-72(%rbp), %rdi
100004877:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000487c:	testb	$1, -112(%rbp)
100004880:	movq	-128(%rbp), %r12
100004884:	je	0x10000488f
100004886:	movq	-96(%rbp), %rdi
10000488a:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000488f:	incq	%r13
100004892:	movq	-56(%rbp), %rax
100004896:	subq	-64(%rbp), %rax
10000489a:	sarq	$3, %rax
10000489e:	movabsq	$3353953467947191203, %rcx
1000048a8:	imulq	%rcx, %rax
1000048ac:	addq	$88, %r14
1000048b0:	cmpq	%rax, %r13
1000048b3:	jb	0x100004767
1000048b9:	leaq	72384(%rip), %rdi
1000048c0:	callq	0x100012606 ## symbol stub for: __ZNSt3__15mutex4lockEv
1000048c5:	leaq	72900(%rip), %rdi
1000048cc:	callq	0x10000e51c
1000048d1:	movaps	-64(%rbp), %xmm0
1000048d5:	movaps	%xmm0, 72884(%rip)
1000048dc:	movq	-48(%rbp), %rax
1000048e0:	movq	%rax, 72889(%rip)
1000048e7:	xorps	%xmm0, %xmm0
1000048ea:	movaps	%xmm0, -64(%rbp)
1000048ee:	movq	$0, -48(%rbp)
1000048f6:	leaq	72323(%rip), %rdi
1000048fd:	callq	0x10001260c ## symbol stub for: __ZNSt3__15mutex6unlockEv
100004902:	movq	-120(%rbp), %r14
100004906:	imull	$1284865837, 16(%r14), %eax
10000490e:	addl	$1140654204, %eax
100004913:	movzbl	%al, %ebx
100004916:	movl	%ebx, %eax
100004918:	xorl	$1, %eax
10000491b:	leaq	-112(%rbp), %rsi
10000491f:	movl	%eax, (%rsi)
100004921:	movq	%r14, %rdi
100004924:	callq	0x1000069f6
100004929:	movl	%eax, %edx
10000492b:	movl	%ebx, %ecx
10000492d:	rolb	%cl, %dl
10000492f:	testb	$7, %bl
100004932:	movzbl	%dl, %ecx
100004935:	cmovel	%eax, %ecx
100004938:	leaq	-88(%rbp), %rsi
10000493c:	movb	%cl, (%rsi)
10000493e:	movq	%r14, %rdi
100004941:	callq	0x1000069fe
100004946:	leaq	-224(%rbp), %rdi
10000494d:	leaq	-64(%rbp), %rax
100004951:	movq	%rax, (%rdi)
100004954:	callq	0x1000058a2
100004959:	addq	$184, %rsp
100004960:	popq	%rbx
100004961:	popq	%r12
100004963:	popq	%r13
100004965:	popq	%r14
100004967:	popq	%r15
100004969:	popq	%rbp
10000496a:	retq
10000496b:	jmp	0x10000496f
10000496d:	jmp	0x10000496f
10000496f:	movq	%rax, %rbx
100004972:	jmp	0x10000499a
100004974:	movq	%rax, %rbx
100004977:	jmp	0x10000498b
100004979:	movq	%rax, %rbx
10000497c:	testb	$1, -88(%rbp)
100004980:	je	0x10000498b
100004982:	movq	-72(%rbp), %rdi
100004986:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000498b:	testb	$1, -112(%rbp)
10000498f:	je	0x10000499a
100004991:	movq	-96(%rbp), %rdi
100004995:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000499a:	leaq	-224(%rbp), %rdi
1000049a1:	leaq	-64(%rbp), %rax
1000049a5:	movq	%rax, (%rdi)
1000049a8:	callq	0x1000058a2
1000049ad:	movq	%rbx, %rdi
1000049b0:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
1000049b5:	pushq	%rbp
1000049b6:	movq	%rsp, %rbp
1000049b9:	pushq	%r15
1000049bb:	pushq	%r14
1000049bd:	pushq	%r13
1000049bf:	pushq	%r12
1000049c1:	pushq	%rbx
1000049c2:	subq	$136, %rsp
1000049c9:	movq	%rsi, -152(%rbp)
1000049d0:	movl	%edi, -124(%rbp)
1000049d3:	movq	67302(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
1000049da:	movq	(%rax), %rax
1000049dd:	movq	%rax, -48(%rbp)
1000049e1:	leaq	-176(%rbp), %rsi
1000049e8:	movq	$0, (%rsi)
1000049ef:	movabsq	$8589934592, %rax
1000049f9:	movq	%rax, 8(%rsi)
1000049fd:	movl	$20, %edi
100004a02:	xorl	%edx, %edx
100004a04:	callq	0x100012780 ## symbol stub for: _sigaction
100004a09:	leaq	-96(%rbp), %rdi
100004a0d:	callq	0x100000ca8
100004a12:	testb	$1, 72391(%rip)
100004a19:	je	0x100004a27
100004a1b:	movq	72398(%rip), %rdi
100004a22:	callq	0x10001266c ## symbol stub for: __ZdlPv
100004a27:	movq	-80(%rbp), %rax
100004a2b:	movq	%rax, 72382(%rip)
100004a32:	movups	-96(%rbp), %xmm0
100004a36:	movups	%xmm0, 72355(%rip)
100004a3d:	movl	$3822871530, %eax
100004a42:	leaq	-144(%rbp), %r15
100004a49:	movl	%eax, (%r15)
100004a4c:	movl	$3825147077, %eax
100004a51:	movl	%eax, 4(%r15)
100004a55:	movl	$1551962722, %r12d
100004a5b:	movl	%r12d, 8(%r15)
100004a5f:	movl	$1823022309, %r13d
100004a65:	movl	%r13d, 12(%r15)
100004a69:	movl	$2477788100, %r14d
100004a6f:	leaq	-64(%rbp), %rax
100004a73:	movl	%r14d, (%rax)
100004a76:	movl	$3825147063, %ebx
100004a7b:	movl	%ebx, 4(%rax)
100004a7e:	movl	%r12d, 8(%rax)
100004a82:	movl	%r13d, 12(%rax)
100004a86:	movaps	(%rax), %xmm0
100004a89:	xorps	(%r15), %xmm0
100004a8d:	movaps	%xmm0, (%r15)
100004a91:	leaq	-160(%rbp), %rsi
100004a98:	movq	%r15, (%rsi)
100004a9b:	leaq	-120(%rbp), %rdi
100004a9f:	xorl	%edx, %edx
100004aa1:	callq	0x10000e8e0
100004aa6:	leaq	72243(%rip), %rsi
100004aad:	leaq	-96(%rbp), %rdi
100004ab1:	leaq	-120(%rbp), %rdx
100004ab5:	callq	0x100001217
100004aba:	testb	$1, 72247(%rip)
100004ac1:	je	0x100004acf
100004ac3:	movq	72254(%rip), %rdi
100004aca:	callq	0x10001266c ## symbol stub for: __ZdlPv
100004acf:	movq	-80(%rbp), %rax
100004ad3:	movq	%rax, 72238(%rip)
100004ada:	movups	-96(%rbp), %xmm0
100004ade:	movups	%xmm0, 72211(%rip)
100004ae5:	movw	$0, -96(%rbp)
100004aeb:	testb	$1, -120(%rbp)
100004aef:	je	0x100004afa
100004af1:	movq	-104(%rbp), %rdi
100004af5:	callq	0x10001266c ## symbol stub for: __ZdlPv
100004afa:	movl	$4258753258, %eax
100004aff:	movl	%eax, -144(%rbp)
100004b05:	movl	$3825147075, %eax
100004b0a:	movl	%eax, -140(%rbp)
100004b10:	movl	%r12d, -136(%rbp)
100004b17:	movl	%r13d, -132(%rbp)
100004b1e:	leaq	-64(%rbp), %rax
100004b22:	movl	%r14d, (%rax)
100004b25:	movl	%ebx, 4(%rax)
100004b28:	movl	%r12d, 8(%rax)
100004b2c:	movl	%r13d, 12(%rax)
100004b30:	movaps	(%rax), %xmm0
100004b33:	xorps	-144(%rbp), %xmm0
100004b3a:	movaps	%xmm0, -144(%rbp)
100004b41:	leaq	-160(%rbp), %rsi
100004b48:	movq	%r15, (%rsi)
100004b4b:	leaq	-120(%rbp), %rdi
100004b4f:	xorl	%edx, %edx
100004b51:	callq	0x10000e8e0
100004b56:	leaq	72091(%rip), %rsi
100004b5d:	leaq	-96(%rbp), %rdi
100004b61:	leaq	-120(%rbp), %rdx
100004b65:	callq	0x100001217
100004b6a:	testb	$1, 72095(%rip)
100004b71:	je	0x100004b7f
100004b73:	movq	72102(%rip), %rdi
100004b7a:	callq	0x10001266c ## symbol stub for: __ZdlPv
100004b7f:	movq	-80(%rbp), %rax
100004b83:	movq	%rax, 72086(%rip)
100004b8a:	movups	-96(%rbp), %xmm0
100004b8e:	movups	%xmm0, 72059(%rip)
100004b95:	movw	$0, -96(%rbp)
100004b9b:	testb	$1, -120(%rbp)
100004b9f:	je	0x100004baa
100004ba1:	movq	-104(%rbp), %rdi
100004ba5:	callq	0x10001266c ## symbol stub for: __ZdlPv
100004baa:	movslq	-124(%rbp), %rcx
100004bae:	movq	-152(%rbp), %rsi
100004bb5:	leaq	(%rsi,%rcx,8), %rdx
100004bb9:	xorps	%xmm0, %xmm0
100004bbc:	leaq	-96(%rbp), %r14
100004bc0:	movaps	%xmm0, (%r14)
100004bc4:	movq	$0, 16(%r14)
100004bcc:	movq	%r14, %rdi
100004bcf:	callq	0x10000e574
100004bd4:	leaq	72021(%rip), %rdi
100004bdb:	callq	0x10000e6f6
100004be0:	leaq	-96(%rbp), %rbx
100004be4:	movaps	(%rbx), %xmm0
100004be7:	movaps	%xmm0, 72002(%rip)
100004bee:	movq	16(%rbx), %rax
100004bf2:	movq	%rax, 72007(%rip)
100004bf9:	xorps	%xmm0, %xmm0
100004bfc:	movaps	%xmm0, (%rbx)
100004bff:	movq	$0, 16(%rbx)
100004c07:	leaq	-120(%rbp), %rdi
100004c0b:	movq	%r14, (%rdi)
100004c0e:	callq	0x10000582e
100004c13:	movq	%rbx, %rdi
100004c16:	callq	0x100000db4
100004c1b:	testb	$1, 71974(%rip)
100004c22:	je	0x100004c30
100004c24:	movq	71981(%rip), %rdi
100004c2b:	callq	0x10001266c ## symbol stub for: __ZdlPv
100004c30:	movq	-80(%rbp), %rax
100004c34:	movq	%rax, 71965(%rip)
100004c3b:	movups	-96(%rbp), %xmm0
100004c3f:	movups	%xmm0, 71938(%rip)
100004c46:	movq	$10, 71951(%rip)
100004c51:	movq	66664(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100004c58:	movq	(%rax), %rax
100004c5b:	cmpq	-48(%rbp), %rax
100004c5f:	jne	0x100004c73
100004c61:	addq	$136, %rsp
100004c68:	popq	%rbx
100004c69:	popq	%r12
100004c6b:	popq	%r13
100004c6d:	popq	%r14
100004c6f:	popq	%r15
100004c71:	popq	%rbp
100004c72:	retq
100004c73:	callq	0x1000126b4 ## symbol stub for: ___stack_chk_fail
100004c78:	jmp	0x100004c7a
100004c7a:	movq	%rax, %rbx
100004c7d:	testb	$1, -120(%rbp)
100004c81:	je	0x100004c91
100004c83:	movq	-104(%rbp), %rdi
100004c87:	callq	0x10001266c ## symbol stub for: __ZdlPv
100004c8c:	jmp	0x100004c91
100004c8e:	movq	%rax, %rbx
100004c91:	movq	%rbx, %rdi
100004c94:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100004c99:	pushq	%rbp
100004c9a:	movq	%rsp, %rbp
100004c9d:	pushq	%r14
100004c9f:	pushq	%rbx
100004ca0:	subq	$16, %rsp
100004ca4:	movl	$8, %edi
100004ca9:	callq	0x100012678 ## symbol stub for: __Znwm
100004cae:	movq	%rax, %r14
100004cb1:	movq	%rax, %rdi
100004cb4:	callq	0x1000125ca ## symbol stub for: __ZNSt3__115__thread_structC1Ev
100004cb9:	movl	$8, %edi
100004cbe:	callq	0x100012678 ## symbol stub for: __Znwm
100004cc3:	movq	%r14, (%rax)
100004cc6:	movq	%rax, -32(%rbp)
100004cca:	leaq	45851(%rip), %rdx
100004cd1:	leaq	-24(%rbp), %rdi
100004cd5:	xorl	%esi, %esi
100004cd7:	movq	%rax, %rcx
100004cda:	callq	0x100012768 ## symbol stub for: _pthread_create
100004cdf:	testl	%eax, %eax
100004ce1:	jne	0x100004d0e
100004ce3:	leaq	-32(%rbp), %rdi
100004ce7:	movq	$0, (%rdi)
100004cee:	callq	0x1000101e8
100004cf3:	leaq	-24(%rbp), %rdi
100004cf7:	callq	0x10001262a ## symbol stub for: __ZNSt3__16thread6detachEv
100004cfc:	leaq	-24(%rbp), %rdi
100004d00:	callq	0x100012630 ## symbol stub for: __ZNSt3__16threadD1Ev
100004d05:	addq	$16, %rsp
100004d09:	popq	%rbx
100004d0a:	popq	%r14
100004d0c:	popq	%rbp
100004d0d:	retq
100004d0e:	leaq	60796(%rip), %rsi ## literal pool for: "thread constructor failed"
100004d15:	movl	%eax, %edi
100004d17:	callq	0x1000125f4 ## symbol stub for: __ZNSt3__120__throw_system_errorEiPKc
100004d1c:	ud2
100004d1e:	movq	%rax, %rbx
100004d21:	leaq	-24(%rbp), %rdi
100004d25:	callq	0x100012630 ## symbol stub for: __ZNSt3__16threadD1Ev
100004d2a:	jmp	0x100004d52
100004d2c:	movq	%rax, %rbx
100004d2f:	movq	%r14, %rdi
100004d32:	callq	0x1000125d0 ## symbol stub for: __ZNSt3__115__thread_structD1Ev
100004d37:	jmp	0x100004d3c
100004d39:	movq	%rax, %rbx
100004d3c:	movq	%r14, %rdi
100004d3f:	callq	0x10001266c ## symbol stub for: __ZdlPv
100004d44:	jmp	0x100004d52
100004d46:	movq	%rax, %rbx
100004d49:	leaq	-32(%rbp), %rdi
100004d4d:	callq	0x1000101e8
100004d52:	movq	%rbx, %rdi
100004d55:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100004d5a:	pushq	%rbp
100004d5b:	movq	%rsp, %rbp
100004d5e:	pushq	%r15
100004d60:	pushq	%r14
100004d62:	pushq	%r13
100004d64:	pushq	%r12
100004d66:	pushq	%rbx
100004d67:	subq	$168, %rsp
100004d6e:	leaq	-184(%rbp), %rbx
100004d75:	movq	%rbx, %rdi
100004d78:	callq	0x100001d42
100004d7d:	movq	(%rbx), %rax
100004d80:	movq	8(%rbx), %rcx
100004d84:	subq	%rax, %rcx
100004d87:	movq	%rax, -160(%rbp)
100004d8e:	movq	%rcx, -152(%rbp)
100004d95:	movq	$0, -144(%rbp)
100004da0:	leaq	-88(%rbp), %rdi
100004da4:	movl	$1048576, %esi
100004da9:	callq	0x10000685a
100004dae:	movq	-88(%rbp), %rax
100004db2:	movq	-80(%rbp), %rcx
100004db6:	subq	%rax, %rcx
100004db9:	leaq	-136(%rbp), %rbx
100004dc0:	movq	%rax, (%rbx)
100004dc3:	movq	%rcx, 8(%rbx)
100004dc7:	movq	$0, 16(%rbx)
100004dcf:	leaq	-112(%rbp), %rsi
100004dd3:	movl	$3710385875, (%rsi)
100004dd9:	movq	%rbx, %rdi
100004ddc:	callq	0x1000069f6
100004de1:	roll	$22, %eax
100004de4:	leaq	-64(%rbp), %rsi
100004de8:	movl	%eax, (%rsi)
100004dea:	movq	%rbx, %rdi
100004ded:	callq	0x100006900
100004df2:	imull	$1284865837, 16(%rbx), %eax
100004df9:	addl	$1140654204, %eax
100004dfe:	movzbl	%al, %r14d
100004e02:	movl	%r14d, %eax
100004e05:	xorl	$1, %eax
100004e08:	leaq	-64(%rbp), %rsi
100004e0c:	movl	%eax, (%rsi)
100004e0e:	movq	%rbx, %rdi
100004e11:	callq	0x1000069f6
100004e16:	movl	%eax, %edx
100004e18:	movl	%r14d, %ecx
100004e1b:	rolb	%cl, %dl
100004e1d:	testb	$7, %r14b
100004e21:	movzbl	%dl, %ecx
100004e24:	cmovel	%eax, %ecx
100004e27:	leaq	-112(%rbp), %rsi
100004e2b:	movb	%cl, (%rsi)
100004e2d:	movq	%rbx, %rdi
100004e30:	callq	0x1000069fe
100004e35:	leaq	-160(%rbp), %rbx
100004e3c:	leaq	-64(%rbp), %r14
100004e40:	leaq	-136(%rbp), %r15
100004e47:	movq	-144(%rbp), %r13
100004e4e:	movq	%rbx, %rdi
100004e51:	callq	0x100006d12
100004e56:	movabsq	$6364136223846793005, %rcx
100004e60:	imulq	%rcx, %r13
100004e64:	movabsq	$7806831264735756412, %rcx
100004e6e:	addq	%rcx, %r13
100004e71:	movzbl	%al, %edx
100004e74:	movl	%r13d, %ecx
100004e77:	rorb	%cl, %al
100004e79:	testb	$7, %r13b
100004e7d:	movzbl	%al, %r12d
100004e81:	cmovel	%edx, %r12d
100004e85:	cmpb	%r13b, %r12b
100004e88:	je	0x100004fba
100004e8e:	xorb	%r13b, %r12b
100004e91:	cmpb	$11, %r12b
100004e95:	jae	0x1000050d9
100004e9b:	movq	%r14, %rdi
100004e9e:	movq	%rbx, %rsi
100004ea1:	callq	0x100002f0e
100004ea6:	movq	%r15, %rdi
100004ea9:	movq	%r14, %rsi
100004eac:	callq	0x100001f84
100004eb1:	movq	-120(%rbp), %r13
100004eb5:	movzbl	%r12b, %eax
100004eb9:	decl	%eax
100004ebb:	leaq	730(%rip), %rcx
100004ec2:	movslq	(%rcx,%rax,4), %rax
100004ec6:	addq	%rcx, %rax
100004ec9:	jmpq	*%rax
100004ecb:	movq	%rbx, %rdi
100004ece:	movq	%r15, %rsi
100004ed1:	callq	0x100002c98
100004ed6:	jmp	0x100004f35
100004ed8:	movq	%rbx, %rdi
100004edb:	movq	%r15, %rsi
100004ede:	callq	0x100003b43
100004ee3:	jmp	0x100004f35
100004ee5:	movq	%r15, %rsi
100004ee8:	callq	0x100003518
100004eed:	jmp	0x100004f35
100004eef:	movq	%rbx, %rdi
100004ef2:	movq	%r15, %rsi
100004ef5:	callq	0x1000046fe
100004efa:	jmp	0x100004f35
100004efc:	movq	%r15, %rsi
100004eff:	callq	0x1000032b2
100004f04:	jmp	0x100004f35
100004f06:	movq	%rbx, %rdi
100004f09:	movq	%r15, %rsi
100004f0c:	callq	0x100004521
100004f11:	jmp	0x100004f35
100004f13:	movq	%r15, %rsi
100004f16:	callq	0x100003051
100004f1b:	jmp	0x100004f35
100004f1d:	movq	%rbx, %rdi
100004f20:	movq	%r15, %rsi
100004f23:	callq	0x100003d8c
100004f28:	jmp	0x100004f35
100004f2a:	movq	%rbx, %rdi
100004f2d:	movq	%r15, %rsi
100004f30:	callq	0x100003f38
100004f35:	testb	$1, -64(%rbp)
100004f39:	je	0x100004e47
100004f3f:	movq	-48(%rbp), %rdi
100004f43:	callq	0x10001266c ## symbol stub for: __ZdlPv
100004f48:	jmp	0x100004e47
100004f4d:	movq	%rbx, %rdi
100004f50:	callq	0x1000024be
100004f55:	jmp	0x10000510b
100004f5a:	movq	%rax, %r12
100004f5d:	cmpl	$1, %edx
100004f60:	jne	0x100005156
100004f66:	movq	%r12, %rdi
100004f69:	callq	0x100012690 ## symbol stub for: ___cxa_begin_catch
100004f6e:	movq	%rax, %r12
100004f71:	movq	%r13, -120(%rbp)
100004f75:	movq	%r15, %rdi
100004f78:	xorl	%esi, %esi
100004f7a:	callq	0x100001f2c
100004f7f:	movq	(%r12), %rax
100004f83:	movq	%r12, %rdi
100004f86:	callq	*16(%rax)
100004f89:	leaq	-112(%rbp), %rdi
100004f8d:	movq	%rax, %rsi
100004f90:	callq	0x100000b40
100004f95:	movq	%r15, %rdi
100004f98:	leaq	-112(%rbp), %rsi
100004f9c:	callq	0x100001f84
100004fa1:	testb	$1, -112(%rbp)
100004fa5:	je	0x100004fb0
100004fa7:	movq	-96(%rbp), %rdi
100004fab:	callq	0x10001266c ## symbol stub for: __ZdlPv
100004fb0:	callq	0x100012696 ## symbol stub for: ___cxa_end_catch
100004fb5:	jmp	0x100004f35
100004fba:	movq	-120(%rbp), %rax
100004fbe:	movq	-88(%rbp), %rbx
100004fc2:	movq	-80(%rbp), %r14
100004fc6:	movq	%r14, %rcx
100004fc9:	subq	%rbx, %rcx
100004fcc:	movq	%rax, %rsi
100004fcf:	subq	%rcx, %rsi
100004fd2:	jbe	0x100004fe7
100004fd4:	leaq	-88(%rbp), %rdi
100004fd8:	callq	0x10000e72a
100004fdd:	movq	-88(%rbp), %rbx
100004fe1:	movq	-80(%rbp), %r14
100004fe5:	jmp	0x100004ff3
100004fe7:	jae	0x100004ff3
100004fe9:	addq	%rbx, %rax
100004fec:	movq	%rax, -80(%rbp)
100004ff0:	movq	%rax, %r14
100004ff3:	cmpq	%rbx, %r14
100004ff6:	je	0x10000505a
100004ff8:	subq	%rbx, %r14
100004ffb:	leaq	(%r14,%r14), %rsi
100004fff:	leaq	-64(%rbp), %rdi
100005003:	xorl	%edx, %edx
100005005:	callq	0x100006af4
10000500a:	leaq	-63(%rbp), %rax
10000500e:	xorl	%ecx, %ecx
100005010:	leaq	70585(%rip), %rdx
100005017:	testb	$1, -64(%rbp)
10000501b:	movq	%rax, %rsi
10000501e:	je	0x100005024
100005020:	movq	-48(%rbp), %rsi
100005024:	movzbl	(%rbx,%rcx), %edi
100005028:	andl	$15, %edi
10000502b:	movb	(%rdi,%rdx), %dil
10000502f:	movb	%dil, (%rsi,%rcx,2)
100005033:	testb	$1, -64(%rbp)
100005037:	movq	%rax, %rsi
10000503a:	je	0x100005040
10000503c:	movq	-48(%rbp), %rsi
100005040:	movzbl	(%rbx,%rcx), %edi
100005044:	shrl	$4, %edi
100005047:	movb	(%rdi,%rdx), %dil
10000504b:	movb	%dil, 1(%rsi,%rcx,2)
100005050:	incq	%rcx
100005053:	cmpq	%rcx, %r14
100005056:	jne	0x100005017
100005058:	jmp	0x100005069
10000505a:	xorps	%xmm0, %xmm0
10000505d:	movaps	%xmm0, -64(%rbp)
100005061:	movq	$0, -48(%rbp)
100005069:	leaq	-208(%rbp), %rdi
100005070:	leaq	-64(%rbp), %rsi
100005074:	callq	0x100001633
100005079:	testb	$1, -208(%rbp)
100005080:	je	0x10000508e
100005082:	movq	-192(%rbp), %rdi
100005089:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000508e:	testb	$1, -64(%rbp)
100005092:	je	0x10000509d
100005094:	movq	-48(%rbp), %rdi
100005098:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000509d:	movq	-88(%rbp), %rdi
1000050a1:	testq	%rdi, %rdi
1000050a4:	je	0x1000050af
1000050a6:	movq	%rdi, -80(%rbp)
1000050aa:	callq	0x10001266c ## symbol stub for: __ZdlPv
1000050af:	movq	-184(%rbp), %rdi
1000050b6:	testq	%rdi, %rdi
1000050b9:	je	0x1000050c7
1000050bb:	movq	%rdi, -176(%rbp)
1000050c2:	callq	0x10001266c ## symbol stub for: __ZdlPv
1000050c7:	addq	$168, %rsp
1000050ce:	popq	%rbx
1000050cf:	popq	%r12
1000050d1:	popq	%r13
1000050d3:	popq	%r14
1000050d5:	popq	%r15
1000050d7:	popq	%rbp
1000050d8:	retq
1000050d9:	movl	$16, %edi
1000050de:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
1000050e3:	movq	%rax, %rbx
1000050e6:	leaq	59751(%rip), %rsi ## literal pool for: "invalid task type"
1000050ed:	movq	%rax, %rdi
1000050f0:	callq	0x100012546 ## symbol stub for: __ZNSt13runtime_errorC1EPKc
1000050f5:	movq	65420(%rip), %rsi ## literal pool symbol address: __ZTISt13runtime_error
1000050fc:	movq	65309(%rip), %rdx ## literal pool symbol address: __ZNSt13runtime_errorD1Ev
100005103:	movq	%rbx, %rdi
100005106:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
10000510b:	ud2
10000510d:	jmp	0x100005153
10000510f:	movq	%rax, %r12
100005112:	testb	$1, -112(%rbp)
100005116:	je	0x100005128
100005118:	movq	-96(%rbp), %rdi
10000511c:	callq	0x10001266c ## symbol stub for: __ZdlPv
100005121:	jmp	0x100005128
100005123:	jmp	0x100005125
100005125:	movq	%rax, %r12
100005128:	callq	0x100012696 ## symbol stub for: ___cxa_end_catch
10000512d:	jmp	0x100005156
10000512f:	movq	%rax, %rdi
100005132:	callq	0x100001625
100005137:	jmp	0x100005167
100005139:	jmp	0x100005153
10000513b:	movq	%rax, %r12
10000513e:	jmp	0x10000517c
100005140:	jmp	0x100005167
100005142:	jmp	0x100005167
100005144:	movq	%rax, %r12
100005147:	movq	%rbx, %rdi
10000514a:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
10000514f:	jmp	0x10000516a
100005151:	jmp	0x100005167
100005153:	movq	%rax, %r12
100005156:	testb	$1, -64(%rbp)
10000515a:	je	0x10000516a
10000515c:	movq	-48(%rbp), %rdi
100005160:	callq	0x10001266c ## symbol stub for: __ZdlPv
100005165:	jmp	0x10000516a
100005167:	movq	%rax, %r12
10000516a:	movq	-88(%rbp), %rdi
10000516e:	testq	%rdi, %rdi
100005171:	je	0x10000517c
100005173:	movq	%rdi, -80(%rbp)
100005177:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000517c:	movq	-184(%rbp), %rdi
100005183:	testq	%rdi, %rdi
100005186:	je	0x100005194
100005188:	movq	%rdi, -176(%rbp)
10000518f:	callq	0x10001266c ## symbol stub for: __ZdlPv
100005194:	movq	%r12, %rdi
100005197:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000519c:	movb	$-3, %cl
	.byte 0xff #bad opcode
10000519f:	ljmpl	*(%rdi)
1000051a1:	std
	.byte 0xff #bad opcode
1000051a3:	pushq	-3(%rdi)
	.byte 0xff #bad opcode
1000051a7:	jmpq	*-3(%rax)
	.byte 0xff #bad opcode
1000051ab:	decl	-3(%rcx)
	.byte 0xff #bad opcode
	.byte 0xff #bad opcode
1000051b0:	cmpb	$-3, %al
	.byte 0xff #bad opcode
1000051b3:	incl	-1895825411(%rcx)
1000051b9:	std
	.byte 0xff #bad opcode
1000051bb:	ljmpl	*-3(%rdx)
	.byte 0xff #bad opcode
1000051bf:	callq	*-3(%rbx)
	.byte 0xff #bad opcode
1000051c3:	callq	*72(%rbp)
1000051c6:	movl	%esp, %ebp
1000051c8:	pushq	%r15
1000051ca:	pushq	%r14
1000051cc:	pushq	%r13
1000051ce:	pushq	%r12
1000051d0:	pushq	%rbx
1000051d1:	subq	$136, %rsp
1000051d8:	movq	65249(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
1000051df:	movq	(%rax), %rax
1000051e2:	movq	%rax, -48(%rbp)
1000051e6:	callq	0x1000049b5
1000051eb:	callq	0x100004c99
1000051f0:	movabsq	$9223372036, %r14
1000051fa:	movabsq	$9223372036854775807, %r12
100005204:	leaq	-168(%rbp), %rbx
10000520b:	callq	0x100004d5a
100005210:	movq	70473(%rip), %rax
100005217:	testq	%rax, %rax
10000521a:	jle	0x10000520b
10000521c:	imulq	$1000000000, %rax, %rcx
100005223:	cmpq	%r14, %rax
100005226:	cmovaeq	%r12, %rcx
10000522a:	movq	%rcx, -168(%rbp)
100005231:	movq	%rbx, %rdi
100005234:	callq	0x10001255e ## symbol stub for: __ZNSt3__111this_thread9sleep_forERKNS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE
100005239:	jmp	0x10000520b
10000523b:	movq	%rdx, %r13
10000523e:	movq	%rax, %r15
100005241:	testl	%r13d, %r13d
100005244:	je	0x100005651
10000524a:	cmpl	$1, %r13d
10000524e:	jne	0x10000545d
100005254:	movq	%r15, %rdi
100005257:	callq	0x100012690 ## symbol stub for: ___cxa_begin_catch
10000525c:	movq	%rax, -88(%rbp)
100005260:	movl	$3018683807, %eax
100005265:	movl	%eax, -160(%rbp)
10000526b:	movl	$2375711702, %eax
100005270:	movl	%eax, -156(%rbp)
100005276:	movl	$905261590, %eax
10000527b:	movl	%eax, -152(%rbp)
100005281:	movl	$176781190, %eax
100005286:	movl	%eax, -148(%rbp)
10000528c:	movl	$3209117657, %eax
100005291:	movl	%eax, -144(%rbp)
100005297:	movl	$101176015, %eax
10000529c:	movl	%eax, -140(%rbp)
1000052a2:	movl	$2096371062, %eax
1000052a7:	movl	%eax, -136(%rbp)
1000052ad:	movl	$143739593, %ecx
1000052b2:	movl	%ecx, -132(%rbp)
1000052b8:	movl	$2477788100, %edx
1000052bd:	movl	%edx, -120(%rbp)
1000052c0:	movl	%edx, -80(%rbp)
1000052c3:	movl	$3825147063, %edx
1000052c8:	movl	%edx, -116(%rbp)
1000052cb:	movl	%edx, -76(%rbp)
1000052ce:	movl	$1551962722, %r15d
1000052d4:	movl	%r15d, -72(%rbp)
1000052d8:	movl	$1823022309, %r13d
1000052de:	movl	%r13d, -68(%rbp)
1000052e2:	movl	$3660273336, %edx
1000052e7:	movl	%edx, -64(%rbp)
1000052ea:	movl	$103805611, %edx
1000052ef:	movl	%edx, -60(%rbp)
1000052f2:	movl	%eax, -56(%rbp)
1000052f5:	movl	%ecx, -52(%rbp)
1000052f8:	leaq	-80(%rbp), %rax
1000052fc:	movaps	(%rax), %xmm0
1000052ff:	xorps	-160(%rbp), %xmm0
100005306:	movaps	%xmm0, -160(%rbp)
10000530d:	movaps	16(%rax), %xmm0
100005311:	xorps	-144(%rbp), %xmm0
100005318:	movaps	%xmm0, -144(%rbp)
10000531f:	leaq	-160(%rbp), %rdi
100005326:	callq	0x10001278c ## symbol stub for: _strlen
10000532b:	movq	64790(%rip), %rdi ## literal pool symbol address: __ZNSt3__14cerrE
100005332:	leaq	-160(%rbp), %rsi
100005339:	movq	%rax, %rdx
10000533c:	callq	0x10000ed82
100005341:	movq	%rax, -176(%rbp)
100005348:	movq	-88(%rbp), %rdi
10000534c:	movq	(%rdi), %rax
10000534f:	callq	*16(%rax)
100005352:	movq	%rax, -88(%rbp)
100005356:	movq	%rax, %rdi
100005359:	callq	0x10001278c ## symbol stub for: _strlen
10000535e:	movq	-176(%rbp), %rdi
100005365:	movq	-88(%rbp), %rsi
100005369:	movq	%rax, %rdx
10000536c:	callq	0x10000ed82
100005371:	movq	%rax, -88(%rbp)
100005375:	movl	$2477788141, %eax
10000537a:	movl	%eax, -112(%rbp)
10000537d:	movl	-116(%rbp), %ecx
100005380:	movl	%ecx, -108(%rbp)
100005383:	movl	%r15d, -104(%rbp)
100005387:	movl	%r13d, -100(%rbp)
10000538b:	movl	-120(%rbp), %eax
10000538e:	movl	%eax, -80(%rbp)
100005391:	movl	%ecx, -76(%rbp)
100005394:	movl	%r15d, -72(%rbp)
100005398:	movl	%r13d, -68(%rbp)
10000539c:	leaq	-80(%rbp), %rax
1000053a0:	movaps	(%rax), %xmm0
1000053a3:	xorps	-112(%rbp), %xmm0
1000053a7:	movaps	%xmm0, -112(%rbp)
1000053ab:	leaq	-112(%rbp), %r15
1000053af:	movq	%r15, %rdi
1000053b2:	callq	0x10001278c ## symbol stub for: _strlen
1000053b7:	movq	-88(%rbp), %rdi
1000053bb:	movq	%r15, %rsi
1000053be:	movq	%rax, %rdx
1000053c1:	callq	0x10000ed82
1000053c6:	movq	%rax, %r15
1000053c9:	movq	(%rax), %rax
1000053cc:	movq	-24(%rax), %rsi
1000053d0:	addq	%r15, %rsi
1000053d3:	movq	%rbx, %rdi
1000053d6:	callq	0x10001253a ## symbol stub for: __ZNKSt3__18ios_base6getlocEv
1000053db:	movq	%rbx, %rdi
1000053de:	movq	64619(%rip), %rsi ## literal pool symbol address: __ZNSt3__15ctypeIcE2idE
1000053e5:	callq	0x100012534 ## symbol stub for: __ZNKSt3__16locale9use_facetERNS0_2idE
1000053ea:	movq	(%rax), %rcx
1000053ed:	movq	%rax, %rdi
1000053f0:	movl	$10, %esi
1000053f5:	callq	*56(%rcx)
1000053f8:	movl	%eax, %r13d
1000053fb:	movq	%rbx, %rdi
1000053fe:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
100005403:	movsbl	%r13b, %esi
100005407:	movq	%r15, %rdi
10000540a:	callq	0x1000125a0 ## symbol stub for: __ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE3putEc
10000540f:	movq	%r15, %rdi
100005412:	callq	0x1000125a6 ## symbol stub for: __ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE5flushEv
100005417:	callq	0x100012696 ## symbol stub for: ___cxa_end_catch
10000541c:	jmp	0x100005210
100005421:	movq	%rdx, %r13
100005424:	movq	%rax, %r15
100005427:	jmp	0x10000545d
100005429:	jmp	0x10000544e
10000542b:	movq	%rdx, %r13
10000542e:	movq	%rax, %r15
100005431:	leaq	-168(%rbp), %rdi
100005438:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
10000543d:	jmp	0x100005447
10000543f:	jmp	0x100005441
100005441:	movq	%rdx, %r13
100005444:	movq	%rax, %r15
100005447:	callq	0x100012696 ## symbol stub for: ___cxa_end_catch
10000544c:	jmp	0x10000545d
10000544e:	movq	%rdx, %r13
100005451:	movq	%rax, %r15
100005454:	testl	%r13d, %r13d
100005457:	je	0x100005651
10000545d:	cmpl	$1, %r13d
100005461:	jne	0x100005651
100005467:	movq	%r15, %rdi
10000546a:	callq	0x100012690 ## symbol stub for: ___cxa_begin_catch
10000546f:	movq	%rax, %rbx
100005472:	movl	$3018683807, %eax
100005477:	leaq	-160(%rbp), %r14
10000547e:	movl	%eax, (%r14)
100005481:	movl	$2543218388, %eax
100005486:	movl	%eax, 4(%r14)
10000548a:	movl	$820015371, %eax
10000548f:	movl	%eax, 8(%r14)
100005493:	movl	$517700037, %eax
100005498:	movl	%eax, 12(%r14)
10000549c:	movl	$4060816599, %eax
1000054a1:	movl	%eax, 16(%r14)
1000054a5:	movl	$103805611, %eax
1000054aa:	movl	%eax, 20(%r14)
1000054ae:	movl	$2096371062, %ecx
1000054b3:	movl	%ecx, 24(%r14)
1000054b7:	movl	$143739593, %edx
1000054bc:	movl	%edx, 28(%r14)
1000054c0:	movl	$2477788100, %edi
1000054c5:	leaq	-80(%rbp), %rsi
1000054c9:	movl	%edi, -88(%rbp)
1000054cc:	movl	%edi, (%rsi)
1000054ce:	movl	$3825147063, %r12d
1000054d4:	movl	%r12d, 4(%rsi)
1000054d8:	movl	$1551962722, %r13d
1000054de:	movl	%r13d, 8(%rsi)
1000054e2:	movl	$1823022309, %r15d
1000054e8:	movl	%r15d, 12(%rsi)
1000054ec:	movl	$3660273336, %edi
1000054f1:	movl	%edi, 16(%rsi)
1000054f4:	movl	%eax, 20(%rsi)
1000054f7:	movl	%ecx, 24(%rsi)
1000054fa:	movl	%edx, 28(%rsi)
1000054fd:	movaps	(%rsi), %xmm0
100005500:	xorps	(%r14), %xmm0
100005504:	movaps	%xmm0, (%r14)
100005508:	movaps	16(%rsi), %xmm0
10000550c:	xorps	16(%r14), %xmm0
100005511:	movaps	%xmm0, 16(%r14)
100005516:	movq	%r14, %rdi
100005519:	callq	0x10001278c ## symbol stub for: _strlen
10000551e:	movq	64291(%rip), %rdi ## literal pool symbol address: __ZNSt3__14cerrE
100005525:	movq	%r14, %rsi
100005528:	movq	%rax, %rdx
10000552b:	callq	0x10000ed82
100005530:	movq	%rax, %r14
100005533:	movq	(%rbx), %rax
100005536:	movq	%rbx, %rdi
100005539:	callq	*16(%rax)
10000553c:	movq	%rax, %rbx
10000553f:	movq	%rax, %rdi
100005542:	callq	0x10001278c ## symbol stub for: _strlen
100005547:	movq	%r14, %rdi
10000554a:	movq	%rbx, %rsi
10000554d:	movq	%rax, %rdx
100005550:	callq	0x10000ed82
100005555:	movq	%rax, %rbx
100005558:	movl	$2477788141, %eax
10000555d:	leaq	-112(%rbp), %r14
100005561:	movl	%eax, (%r14)
100005564:	movl	%r12d, 4(%r14)
100005568:	movl	%r13d, 8(%r14)
10000556c:	movl	%r15d, 12(%r14)
100005570:	leaq	-80(%rbp), %rax
100005574:	movl	-88(%rbp), %ecx
100005577:	movl	%ecx, (%rax)
100005579:	movl	%r12d, 4(%rax)
10000557d:	movl	%r13d, 8(%rax)
100005581:	movl	%r15d, 12(%rax)
100005585:	movaps	(%rax), %xmm0
100005588:	xorps	(%r14), %xmm0
10000558c:	movaps	%xmm0, (%r14)
100005590:	movq	%r14, %rdi
100005593:	callq	0x10001278c ## symbol stub for: _strlen
100005598:	movq	%rbx, %rdi
10000559b:	movq	%r14, %rsi
10000559e:	movq	%rax, %rdx
1000055a1:	callq	0x10000ed82
1000055a6:	movq	%rax, %rbx
1000055a9:	movq	(%rax), %rax
1000055ac:	movq	-24(%rax), %rsi
1000055b0:	addq	%rbx, %rsi
1000055b3:	leaq	-80(%rbp), %rdi
1000055b7:	callq	0x10001253a ## symbol stub for: __ZNKSt3__18ios_base6getlocEv
1000055bc:	movq	64141(%rip), %rsi ## literal pool symbol address: __ZNSt3__15ctypeIcE2idE
1000055c3:	leaq	-80(%rbp), %rdi
1000055c7:	callq	0x100012534 ## symbol stub for: __ZNKSt3__16locale9use_facetERNS0_2idE
1000055cc:	movq	(%rax), %rcx
1000055cf:	movq	%rax, %rdi
1000055d2:	movl	$10, %esi
1000055d7:	callq	*56(%rcx)
1000055da:	movl	%eax, %r14d
1000055dd:	leaq	-80(%rbp), %rdi
1000055e1:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
1000055e6:	movsbl	%r14b, %esi
1000055ea:	movq	%rbx, %rdi
1000055ed:	callq	0x1000125a0 ## symbol stub for: __ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE3putEc
1000055f2:	movq	%rbx, %rdi
1000055f5:	callq	0x1000125a6 ## symbol stub for: __ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE5flushEv
1000055fa:	callq	0x100012696 ## symbol stub for: ___cxa_end_catch
1000055ff:	movq	64186(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100005606:	movq	(%rax), %rax
100005609:	cmpq	-48(%rbp), %rax
10000560d:	jne	0x100005626
10000560f:	movl	$1, %eax
100005614:	addq	$136, %rsp
10000561b:	popq	%rbx
10000561c:	popq	%r12
10000561e:	popq	%r13
100005620:	popq	%r14
100005622:	popq	%r15
100005624:	popq	%rbp
100005625:	retq
100005626:	callq	0x1000126b4 ## symbol stub for: ___stack_chk_fail
10000562b:	movq	%rax, %r15
10000562e:	jmp	0x100005651
100005630:	movq	%rax, %r15
100005633:	leaq	-80(%rbp), %rdi
100005637:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
10000563c:	jmp	0x100005643
10000563e:	jmp	0x100005640
100005640:	movq	%rax, %r15
100005643:	callq	0x100012696 ## symbol stub for: ___cxa_end_catch
100005648:	jmp	0x100005651
10000564a:	movq	%rax, %r15
10000564d:	testl	%edx, %edx
10000564f:	jne	0x100005659
100005651:	movq	%r15, %rdi
100005654:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100005659:	movq	%r15, %rdi
10000565c:	callq	0x100001625
100005661:	nop
100005662:	addb	%al, (%rax)
100005664:	addb	%dl, 72(%rbp)
100005667:	movl	%esp, %ebp
100005669:	pushq	%rbx
10000566a:	pushq	%rax
10000566b:	movl	$8, %edi
100005670:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
100005675:	movq	%rax, %rbx
100005678:	movq	%rax, %rdi
10000567b:	callq	0x100012552 ## symbol stub for: __ZNSt20bad_array_new_lengthC1Ev
100005680:	movq	64009(%rip), %rsi ## literal pool symbol address: __ZTISt20bad_array_new_length
100005687:	movq	63898(%rip), %rdx ## literal pool symbol address: __ZNSt20bad_array_new_lengthD1Ev
10000568e:	movq	%rbx, %rdi
100005691:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
100005696:	pushq	%rbp
100005697:	movq	%rsp, %rbp
10000569a:	pushq	%r15
10000569c:	pushq	%r14
10000569e:	pushq	%rbx
10000569f:	subq	$72, %rsp
1000056a3:	movq	%rsi, %rbx
1000056a6:	movq	%rdi, %r14
1000056a9:	movq	64016(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
1000056b0:	movq	(%rax), %rax
1000056b3:	movq	%rax, -32(%rbp)
1000056b7:	movl	$272, %esi
1000056bc:	callq	0x10001267e ## symbol stub for: ___bzero
1000056c1:	movzbl	(%rbx), %eax
1000056c4:	testb	$1, %al
1000056c6:	je	0x1000056ce
1000056c8:	movq	8(%rbx), %rax
1000056cc:	jmp	0x1000056d0
1000056ce:	shrl	%eax
1000056d0:	cmpq	$16, %rax
1000056d4:	jne	0x100005739
1000056d6:	leaq	1(%rbx), %rax
1000056da:	xorl	%ecx, %ecx
1000056dc:	testb	$1, (%rbx)
1000056df:	movq	%rax, %rdx
1000056e2:	je	0x1000056e8
1000056e4:	movq	16(%rbx), %rdx
1000056e8:	movb	(%rdx,%rcx), %dl
1000056eb:	movb	%dl, (%r14,%rcx)
1000056ef:	incq	%rcx
1000056f2:	cmpq	$16, %rcx
1000056f6:	jne	0x1000056dc
1000056f8:	xorl	%r15d, %r15d
1000056fb:	movsbl	%r15b, %esi
1000056ff:	movq	%rbx, %rdi
100005702:	xorl	%edx, %edx
100005704:	callq	0x100012516 ## symbol stub for: __ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE4findEcm
100005709:	movb	%al, 16(%r14,%r15)
10000570e:	incq	%r15
100005711:	cmpq	$256, %r15
100005718:	jne	0x1000056fb
10000571a:	movq	63903(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100005721:	movq	(%rax), %rax
100005724:	cmpq	-32(%rbp), %rax
100005728:	jne	0x100005810
10000572e:	addq	$72, %rsp
100005732:	popq	%rbx
100005733:	popq	%r14
100005735:	popq	%r15
100005737:	popq	%rbp
100005738:	retq
100005739:	movl	$32, %edi
10000573e:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
100005743:	movq	%rax, %rbx
100005746:	callq	0x1000125d6 ## symbol stub for: __ZNSt3__115system_categoryEv
10000574b:	movl	$4073088429, %edx
100005750:	leaq	-96(%rbp), %rcx
100005754:	movl	%edx, (%rcx)
100005756:	movl	$3281745371, %edx
10000575b:	movl	%edx, 4(%rcx)
10000575e:	movl	$888241667, %edx
100005763:	movl	%edx, 8(%rcx)
100005766:	movl	$416054916, %edx
10000576b:	movl	%edx, 12(%rcx)
10000576e:	movl	$2688689560, %edx
100005773:	movl	%edx, 16(%rcx)
100005776:	movl	$103805646, %edx
10000577b:	movl	%edx, 20(%rcx)
10000577e:	movl	$2096371062, %edx
100005783:	movl	%edx, 24(%rcx)
100005786:	movl	$143739593, %edi
10000578b:	movl	%edi, 28(%rcx)
10000578e:	movl	$2477788100, %r8d
100005794:	leaq	-64(%rbp), %rsi
100005798:	movl	%r8d, (%rsi)
10000579b:	movl	$3825147063, %r8d
1000057a1:	movl	%r8d, 4(%rsi)
1000057a5:	movl	$1551962722, %r8d
1000057ab:	movl	%r8d, 8(%rsi)
1000057af:	movl	$1823022309, %r8d
1000057b5:	movl	%r8d, 12(%rsi)
1000057b9:	movl	$3660273336, %r8d
1000057bf:	movl	%r8d, 16(%rsi)
1000057c3:	movl	$103805611, %r8d
1000057c9:	movl	%r8d, 20(%rsi)
1000057cd:	movl	%edx, 24(%rsi)
1000057d0:	movl	%edi, 28(%rsi)
1000057d3:	movaps	(%rsi), %xmm0
1000057d6:	xorps	(%rcx), %xmm0
1000057d9:	movaps	%xmm0, (%rcx)
1000057dc:	movaps	16(%rsi), %xmm0
1000057e0:	xorps	16(%rcx), %xmm0
1000057e4:	movaps	%xmm0, 16(%rcx)
1000057e8:	movq	%rbx, %rdi
1000057eb:	movl	$22, %esi
1000057f0:	movq	%rax, %rdx
1000057f3:	callq	0x100012588 ## symbol stub for: __ZNSt3__112system_errorC1EiRKNS_14error_categoryEPKc
1000057f8:	movq	63617(%rip), %rsi ## literal pool symbol address: __ZTINSt3__112system_errorE
1000057ff:	movq	63546(%rip), %rdx ## literal pool symbol address: __ZNSt3__112system_errorD1Ev
100005806:	movq	%rbx, %rdi
100005809:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
10000580e:	ud2
100005810:	callq	0x1000126b4 ## symbol stub for: ___stack_chk_fail
100005815:	movq	%rax, %r14
100005818:	jmp	0x100005825
10000581a:	movq	%rax, %r14
10000581d:	movq	%rbx, %rdi
100005820:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
100005825:	movq	%r14, %rdi
100005828:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000582d:	nop
10000582e:	pushq	%rbp
10000582f:	movq	%rsp, %rbp
100005832:	pushq	%rbx
100005833:	pushq	%rax
100005834:	movq	%rdi, %rbx
100005837:	movq	(%rdi), %rdi
10000583a:	movq	(%rdi), %rsi
10000583d:	testq	%rsi, %rsi
100005840:	je	0x100005858
100005842:	callq	0x100005860
100005847:	movq	(%rbx), %rax
10000584a:	movq	(%rax), %rdi
10000584d:	addq	$8, %rsp
100005851:	popq	%rbx
100005852:	popq	%rbp
100005853:	jmp	0x10001266c ## symbol stub for: __ZdlPv
100005858:	addq	$8, %rsp
10000585c:	popq	%rbx
10000585d:	popq	%rbp
10000585e:	retq
10000585f:	nop
100005860:	pushq	%rbp
100005861:	movq	%rsp, %rbp
100005864:	pushq	%r15
100005866:	pushq	%r14
100005868:	pushq	%rbx
100005869:	pushq	%rax
10000586a:	movq	%rsi, %rbx
10000586d:	movq	%rdi, %r14
100005870:	movq	8(%rdi), %r15
100005874:	cmpq	%rsi, %r15
100005877:	je	0x100005892
100005879:	testb	$1, -24(%r15)
10000587e:	je	0x100005889
100005880:	movq	-8(%r15), %rdi
100005884:	callq	0x10001266c ## symbol stub for: __ZdlPv
100005889:	addq	$-24, %r15
10000588d:	cmpq	%rbx, %r15
100005890:	jne	0x100005879
100005892:	movq	%rbx, 8(%r14)
100005896:	addq	$8, %rsp
10000589a:	popq	%rbx
10000589b:	popq	%r14
10000589d:	popq	%r15
10000589f:	popq	%rbp
1000058a0:	retq
1000058a1:	nop
1000058a2:	pushq	%rbp
1000058a3:	movq	%rsp, %rbp
1000058a6:	pushq	%r15
1000058a8:	pushq	%r14
1000058aa:	pushq	%r12
1000058ac:	pushq	%rbx
1000058ad:	movq	(%rdi), %r15
1000058b0:	movq	(%r15), %r12
1000058b3:	testq	%r12, %r12
1000058b6:	je	0x1000058ef
1000058b8:	movq	%rdi, %rbx
1000058bb:	movq	8(%r15), %r14
1000058bf:	movq	%r12, %rdi
1000058c2:	cmpq	%r12, %r14
1000058c5:	je	0x1000058de
1000058c7:	addq	$-88, %r14
1000058cb:	movq	%r14, %rdi
1000058ce:	callq	0x1000058f8
1000058d3:	cmpq	%r12, %r14
1000058d6:	jne	0x1000058c7
1000058d8:	movq	(%rbx), %rax
1000058db:	movq	(%rax), %rdi
1000058de:	movq	%r12, 8(%r15)
1000058e2:	popq	%rbx
1000058e3:	popq	%r12
1000058e5:	popq	%r14
1000058e7:	popq	%r15
1000058e9:	popq	%rbp
1000058ea:	jmp	0x10001266c ## symbol stub for: __ZdlPv
1000058ef:	popq	%rbx
1000058f0:	popq	%r12
1000058f2:	popq	%r14
1000058f4:	popq	%r15
1000058f6:	popq	%rbp
1000058f7:	retq
1000058f8:	pushq	%rbp
1000058f9:	movq	%rsp, %rbp
1000058fc:	pushq	%rbx
1000058fd:	pushq	%rax
1000058fe:	movq	%rdi, %rbx
100005901:	testb	$1, 64(%rdi)
100005905:	je	0x100005910
100005907:	movq	80(%rbx), %rdi
10000590b:	callq	0x10001266c ## symbol stub for: __ZdlPv
100005910:	leaq	40(%rbx), %rdi
100005914:	callq	0x10000e492
100005919:	movq	%rbx, %rdi
10000591c:	addq	$8, %rsp
100005920:	popq	%rbx
100005921:	popq	%rbp
100005922:	jmp	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
100005927:	nop
100005928:	pushq	%rbp
100005929:	movq	%rsp, %rbp
10000592c:	pushq	%r14
10000592e:	pushq	%rbx
10000592f:	movq	%rsi, %r14
100005932:	movq	%rdi, %rbx
100005935:	movq	%rsi, %rdi
100005938:	callq	0x100012522 ## symbol stub for: __ZNKSt3__14__fs10filesystem4path16__root_directoryEv
10000593d:	movq	%rbx, %rdi
100005940:	testq	%rdx, %rdx
100005943:	je	0x10000594f
100005945:	movq	%r14, %rsi
100005948:	callq	0x100012582 ## symbol stub for: __ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEaSERKS5_
10000594d:	jmp	0x100005989
10000594f:	callq	0x10001251c ## symbol stub for: __ZNKSt3__14__fs10filesystem4path10__filenameEv
100005954:	testq	%rdx, %rdx
100005957:	je	0x100005966
100005959:	movq	%rbx, %rdi
10000595c:	movl	$47, %esi
100005961:	callq	0x10001257c ## symbol stub for: __ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE9push_backEc
100005966:	movzbl	(%r14), %edx
10000596a:	testb	$1, %dl
10000596d:	je	0x100005979
10000596f:	movq	8(%r14), %rdx
100005973:	movq	16(%r14), %r14
100005977:	jmp	0x10000597e
100005979:	incq	%r14
10000597c:	shrl	%edx
10000597e:	movq	%rbx, %rdi
100005981:	movq	%r14, %rsi
100005984:	callq	0x10001256a ## symbol stub for: __ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendEPKcm
100005989:	movq	%rbx, %rax
10000598c:	popq	%rbx
10000598d:	popq	%r14
10000598f:	popq	%rbp
100005990:	retq
100005991:	nop
100005992:	pushq	%rbp
100005993:	movq	%rsp, %rbp
100005996:	pushq	%r14
100005998:	pushq	%rbx
100005999:	movq	(%rdi), %rax
10000599c:	movq	-24(%rax), %rax
1000059a0:	leaq	(%rdi,%rax), %rbx
1000059a4:	leaq	63333(%rip), %rcx
1000059ab:	leaq	24(%rcx), %rdx
1000059af:	leaq	(%rdi,%rax), %r14
1000059b3:	addq	$424, %r14
1000059ba:	movq	%rdx, -424(%r14)
1000059c1:	addq	$64, %rcx
1000059c5:	movq	%rcx, (%r14)
1000059c8:	addq	%rax, %rdi
1000059cb:	addq	$16, %rdi
1000059cf:	callq	0x100005ac2
1000059d4:	leaq	63365(%rip), %rsi
1000059db:	addq	$8, %rsi
1000059df:	movq	%rbx, %rdi
1000059e2:	callq	0x100012594 ## symbol stub for: __ZNSt3__113basic_istreamIcNS_11char_traitsIcEEED2Ev
1000059e7:	movq	%r14, %rdi
1000059ea:	popq	%rbx
1000059eb:	popq	%r14
1000059ed:	popq	%rbp
1000059ee:	jmp	0x100012648 ## symbol stub for: __ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
1000059f3:	nop
1000059f4:	pushq	%rbp
1000059f5:	movq	%rsp, %rbp
1000059f8:	pushq	%r14
1000059fa:	pushq	%rbx
1000059fb:	movq	%rdi, %rbx
1000059fe:	leaq	63243(%rip), %rax
100005a05:	leaq	24(%rax), %rcx
100005a09:	movq	%rcx, (%rdi)
100005a0c:	leaq	424(%rdi), %r14
100005a13:	addq	$64, %rax
100005a17:	movq	%rax, 424(%rdi)
100005a1e:	addq	$16, %rdi
100005a22:	callq	0x100005ac2
100005a27:	leaq	63282(%rip), %rsi
100005a2e:	addq	$8, %rsi
100005a32:	movq	%rbx, %rdi
100005a35:	callq	0x100012594 ## symbol stub for: __ZNSt3__113basic_istreamIcNS_11char_traitsIcEEED2Ev
100005a3a:	movq	%r14, %rdi
100005a3d:	callq	0x100012648 ## symbol stub for: __ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
100005a42:	movq	%rbx, %rdi
100005a45:	popq	%rbx
100005a46:	popq	%r14
100005a48:	popq	%rbp
100005a49:	jmp	0x10001266c ## symbol stub for: __ZdlPv
100005a4e:	pushq	%rbp
100005a4f:	movq	%rsp, %rbp
100005a52:	pushq	%r14
100005a54:	pushq	%rbx
100005a55:	movq	(%rdi), %rax
100005a58:	movq	-24(%rax), %rax
100005a5c:	leaq	(%rdi,%rax), %rbx
100005a60:	leaq	63145(%rip), %rcx
100005a67:	leaq	24(%rcx), %rdx
100005a6b:	leaq	(%rdi,%rax), %r14
100005a6f:	addq	$424, %r14
100005a76:	movq	%rdx, -424(%r14)
100005a7d:	addq	$64, %rcx
100005a81:	movq	%rcx, (%r14)
100005a84:	addq	%rax, %rdi
100005a87:	addq	$16, %rdi
100005a8b:	callq	0x100005ac2
100005a90:	leaq	63177(%rip), %rsi
100005a97:	addq	$8, %rsi
100005a9b:	movq	%rbx, %rdi
100005a9e:	callq	0x100012594 ## symbol stub for: __ZNSt3__113basic_istreamIcNS_11char_traitsIcEEED2Ev
100005aa3:	movq	%r14, %rdi
100005aa6:	callq	0x100012648 ## symbol stub for: __ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
100005aab:	movq	%rbx, %rdi
100005aae:	popq	%rbx
100005aaf:	popq	%r14
100005ab1:	popq	%rbp
100005ab2:	jmp	0x10001266c ## symbol stub for: __ZdlPv
100005ab7:	nop
100005ab8:	pushq	%rbp
100005ab9:	movq	%rsp, %rbp
100005abc:	popq	%rbp
100005abd:	jmp	0x100005ac2
100005ac2:	pushq	%rbp
100005ac3:	movq	%rsp, %rbp
100005ac6:	pushq	%rbx
100005ac7:	pushq	%rax
100005ac8:	movq	%rdi, %rbx
100005acb:	leaq	63254(%rip), %rax
100005ad2:	addq	$16, %rax
100005ad6:	movq	%rax, (%rdi)
100005ad9:	callq	0x100005b44
100005ade:	cmpb	$1, 400(%rbx)
100005ae5:	jne	0x100005af5
100005ae7:	movq	64(%rbx), %rdi
100005aeb:	testq	%rdi, %rdi
100005aee:	je	0x100005af5
100005af0:	callq	0x100012666 ## symbol stub for: __ZdaPv
100005af5:	cmpb	$1, 401(%rbx)
100005afc:	jne	0x100005b0c
100005afe:	movq	104(%rbx), %rdi
100005b02:	testq	%rdi, %rdi
100005b05:	je	0x100005b0c
100005b07:	callq	0x100012666 ## symbol stub for: __ZdaPv
100005b0c:	movq	62869(%rip), %rax ## literal pool symbol address: __ZTVNSt3__115basic_streambufIcNS_11char_traitsIcEEEE
100005b13:	addq	$16, %rax
100005b17:	movq	%rax, (%rbx)
100005b1a:	addq	$8, %rbx
100005b1e:	movq	%rbx, %rdi
100005b21:	addq	$8, %rsp
100005b25:	popq	%rbx
100005b26:	popq	%rbp
100005b27:	jmp	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
100005b2c:	movq	%rax, %rdi
100005b2f:	callq	0x100012690 ## symbol stub for: ___cxa_begin_catch
100005b34:	callq	0x100012696 ## symbol stub for: ___cxa_end_catch
100005b39:	jmp	0x100005ade
100005b3b:	movq	%rax, %rdi
100005b3e:	callq	0x100001625
100005b43:	nop
100005b44:	pushq	%rbp
100005b45:	movq	%rsp, %rbp
100005b48:	pushq	%r15
100005b4a:	pushq	%r14
100005b4c:	pushq	%rbx
100005b4d:	pushq	%rax
100005b4e:	movq	120(%rdi), %r14
100005b52:	testq	%r14, %r14
100005b55:	je	0x100005b8d
100005b57:	movq	%rdi, %rbx
100005b5a:	movq	(%rdi), %rax
100005b5d:	callq	*48(%rax)
100005b60:	movl	%eax, %r15d
100005b63:	movq	%r14, %rdi
100005b66:	callq	0x1000126d8 ## symbol stub for: _fclose
100005b6b:	xorl	%ecx, %ecx
100005b6d:	orl	%r15d, %eax
100005b70:	movl	$0, %r14d
100005b76:	cmoveq	%rbx, %r14
100005b7a:	movq	%rcx, 120(%rbx)
100005b7e:	movq	(%rbx), %rax
100005b81:	movq	%rbx, %rdi
100005b84:	xorl	%esi, %esi
100005b86:	xorl	%edx, %edx
100005b88:	callq	*24(%rax)
100005b8b:	jmp	0x100005b90
100005b8d:	xorl	%r14d, %r14d
100005b90:	movq	%r14, %rax
100005b93:	addq	$8, %rsp
100005b97:	popq	%rbx
100005b98:	popq	%r14
100005b9a:	popq	%r15
100005b9c:	popq	%rbp
100005b9d:	retq
100005b9e:	movq	%rax, %rbx
100005ba1:	movq	%r14, %rdi
100005ba4:	callq	0x1000126d8 ## symbol stub for: _fclose
100005ba9:	movq	%rbx, %rdi
100005bac:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100005bb1:	nop
100005bb2:	pushq	%rbp
100005bb3:	movq	%rsp, %rbp
100005bb6:	pushq	%rbx
100005bb7:	pushq	%rax
100005bb8:	movq	%rdi, %rbx
100005bbb:	callq	0x100005ac2
100005bc0:	movq	%rbx, %rdi
100005bc3:	addq	$8, %rsp
100005bc7:	popq	%rbx
100005bc8:	popq	%rbp
100005bc9:	jmp	0x10001266c ## symbol stub for: __ZdlPv
100005bce:	pushq	%rbp
100005bcf:	movq	%rsp, %rbp
100005bd2:	pushq	%r14
100005bd4:	pushq	%rbx
100005bd5:	movq	%rsi, %r14
100005bd8:	movq	%rdi, %rbx
100005bdb:	movq	(%rdi), %rax
100005bde:	callq	*48(%rax)
100005be1:	movq	62584(%rip), %rsi ## literal pool symbol address: __ZNSt3__17codecvtIcc11__mbstate_tE2idE
100005be8:	movq	%r14, %rdi
100005beb:	callq	0x100012534 ## symbol stub for: __ZNKSt3__16locale9use_facetERNS0_2idE
100005bf0:	movq	%rax, 128(%rbx)
100005bf7:	movb	402(%rbx), %r14b
100005bfe:	movq	(%rax), %rcx
100005c01:	movq	%rax, %rdi
100005c04:	callq	*56(%rcx)
100005c07:	movb	%al, 402(%rbx)
100005c0d:	cmpb	%al, %r14b
100005c10:	je	0x100005cbb
100005c16:	xorps	%xmm0, %xmm0
100005c19:	movups	%xmm0, 48(%rbx)
100005c1d:	movups	%xmm0, 32(%rbx)
100005c21:	movups	%xmm0, 16(%rbx)
100005c25:	movb	400(%rbx), %cl
100005c2b:	testb	%al, %al
100005c2d:	je	0x100005c6d
100005c2f:	testb	%cl, %cl
100005c31:	je	0x100005c41
100005c33:	movq	64(%rbx), %rdi
100005c37:	testq	%rdi, %rdi
100005c3a:	je	0x100005c41
100005c3c:	callq	0x100012666 ## symbol stub for: __ZdaPv
100005c41:	movb	401(%rbx), %al
100005c47:	movb	%al, 400(%rbx)
100005c4d:	movq	104(%rbx), %rax
100005c51:	movq	112(%rbx), %rcx
100005c55:	movq	%rcx, 96(%rbx)
100005c59:	movq	%rax, 64(%rbx)
100005c5d:	movb	$0, 401(%rbx)
100005c64:	xorps	%xmm0, %xmm0
100005c67:	movups	%xmm0, 104(%rbx)
100005c6b:	jmp	0x100005cbb
100005c6d:	testb	%cl, %cl
100005c6f:	jne	0x100005ca3
100005c71:	movq	64(%rbx), %rax
100005c75:	leaq	88(%rbx), %rcx
100005c79:	cmpq	%rcx, %rax
100005c7c:	je	0x100005ca3
100005c7e:	movq	96(%rbx), %rdi
100005c82:	movq	%rdi, 112(%rbx)
100005c86:	movq	%rax, 104(%rbx)
100005c8a:	movb	$0, 401(%rbx)
100005c91:	callq	0x100012672 ## symbol stub for: __Znam
100005c96:	movq	%rax, 64(%rbx)
100005c9a:	movb	$1, 400(%rbx)
100005ca1:	jmp	0x100005cbb
100005ca3:	movq	96(%rbx), %rdi
100005ca7:	movq	%rdi, 112(%rbx)
100005cab:	callq	0x100012672 ## symbol stub for: __Znam
100005cb0:	movq	%rax, 104(%rbx)
100005cb4:	movb	$1, 401(%rbx)
100005cbb:	popq	%rbx
100005cbc:	popq	%r14
100005cbe:	popq	%rbp
100005cbf:	retq
100005cc0:	pushq	%rbp
100005cc1:	movq	%rsp, %rbp
100005cc4:	pushq	%r15
100005cc6:	pushq	%r14
100005cc8:	pushq	%r12
100005cca:	pushq	%rbx
100005ccb:	movq	%rdx, %r15
100005cce:	movq	%rsi, %r14
100005cd1:	movq	%rdi, %rbx
100005cd4:	xorps	%xmm0, %xmm0
100005cd7:	movups	%xmm0, 48(%rdi)
100005cdb:	movups	%xmm0, 32(%rdi)
100005cdf:	movups	%xmm0, 16(%rdi)
100005ce3:	callq	0x100006768
100005ce8:	cmpb	$1, 400(%rbx)
100005cef:	jne	0x100005cff
100005cf1:	movq	64(%rbx), %rdi
100005cf5:	testq	%rdi, %rdi
100005cf8:	je	0x100005cff
100005cfa:	callq	0x100012666 ## symbol stub for: __ZdaPv
100005cff:	cmpb	$1, 401(%rbx)
100005d06:	jne	0x100005d16
100005d08:	movq	104(%rbx), %rdi
100005d0c:	testq	%rdi, %rdi
100005d0f:	je	0x100005d16
100005d11:	callq	0x100012666 ## symbol stub for: __ZdaPv
100005d16:	movq	%r15, 96(%rbx)
100005d1a:	cmpq	$9, %r15
100005d1e:	jb	0x100005d43
100005d20:	movb	402(%rbx), %r12b
100005d27:	movl	%r12d, %eax
100005d2a:	xorb	$1, %al
100005d2c:	testq	%r14, %r14
100005d2f:	sete	%cl
100005d32:	orb	%al, %cl
100005d34:	jne	0x100005d63
100005d36:	movq	%r14, 64(%rbx)
100005d3a:	movb	$0, 400(%rbx)
100005d41:	jmp	0x100005d76
100005d43:	leaq	88(%rbx), %rax
100005d47:	movq	%rax, 64(%rbx)
100005d4b:	movq	$8, 96(%rbx)
100005d53:	movb	$0, 400(%rbx)
100005d5a:	movb	402(%rbx), %r12b
100005d61:	jmp	0x100005d76
100005d63:	movq	%r15, %rdi
100005d66:	callq	0x100012672 ## symbol stub for: __Znam
100005d6b:	movq	%rax, 64(%rbx)
100005d6f:	movb	$1, 400(%rbx)
100005d76:	testb	$1, %r12b
100005d7a:	je	0x100005d8c
100005d7c:	movb	$0, 401(%rbx)
100005d83:	xorps	%xmm0, %xmm0
100005d86:	movups	%xmm0, 104(%rbx)
100005d8a:	jmp	0x100005dc7
100005d8c:	testq	%r14, %r14
100005d8f:	sete	%al
100005d92:	cmpq	$9, %r15
100005d96:	movl	$8, %edi
100005d9b:	cmovgeq	%r15, %rdi
100005d9f:	movq	%rdi, 112(%rbx)
100005da3:	setl	%cl
100005da6:	orb	%al, %cl
100005da8:	jne	0x100005db7
100005daa:	movq	%r14, 104(%rbx)
100005dae:	movb	$0, 401(%rbx)
100005db5:	jmp	0x100005dc7
100005db7:	callq	0x100012672 ## symbol stub for: __Znam
100005dbc:	movq	%rax, 104(%rbx)
100005dc0:	movb	$1, 401(%rbx)
100005dc7:	movq	%rbx, %rax
100005dca:	popq	%rbx
100005dcb:	popq	%r12
100005dcd:	popq	%r14
100005dcf:	popq	%r15
100005dd1:	popq	%rbp
100005dd2:	retq
100005dd3:	nop
100005dd4:	pushq	%rbp
100005dd5:	movq	%rsp, %rbp
100005dd8:	pushq	%r15
100005dda:	pushq	%r14
100005ddc:	pushq	%r13
100005dde:	pushq	%r12
100005de0:	pushq	%rbx
100005de1:	pushq	%rax
100005de2:	movq	%rdi, %rbx
100005de5:	movq	128(%rsi), %rdi
100005dec:	testq	%rdi, %rdi
100005def:	je	0x100005f03
100005df5:	movl	%ecx, %r15d
100005df8:	movq	%rdx, %r12
100005dfb:	movq	%rsi, %r14
100005dfe:	movq	(%rdi), %rax
100005e01:	callq	*48(%rax)
100005e04:	cmpq	$0, 120(%r14)
100005e09:	je	0x100005e50
100005e0b:	movl	%eax, %r13d
100005e0e:	testl	%eax, %eax
100005e10:	setle	%al
100005e13:	testq	%r12, %r12
100005e16:	setne	%cl
100005e19:	testb	%al, %cl
100005e1b:	jne	0x100005e50
100005e1d:	movq	(%r14), %rax
100005e20:	movq	%r14, %rdi
100005e23:	callq	*48(%rax)
100005e26:	testl	%eax, %eax
100005e28:	jne	0x100005e50
100005e2a:	cmpl	$3, %r15d
100005e2e:	jae	0x100005e50
100005e30:	movq	120(%r14), %rdi
100005e34:	movslq	%r13d, %rax
100005e37:	imulq	%r12, %rax
100005e3b:	xorl	%esi, %esi
100005e3d:	testl	%r13d, %r13d
100005e40:	cmovgq	%rax, %rsi
100005e44:	movl	%r15d, %edx
100005e47:	callq	0x100012708 ## symbol stub for: _fseeko
100005e4c:	testl	%eax, %eax
100005e4e:	je	0x100005e8f
100005e50:	xorps	%xmm0, %xmm0
100005e53:	movups	%xmm0, 112(%rbx)
100005e57:	movups	%xmm0, 96(%rbx)
100005e5b:	movups	%xmm0, 80(%rbx)
100005e5f:	movups	%xmm0, 64(%rbx)
100005e63:	movups	%xmm0, 48(%rbx)
100005e67:	movups	%xmm0, 32(%rbx)
100005e6b:	movups	%xmm0, 16(%rbx)
100005e6f:	movups	%xmm0, (%rbx)
100005e72:	movq	$-1, 128(%rbx)
100005e7d:	movq	%rbx, %rax
100005e80:	addq	$8, %rsp
100005e84:	popq	%rbx
100005e85:	popq	%r12
100005e87:	popq	%r13
100005e89:	popq	%r14
100005e8b:	popq	%r15
100005e8d:	popq	%rbp
100005e8e:	retq
100005e8f:	movq	120(%r14), %rdi
100005e93:	callq	0x10001270e ## symbol stub for: _ftello
100005e98:	movq	%rax, 128(%rbx)
100005e9f:	movups	136(%r14), %xmm0
100005ea7:	movups	152(%r14), %xmm1
100005eaf:	movups	168(%r14), %xmm2
100005eb7:	movups	184(%r14), %xmm3
100005ebf:	movups	%xmm0, (%rbx)
100005ec2:	movups	%xmm1, 16(%rbx)
100005ec6:	movups	%xmm2, 32(%rbx)
100005eca:	movups	%xmm3, 48(%rbx)
100005ece:	movups	200(%r14), %xmm0
100005ed6:	movups	%xmm0, 64(%rbx)
100005eda:	movups	216(%r14), %xmm0
100005ee2:	movups	%xmm0, 80(%rbx)
100005ee6:	movups	232(%r14), %xmm0
100005eee:	movups	%xmm0, 96(%rbx)
100005ef2:	movups	248(%r14), %xmm0
100005efa:	movups	%xmm0, 112(%rbx)
100005efe:	jmp	0x100005e7d
100005f03:	callq	0x1000067ac
100005f08:	pushq	%rbp
100005f09:	movq	%rsp, %rbp
100005f0c:	pushq	%r15
100005f0e:	pushq	%r14
100005f10:	pushq	%rbx
100005f11:	pushq	%rax
100005f12:	movq	%rdi, %rbx
100005f15:	cmpq	$0, 120(%rsi)
100005f1a:	je	0x100005f46
100005f1c:	movq	%rsi, %r14
100005f1f:	movq	(%rsi), %rax
100005f22:	movq	%rsi, %rdi
100005f25:	callq	*48(%rax)
100005f28:	testl	%eax, %eax
100005f2a:	jne	0x100005f46
100005f2c:	leaq	16(%rbp), %r15
100005f30:	movq	120(%r14), %rdi
100005f34:	movq	128(%r15), %rsi
100005f3b:	xorl	%edx, %edx
100005f3d:	callq	0x100012708 ## symbol stub for: _fseeko
100005f42:	testl	%eax, %eax
100005f44:	je	0x100005f81
100005f46:	xorps	%xmm0, %xmm0
100005f49:	movups	%xmm0, 112(%rbx)
100005f4d:	movups	%xmm0, 96(%rbx)
100005f51:	movups	%xmm0, 80(%rbx)
100005f55:	movups	%xmm0, 64(%rbx)
100005f59:	movups	%xmm0, 48(%rbx)
100005f5d:	movups	%xmm0, 32(%rbx)
100005f61:	movups	%xmm0, 16(%rbx)
100005f65:	movups	%xmm0, (%rbx)
100005f68:	movq	$-1, 128(%rbx)
100005f73:	movq	%rbx, %rax
100005f76:	addq	$8, %rsp
100005f7a:	popq	%rbx
100005f7b:	popq	%r14
100005f7d:	popq	%r15
100005f7f:	popq	%rbp
100005f80:	retq
100005f81:	movups	112(%r15), %xmm0
100005f86:	movups	%xmm0, 248(%r14)
100005f8e:	movups	96(%r15), %xmm0
100005f93:	movups	%xmm0, 232(%r14)
100005f9b:	movups	80(%r15), %xmm0
100005fa0:	movups	%xmm0, 216(%r14)
100005fa8:	movups	64(%r15), %xmm0
100005fad:	movups	%xmm0, 200(%r14)
100005fb5:	movups	(%r15), %xmm0
100005fb9:	movups	16(%r15), %xmm1
100005fbe:	movups	32(%r15), %xmm2
100005fc3:	movups	48(%r15), %xmm3
100005fc8:	movups	%xmm3, 184(%r14)
100005fd0:	movups	%xmm2, 168(%r14)
100005fd8:	movups	%xmm1, 152(%r14)
100005fe0:	movups	%xmm0, 136(%r14)
100005fe8:	movl	$136, %edx
100005fed:	movq	%rbx, %rdi
100005ff0:	movq	%r15, %rsi
100005ff3:	callq	0x10001273e ## symbol stub for: _memcpy
100005ff8:	jmp	0x100005f73
100005ffd:	nop
100005ffe:	pushq	%rbp
100005fff:	movq	%rsp, %rbp
100006002:	pushq	%r15
100006004:	pushq	%r14
100006006:	pushq	%r13
100006008:	pushq	%r12
10000600a:	pushq	%rbx
10000600b:	subq	$136, %rsp
100006012:	movq	61607(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100006019:	movq	(%rax), %rax
10000601c:	movq	%rax, -48(%rbp)
100006020:	xorl	%r14d, %r14d
100006023:	cmpq	$0, 120(%rdi)
100006028:	je	0x1000061b8
10000602e:	movq	%rdi, %rbx
100006031:	movq	128(%rdi), %rdi
100006038:	testq	%rdi, %rdi
10000603b:	je	0x1000062b5
100006041:	movl	396(%rbx), %eax
100006047:	testb	$16, %al
100006049:	jne	0x1000060d2
10000604f:	testb	$8, %al
100006051:	je	0x1000061b8
100006057:	movups	376(%rbx), %xmm0
10000605e:	movaps	%xmm0, -64(%rbp)
100006062:	movups	360(%rbx), %xmm0
100006069:	movaps	%xmm0, -80(%rbp)
10000606d:	movups	344(%rbx), %xmm0
100006074:	movaps	%xmm0, -96(%rbp)
100006078:	movups	328(%rbx), %xmm0
10000607f:	movaps	%xmm0, -112(%rbp)
100006083:	movups	264(%rbx), %xmm0
10000608a:	movups	280(%rbx), %xmm1
100006091:	movups	296(%rbx), %xmm2
100006098:	movups	312(%rbx), %xmm3
10000609f:	movaps	%xmm3, -128(%rbp)
1000060a3:	movaps	%xmm2, -144(%rbp)
1000060aa:	movaps	%xmm1, -160(%rbp)
1000060b1:	movaps	%xmm0, -176(%rbp)
1000060b8:	cmpb	$1, 402(%rbx)
1000060bf:	jne	0x10000616d
1000060c5:	movq	32(%rbx), %r15
1000060c9:	subq	24(%rbx), %r15
1000060cd:	jmp	0x100006197
1000060d2:	movq	48(%rbx), %rax
1000060d6:	cmpq	40(%rbx), %rax
1000060da:	je	0x1000060f9
1000060dc:	movq	(%rbx), %rax
1000060df:	movl	$4294967295, %r14d
1000060e5:	movq	%rbx, %rdi
1000060e8:	movl	$4294967295, %esi
1000060ed:	callq	*104(%rax)
1000060f0:	cmpl	$-1, %eax
1000060f3:	je	0x1000061b8
1000060f9:	leaq	136(%rbx), %r14
100006100:	leaq	-176(%rbp), %r15
100006107:	movq	64(%rbx), %rdx
10000610b:	movq	128(%rbx), %rdi
100006112:	movq	96(%rbx), %rcx
100006116:	addq	%rdx, %rcx
100006119:	movq	(%rdi), %rax
10000611c:	movq	%r14, %rsi
10000611f:	movq	%r15, %r8
100006122:	callq	*40(%rax)
100006125:	movl	%eax, %r12d
100006128:	movq	-176(%rbp), %r13
10000612f:	movq	64(%rbx), %rdi
100006133:	movq	120(%rbx), %rcx
100006137:	subq	%rdi, %r13
10000613a:	movl	$1, %esi
10000613f:	movq	%r13, %rdx
100006142:	callq	0x100012714 ## symbol stub for: _fwrite
100006147:	cmpq	%r13, %rax
10000614a:	jne	0x1000061b2
10000614c:	cmpl	$1, %r12d
100006150:	je	0x100006107
100006152:	cmpl	$2, %r12d
100006156:	je	0x1000061b2
100006158:	movq	120(%rbx), %rdi
10000615c:	callq	0x1000126de ## symbol stub for: _fflush
100006161:	movl	$0, %r14d
100006167:	testl	%eax, %eax
100006169:	jne	0x1000061b2
10000616b:	jmp	0x1000061b8
10000616d:	movq	(%rdi), %rax
100006170:	callq	*48(%rax)
100006173:	movq	72(%rbx), %rcx
100006177:	movq	80(%rbx), %r15
10000617b:	subq	%rcx, %r15
10000617e:	testl	%eax, %eax
100006180:	jle	0x100006271
100006186:	movq	32(%rbx), %rcx
10000618a:	subq	24(%rbx), %rcx
10000618e:	movl	%eax, %eax
100006190:	imulq	%rax, %rcx
100006194:	addq	%rcx, %r15
100006197:	xorl	%r12d, %r12d
10000619a:	movq	120(%rbx), %rdi
10000619e:	negq	%r15
1000061a1:	movq	%r15, %rsi
1000061a4:	movl	$1, %edx
1000061a9:	callq	0x100012708 ## symbol stub for: _fseeko
1000061ae:	testl	%eax, %eax
1000061b0:	je	0x1000061e1
1000061b2:	movl	$4294967295, %r14d
1000061b8:	movq	61185(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
1000061bf:	movq	(%rax), %rax
1000061c2:	cmpq	-48(%rbp), %rax
1000061c6:	jne	0x1000062b0
1000061cc:	movl	%r14d, %eax
1000061cf:	addq	$136, %rsp
1000061d6:	popq	%rbx
1000061d7:	popq	%r12
1000061d9:	popq	%r13
1000061db:	popq	%r14
1000061dd:	popq	%r15
1000061df:	popq	%rbp
1000061e0:	retq
1000061e1:	testb	%r12b, %r12b
1000061e4:	je	0x100006247
1000061e6:	movaps	-64(%rbp), %xmm0
1000061ea:	movups	%xmm0, 248(%rbx)
1000061f1:	movaps	-80(%rbp), %xmm0
1000061f5:	movups	%xmm0, 232(%rbx)
1000061fc:	movaps	-96(%rbp), %xmm0
100006200:	movups	%xmm0, 216(%rbx)
100006207:	movaps	-112(%rbp), %xmm0
10000620b:	movups	%xmm0, 200(%rbx)
100006212:	movaps	-176(%rbp), %xmm0
100006219:	movaps	-160(%rbp), %xmm1
100006220:	movaps	-144(%rbp), %xmm2
100006227:	movaps	-128(%rbp), %xmm3
10000622b:	movups	%xmm3, 184(%rbx)
100006232:	movups	%xmm2, 168(%rbx)
100006239:	movups	%xmm1, 152(%rbx)
100006240:	movups	%xmm0, 136(%rbx)
100006247:	movq	64(%rbx), %rax
10000624b:	movq	%rax, 80(%rbx)
10000624f:	movq	%rax, 72(%rbx)
100006253:	movl	$0, 396(%rbx)
10000625d:	xorps	%xmm0, %xmm0
100006260:	movups	%xmm0, 16(%rbx)
100006264:	movq	$0, 32(%rbx)
10000626c:	jmp	0x1000061b8
100006271:	movq	24(%rbx), %r8
100006275:	cmpq	32(%rbx), %r8
100006279:	je	0x100006197
10000627f:	movq	64(%rbx), %rdx
100006283:	movq	128(%rbx), %rdi
10000628a:	subq	16(%rbx), %r8
10000628e:	movq	(%rdi), %rax
100006291:	leaq	-176(%rbp), %rsi
100006298:	callq	*64(%rax)
10000629b:	cltq
10000629d:	addq	72(%rbx), %r15
1000062a1:	addq	64(%rbx), %rax
1000062a5:	subq	%rax, %r15
1000062a8:	movb	$1, %r12b
1000062ab:	jmp	0x10000619a
1000062b0:	callq	0x1000126b4 ## symbol stub for: ___stack_chk_fail
1000062b5:	callq	0x1000067ac
1000062ba:	pushq	%rbp
1000062bb:	movq	%rsp, %rbp
1000062be:	pushq	%r15
1000062c0:	pushq	%r14
1000062c2:	pushq	%r12
1000062c4:	pushq	%rbx
1000062c5:	subq	$16, %rsp
1000062c9:	cmpq	$0, 120(%rdi)
1000062ce:	je	0x10000632d
1000062d0:	movq	%rdi, %rbx
1000062d3:	movl	396(%rdi), %ecx
1000062d9:	testb	$8, %cl
1000062dc:	jne	0x100006337
1000062de:	xorps	%xmm0, %xmm0
1000062e1:	movups	%xmm0, 40(%rbx)
1000062e5:	movq	$0, 56(%rbx)
1000062ed:	movzbl	402(%rbx), %eax
1000062f4:	movl	%eax, %edx
1000062f6:	xorl	$1, %edx
1000062f9:	shll	$4, %edx
1000062fc:	leaq	104(%rbx), %rsi
100006300:	leaq	64(%rbx), %rdi
100006304:	testl	%eax, %eax
100006306:	cmovneq	%rdi, %rsi
10000630a:	movq	(%rsi), %rsi
10000630d:	movq	96(%rbx,%rdx), %rax
100006312:	addq	%rsi, %rax
100006315:	movq	%rsi, 16(%rbx)
100006319:	movq	%rax, 24(%rbx)
10000631d:	movq	%rax, 32(%rbx)
100006321:	movl	$8, 396(%rbx)
10000632b:	jmp	0x10000633b
10000632d:	movl	$4294967295, %eax
100006332:	jmp	0x100006561
100006337:	movq	24(%rbx), %rax
10000633b:	leaq	-33(%rbp), %r15
10000633f:	testq	%rax, %rax
100006342:	jne	0x100006354
100006344:	leaq	-32(%rbp), %rax
100006348:	movq	%r15, 16(%rbx)
10000634c:	movq	%rax, 24(%rbx)
100006350:	movq	%rax, 32(%rbx)
100006354:	movq	32(%rbx), %rsi
100006358:	testb	$8, %cl
10000635b:	jne	0x100006362
10000635d:	xorl	%r14d, %r14d
100006360:	jmp	0x100006384
100006362:	movq	%rsi, %rcx
100006365:	subq	16(%rbx), %rcx
100006369:	movq	%rcx, %rdx
10000636c:	shrq	$63, %rdx
100006370:	addq	%rcx, %rdx
100006373:	sarq	%rdx
100006376:	cmpq	$4, %rdx
10000637a:	movl	$4, %r14d
100006380:	cmovbq	%rdx, %r14
100006384:	cmpq	%rsi, %rax
100006387:	je	0x100006391
100006389:	movzbl	(%rax), %eax
10000638c:	jmp	0x100006549
100006391:	movq	16(%rbx), %rdi
100006395:	subq	%r14, %rsi
100006398:	movq	%r14, %rdx
10000639b:	callq	0x100012744 ## symbol stub for: _memmove
1000063a0:	cmpb	$1, 402(%rbx)
1000063a7:	jne	0x1000063eb
1000063a9:	movq	16(%rbx), %rdi
1000063ad:	addq	%r14, %rdi
1000063b0:	movq	32(%rbx), %rdx
1000063b4:	movq	120(%rbx), %rcx
1000063b8:	subq	%rdi, %rdx
1000063bb:	movl	$1, %esi
1000063c0:	callq	0x1000126f6 ## symbol stub for: _fread
1000063c5:	testq	%rax, %rax
1000063c8:	je	0x100006544
1000063ce:	movq	16(%rbx), %rcx
1000063d2:	leaq	(%rcx,%r14), %rdx
1000063d6:	addq	%rdx, %rax
1000063d9:	movq	%rdx, 24(%rbx)
1000063dd:	movq	%rax, 32(%rbx)
1000063e1:	movzbl	(%rcx,%r14), %eax
1000063e6:	jmp	0x100006549
1000063eb:	movq	72(%rbx), %rsi
1000063ef:	movq	80(%rbx), %rcx
1000063f3:	movq	%rcx, %rdx
1000063f6:	movq	%rcx, %rax
1000063f9:	subq	%rsi, %rdx
1000063fc:	je	0x10000640f
1000063fe:	movq	64(%rbx), %rdi
100006402:	callq	0x100012744 ## symbol stub for: _memmove
100006407:	movq	72(%rbx), %rcx
10000640b:	movq	80(%rbx), %rax
10000640f:	subq	%rcx, %rax
100006412:	movq	64(%rbx), %rcx
100006416:	leaq	(%rcx,%rax), %rdi
10000641a:	movq	%rdi, 72(%rbx)
10000641e:	leaq	88(%rbx), %rdx
100006422:	cmpq	%rdx, %rcx
100006425:	je	0x10000642d
100006427:	movq	96(%rbx), %rdx
10000642b:	jmp	0x100006432
10000642d:	movl	$8, %edx
100006432:	addq	%rdx, %rcx
100006435:	movq	%rcx, 80(%rbx)
100006439:	movq	112(%rbx), %rcx
10000643d:	subq	%r14, %rcx
100006440:	subq	%rax, %rdx
100006443:	cmpq	%rcx, %rdx
100006446:	cmovaeq	%rcx, %rdx
10000644a:	movups	136(%rbx), %xmm0
100006451:	movups	%xmm0, 264(%rbx)
100006458:	movups	152(%rbx), %xmm0
10000645f:	movups	%xmm0, 280(%rbx)
100006466:	movups	168(%rbx), %xmm0
10000646d:	movups	%xmm0, 296(%rbx)
100006474:	movups	184(%rbx), %xmm0
10000647b:	movups	%xmm0, 312(%rbx)
100006482:	movups	200(%rbx), %xmm0
100006489:	movups	%xmm0, 328(%rbx)
100006490:	movups	216(%rbx), %xmm0
100006497:	movups	%xmm0, 344(%rbx)
10000649e:	movups	232(%rbx), %xmm0
1000064a5:	movups	%xmm0, 360(%rbx)
1000064ac:	movups	248(%rbx), %xmm0
1000064b3:	movups	%xmm0, 376(%rbx)
1000064ba:	movq	120(%rbx), %rcx
1000064be:	movl	$1, %esi
1000064c3:	callq	0x1000126f6 ## symbol stub for: _fread
1000064c8:	testq	%rax, %rax
1000064cb:	je	0x100006544
1000064cd:	movq	128(%rbx), %rdi
1000064d4:	testq	%rdi, %rdi
1000064d7:	je	0x10000656e
1000064dd:	leaq	72(%rbx), %r8
1000064e1:	addq	72(%rbx), %rax
1000064e5:	leaq	136(%rbx), %rsi
1000064ec:	movq	%rax, 80(%rbx)
1000064f0:	movq	16(%rbx), %r10
1000064f4:	movq	64(%rbx), %rdx
1000064f8:	leaq	(%r10,%r14), %r9
1000064fc:	addq	112(%rbx), %r10
100006500:	movq	(%rdi), %r11
100006503:	leaq	-48(%rbp), %r12
100006507:	movq	%rax, %rcx
10000650a:	pushq	%r12
10000650c:	pushq	%r10
10000650e:	callq	*32(%r11)
100006512:	addq	$16, %rsp
100006516:	cmpl	$3, %eax
100006519:	jne	0x100006529
10000651b:	movq	64(%rbx), %r14
10000651f:	movq	80(%rbx), %rax
100006523:	movq	%r14, 16(%rbx)
100006527:	jmp	0x100006536
100006529:	movq	-48(%rbp), %rax
10000652d:	addq	16(%rbx), %r14
100006531:	cmpq	%r14, %rax
100006534:	je	0x100006544
100006536:	movq	%r14, 24(%rbx)
10000653a:	movq	%rax, 32(%rbx)
10000653e:	movzbl	(%r14), %eax
100006542:	jmp	0x100006549
100006544:	movl	$4294967295, %eax
100006549:	cmpq	%r15, 16(%rbx)
10000654d:	jne	0x100006561
10000654f:	addq	$16, %rbx
100006553:	xorps	%xmm0, %xmm0
100006556:	movups	%xmm0, (%rbx)
100006559:	movq	$0, 16(%rbx)
100006561:	addq	$16, %rsp
100006565:	popq	%rbx
100006566:	popq	%r12
100006568:	popq	%r14
10000656a:	popq	%r15
10000656c:	popq	%rbp
10000656d:	retq
10000656e:	callq	0x1000067ac
100006573:	nop
100006574:	movl	$4294967295, %eax
100006579:	cmpq	$0, 120(%rdi)
10000657e:	je	0x1000065bb
100006580:	movq	24(%rdi), %rcx
100006584:	cmpq	%rcx, 16(%rdi)
100006588:	jae	0x1000065bb
10000658a:	cmpl	$-1, %esi
10000658d:	je	0x1000065b2
10000658f:	pushq	%rbp
100006590:	movq	%rsp, %rbp
100006593:	testb	$16, 392(%rdi)
10000659a:	jne	0x1000065a2
10000659c:	cmpb	%sil, -1(%rcx)
1000065a0:	jne	0x1000065b0
1000065a2:	leaq	-1(%rcx), %rax
1000065a6:	movq	%rax, 24(%rdi)
1000065aa:	movb	%sil, -1(%rcx)
1000065ae:	movl	%esi, %eax
1000065b0:	popq	%rbp
1000065b1:	retq
1000065b2:	decq	%rcx
1000065b5:	movq	%rcx, 24(%rdi)
1000065b9:	xorl	%eax, %eax
1000065bb:	retq
1000065bc:	pushq	%rbp
1000065bd:	movq	%rsp, %rbp
1000065c0:	pushq	%r15
1000065c2:	pushq	%r14
1000065c4:	pushq	%r13
1000065c6:	pushq	%r12
1000065c8:	pushq	%rbx
1000065c9:	subq	$40, %rsp
1000065cd:	cmpq	$0, 120(%rdi)
1000065d2:	je	0x100006754
1000065d8:	movl	%esi, %ebx
1000065da:	movq	%rdi, %r14
1000065dd:	callq	0x1000067de
1000065e2:	movq	40(%r14), %r12
1000065e6:	movq	48(%r14), %rcx
1000065ea:	movq	56(%r14), %r13
1000065ee:	cmpl	$-1, %ebx
1000065f1:	je	0x10000661f
1000065f3:	testq	%rcx, %rcx
1000065f6:	jne	0x10000660c
1000065f8:	leaq	-40(%rbp), %rax
1000065fc:	leaq	-41(%rbp), %rcx
100006600:	movq	%rcx, 48(%r14)
100006604:	movq	%rcx, 40(%r14)
100006608:	movq	%rax, 56(%r14)
10000660c:	movb	%bl, (%rcx)
10000660e:	movq	40(%r14), %rdx
100006612:	movq	48(%r14), %rcx
100006616:	incq	%rcx
100006619:	movq	%rcx, 48(%r14)
10000661d:	jmp	0x100006622
10000661f:	movq	%r12, %rdx
100006622:	movq	%rcx, %r15
100006625:	subq	%rdx, %r15
100006628:	je	0x10000674a
10000662e:	cmpb	$1, 402(%r14)
100006636:	jne	0x100006662
100006638:	movq	120(%r14), %rcx
10000663c:	movl	$1, %esi
100006641:	movq	%rdx, %rdi
100006644:	movq	%r15, %rdx
100006647:	callq	0x100012714 ## symbol stub for: _fwrite
10000664c:	movq	%rax, %rcx
10000664f:	movl	$4294967295, %eax
100006654:	cmpq	%r15, %rcx
100006657:	je	0x10000673e
10000665d:	jmp	0x100006759
100006662:	movq	%r13, -56(%rbp)
100006666:	movq	%r12, -64(%rbp)
10000666a:	movq	64(%r14), %rax
10000666e:	movq	%rax, -80(%rbp)
100006672:	movq	128(%r14), %rdi
100006679:	testq	%rdi, %rdi
10000667c:	je	0x100006714
100006682:	leaq	136(%r14), %r15
100006689:	movq	64(%r14), %r9
10000668d:	movq	96(%r14), %rax
100006691:	addq	%r9, %rax
100006694:	movq	(%rdi), %r10
100006697:	movq	%r15, %rsi
10000669a:	leaq	-72(%rbp), %r8
10000669e:	leaq	-80(%rbp), %r11
1000066a2:	pushq	%r11
1000066a4:	pushq	%rax
1000066a5:	callq	*24(%r10)
1000066a9:	addq	$16, %rsp
1000066ad:	movq	40(%r14), %rdi
1000066b1:	cmpq	%rdi, -72(%rbp)
1000066b5:	je	0x100006754
1000066bb:	movl	%eax, %r13d
1000066be:	cmpl	$3, %eax
1000066c1:	je	0x100006719
1000066c3:	cmpl	$1, %r13d
1000066c7:	ja	0x100006754
1000066cd:	movq	-80(%rbp), %r12
1000066d1:	movq	64(%r14), %rdi
1000066d5:	movq	120(%r14), %rcx
1000066d9:	subq	%rdi, %r12
1000066dc:	movl	$1, %esi
1000066e1:	movq	%r12, %rdx
1000066e4:	callq	0x100012714 ## symbol stub for: _fwrite
1000066e9:	cmpq	%r12, %rax
1000066ec:	jne	0x100006754
1000066ee:	cmpl	$1, %r13d
1000066f2:	jne	0x100006736
1000066f4:	movq	-72(%rbp), %rdx
1000066f8:	movq	48(%r14), %rcx
1000066fc:	movq	%rdx, 40(%r14)
100006700:	movq	%rcx, 56(%r14)
100006704:	movq	128(%r14), %rdi
10000670b:	testq	%rdi, %rdi
10000670e:	jne	0x100006689
100006714:	callq	0x1000067ac
100006719:	movq	48(%r14), %r15
10000671d:	movq	120(%r14), %rcx
100006721:	subq	%rdi, %r15
100006724:	movl	$1, %esi
100006729:	movq	%r15, %rdx
10000672c:	callq	0x100012714 ## symbol stub for: _fwrite
100006731:	cmpq	%r15, %rax
100006734:	jne	0x100006754
100006736:	movq	-64(%rbp), %r12
10000673a:	movq	-56(%rbp), %r13
10000673e:	movq	%r12, 48(%r14)
100006742:	movq	%r12, 40(%r14)
100006746:	movq	%r13, 56(%r14)
10000674a:	xorl	%eax, %eax
10000674c:	cmpl	$-1, %ebx
10000674f:	cmovnel	%ebx, %eax
100006752:	jmp	0x100006759
100006754:	movl	$4294967295, %eax
100006759:	addq	$40, %rsp
10000675d:	popq	%rbx
10000675e:	popq	%r12
100006760:	popq	%r13
100006762:	popq	%r14
100006764:	popq	%r15
100006766:	popq	%rbp
100006767:	retq
100006768:	testq	%rdx, %rdx
10000676b:	jne	0x1000067ab
10000676d:	testq	%rsi, %rsi
100006770:	jne	0x1000067ab
100006772:	pushq	%rbp
100006773:	movq	%rsp, %rbp
100006776:	pushq	%r14
100006778:	pushq	%rbx
100006779:	movq	%rdi, %rbx
10000677c:	cmpl	$32, 396(%rdi)
100006783:	jne	0x1000067a7
100006785:	movq	120(%rbx), %rdi
100006789:	testq	%rdi, %rdi
10000678c:	je	0x10000679a
10000678e:	xorl	%r14d, %r14d
100006791:	xorl	%esi, %esi
100006793:	callq	0x100012774 ## symbol stub for: _setbuf
100006798:	jmp	0x1000067a0
10000679a:	movl	$34, %r14d
1000067a0:	movl	%r14d, 396(%rbx)
1000067a7:	popq	%rbx
1000067a8:	popq	%r14
1000067aa:	popq	%rbp
1000067ab:	retq
1000067ac:	pushq	%rbp
1000067ad:	movq	%rsp, %rbp
1000067b0:	pushq	%rbx
1000067b1:	pushq	%rax
1000067b2:	movl	$8, %edi
1000067b7:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
1000067bc:	movq	%rax, %rbx
1000067bf:	movq	%rax, %rdi
1000067c2:	callq	0x10001265a ## symbol stub for: __ZNSt8bad_castC1Ev
1000067c7:	movq	59594(%rip), %rsi ## literal pool symbol address: __ZTISt8bad_cast
1000067ce:	movq	59547(%rip), %rdx ## literal pool symbol address: __ZNSt8bad_castD1Ev
1000067d5:	movq	%rbx, %rdi
1000067d8:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
1000067dd:	nop
1000067de:	pushq	%rbp
1000067df:	movq	%rsp, %rbp
1000067e2:	testb	$16, 396(%rdi)
1000067e9:	jne	0x100006857
1000067eb:	xorps	%xmm0, %xmm0
1000067ee:	movups	%xmm0, 16(%rdi)
1000067f2:	movq	$0, 32(%rdi)
1000067fa:	movq	96(%rdi), %rax
1000067fe:	cmpq	$9, %rax
100006802:	jb	0x100006825
100006804:	cmpb	$1, 402(%rdi)
10000680b:	jne	0x100006833
10000680d:	movq	64(%rdi), %rcx
100006811:	addq	%rcx, %rax
100006814:	decq	%rax
100006817:	movq	%rcx, 48(%rdi)
10000681b:	movq	%rcx, 40(%rdi)
10000681f:	movq	%rax, 56(%rdi)
100006823:	jmp	0x10000684d
100006825:	movups	%xmm0, 40(%rdi)
100006829:	movq	$0, 56(%rdi)
100006831:	jmp	0x10000684d
100006833:	movq	104(%rdi), %rax
100006837:	movq	112(%rdi), %rcx
10000683b:	addq	%rax, %rcx
10000683e:	decq	%rcx
100006841:	movq	%rax, 48(%rdi)
100006845:	movq	%rax, 40(%rdi)
100006849:	movq	%rcx, 56(%rdi)
10000684d:	movl	$16, 396(%rdi)
100006857:	popq	%rbp
100006858:	retq
100006859:	nop
10000685a:	pushq	%rbp
10000685b:	movq	%rsp, %rbp
10000685e:	pushq	%r15
100006860:	pushq	%r14
100006862:	pushq	%rbx
100006863:	pushq	%rax
100006864:	xorps	%xmm0, %xmm0
100006867:	movups	%xmm0, (%rdi)
10000686a:	movq	$0, 16(%rdi)
100006872:	testq	%rsi, %rsi
100006875:	je	0x100006896
100006877:	movq	%rsi, %r14
10000687a:	movq	%rdi, %rbx
10000687d:	callq	0x1000068be
100006882:	movq	8(%rbx), %rdi
100006886:	leaq	(%rdi,%r14), %r15
10000688a:	movq	%r14, %rsi
10000688d:	callq	0x10001267e ## symbol stub for: ___bzero
100006892:	movq	%r15, 8(%rbx)
100006896:	addq	$8, %rsp
10000689a:	popq	%rbx
10000689b:	popq	%r14
10000689d:	popq	%r15
10000689f:	popq	%rbp
1000068a0:	retq
1000068a1:	movq	%rax, %r14
1000068a4:	movq	(%rbx), %rdi
1000068a7:	testq	%rdi, %rdi
1000068aa:	je	0x1000068b5
1000068ac:	movq	%rdi, 8(%rbx)
1000068b0:	callq	0x10001266c ## symbol stub for: __ZdlPv
1000068b5:	movq	%r14, %rdi
1000068b8:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
1000068bd:	nop
1000068be:	pushq	%rbp
1000068bf:	movq	%rsp, %rbp
1000068c2:	pushq	%r14
1000068c4:	pushq	%rbx
1000068c5:	testq	%rsi, %rsi
1000068c8:	js	0x1000068eb
1000068ca:	movq	%rsi, %r14
1000068cd:	movq	%rdi, %rbx
1000068d0:	movq	%rsi, %rdi
1000068d3:	callq	0x100012678 ## symbol stub for: __Znwm
1000068d8:	movq	%rax, (%rbx)
1000068db:	movq	%rax, 8(%rbx)
1000068df:	addq	%r14, %rax
1000068e2:	movq	%rax, 16(%rbx)
1000068e6:	popq	%rbx
1000068e7:	popq	%r14
1000068e9:	popq	%rbp
1000068ea:	retq
1000068eb:	callq	0x1000068f0
1000068f0:	pushq	%rbp
1000068f1:	movq	%rsp, %rbp
1000068f4:	leaq	53611(%rip), %rdi ## literal pool for: "vector"
1000068fb:	callq	0x100000bdc
100006900:	pushq	%rbp
100006901:	movq	%rsp, %rbp
100006904:	pushq	%r14
100006906:	pushq	%rbx
100006907:	subq	$48, %rsp
10000690b:	movq	59310(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100006912:	movq	(%rax), %rax
100006915:	movq	%rax, -24(%rbp)
100006919:	movq	16(%rdi), %rax
10000691d:	leaq	4(%rax), %rcx
100006921:	cmpq	8(%rdi), %rcx
100006925:	ja	0x100006950
100006927:	movl	(%rsi), %edx
100006929:	movq	(%rdi), %rsi
10000692c:	movl	%edx, (%rsi,%rax)
10000692f:	movq	%rcx, 16(%rdi)
100006933:	movq	59270(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
10000693a:	movq	(%rax), %rax
10000693d:	cmpq	-24(%rbp), %rax
100006941:	jne	0x1000069d9
100006947:	addq	$48, %rsp
10000694b:	popq	%rbx
10000694c:	popq	%r14
10000694e:	popq	%rbp
10000694f:	retq
100006950:	movl	$32, %edi
100006955:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
10000695a:	movq	%rax, %rbx
10000695d:	callq	0x1000125d6 ## symbol stub for: __ZNSt3__115system_categoryEv
100006962:	movl	$4072958624, %edx
100006967:	leaq	-64(%rbp), %rcx
10000696b:	movl	%edx, (%rcx)
10000696d:	movl	$2358274199, %edx
100006972:	movl	%edx, 4(%rcx)
100006975:	movl	$1038901570, %edx
10000697a:	movl	%edx, 8(%rcx)
10000697d:	movl	$1823043721, %edx
100006982:	movl	%edx, 12(%rcx)
100006985:	movl	$2477788100, %edx
10000698a:	leaq	-48(%rbp), %rsi
10000698e:	movl	%edx, (%rsi)
100006990:	movl	$3825147063, %edx
100006995:	movl	%edx, 4(%rsi)
100006998:	movl	$1551962722, %edx
10000699d:	movl	%edx, 8(%rsi)
1000069a0:	movl	$1823022309, %edx
1000069a5:	movl	%edx, 12(%rsi)
1000069a8:	movaps	(%rsi), %xmm0
1000069ab:	xorps	(%rcx), %xmm0
1000069ae:	movaps	%xmm0, (%rcx)
1000069b1:	movq	%rbx, %rdi
1000069b4:	movl	$34, %esi
1000069b9:	movq	%rax, %rdx
1000069bc:	callq	0x100012588 ## symbol stub for: __ZNSt3__112system_errorC1EiRKNS_14error_categoryEPKc
1000069c1:	movq	59064(%rip), %rsi ## literal pool symbol address: __ZTINSt3__112system_errorE
1000069c8:	movq	58993(%rip), %rdx ## literal pool symbol address: __ZNSt3__112system_errorD1Ev
1000069cf:	movq	%rbx, %rdi
1000069d2:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
1000069d7:	ud2
1000069d9:	callq	0x1000126b4 ## symbol stub for: ___stack_chk_fail
1000069de:	movq	%rax, %r14
1000069e1:	jmp	0x1000069ee
1000069e3:	movq	%rax, %r14
1000069e6:	movq	%rbx, %rdi
1000069e9:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
1000069ee:	movq	%r14, %rdi
1000069f1:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
1000069f6:	pushq	%rbp
1000069f7:	movq	%rsp, %rbp
1000069fa:	movl	(%rsi), %eax
1000069fc:	popq	%rbp
1000069fd:	retq
1000069fe:	pushq	%rbp
1000069ff:	movq	%rsp, %rbp
100006a02:	pushq	%r14
100006a04:	pushq	%rbx
100006a05:	subq	$48, %rsp
100006a09:	movq	59056(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100006a10:	movq	(%rax), %rax
100006a13:	movq	%rax, -24(%rbp)
100006a17:	movq	16(%rdi), %rax
100006a1b:	leaq	1(%rax), %rcx
100006a1f:	cmpq	8(%rdi), %rcx
100006a23:	ja	0x100006a4e
100006a25:	movb	(%rsi), %cl
100006a27:	movq	(%rdi), %rdx
100006a2a:	movb	%cl, (%rdx,%rax)
100006a2d:	incq	16(%rdi)
100006a31:	movq	59016(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100006a38:	movq	(%rax), %rax
100006a3b:	cmpq	-24(%rbp), %rax
100006a3f:	jne	0x100006ad7
100006a45:	addq	$48, %rsp
100006a49:	popq	%rbx
100006a4a:	popq	%r14
100006a4c:	popq	%rbp
100006a4d:	retq
100006a4e:	movl	$32, %edi
100006a53:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
100006a58:	movq	%rax, %rbx
100006a5b:	callq	0x1000125d6 ## symbol stub for: __ZNSt3__115system_categoryEv
100006a60:	movl	$4072958624, %edx
100006a65:	leaq	-64(%rbp), %rcx
100006a69:	movl	%edx, (%rcx)
100006a6b:	movl	$2358274199, %edx
100006a70:	movl	%edx, 4(%rcx)
100006a73:	movl	$1038901570, %edx
100006a78:	movl	%edx, 8(%rcx)
100006a7b:	movl	$1823043721, %edx
100006a80:	movl	%edx, 12(%rcx)
100006a83:	movl	$2477788100, %edx
100006a88:	leaq	-48(%rbp), %rsi
100006a8c:	movl	%edx, (%rsi)
100006a8e:	movl	$3825147063, %edx
100006a93:	movl	%edx, 4(%rsi)
100006a96:	movl	$1551962722, %edx
100006a9b:	movl	%edx, 8(%rsi)
100006a9e:	movl	$1823022309, %edx
100006aa3:	movl	%edx, 12(%rsi)
100006aa6:	movaps	(%rsi), %xmm0
100006aa9:	xorps	(%rcx), %xmm0
100006aac:	movaps	%xmm0, (%rcx)
100006aaf:	movq	%rbx, %rdi
100006ab2:	movl	$34, %esi
100006ab7:	movq	%rax, %rdx
100006aba:	callq	0x100012588 ## symbol stub for: __ZNSt3__112system_errorC1EiRKNS_14error_categoryEPKc
100006abf:	movq	58810(%rip), %rsi ## literal pool symbol address: __ZTINSt3__112system_errorE
100006ac6:	movq	58739(%rip), %rdx ## literal pool symbol address: __ZNSt3__112system_errorD1Ev
100006acd:	movq	%rbx, %rdi
100006ad0:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
100006ad5:	ud2
100006ad7:	callq	0x1000126b4 ## symbol stub for: ___stack_chk_fail
100006adc:	movq	%rax, %r14
100006adf:	jmp	0x100006aec
100006ae1:	movq	%rax, %r14
100006ae4:	movq	%rbx, %rdi
100006ae7:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
100006aec:	movq	%r14, %rdi
100006aef:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100006af4:	pushq	%rbp
100006af5:	movq	%rsp, %rbp
100006af8:	pushq	%r15
100006afa:	pushq	%r14
100006afc:	pushq	%r12
100006afe:	pushq	%rbx
100006aff:	cmpq	$-8, %rsi
100006b03:	jae	0x100006b73
100006b05:	movl	%edx, %r15d
100006b08:	movq	%rsi, %rbx
100006b0b:	movq	%rdi, %r14
100006b0e:	cmpq	$23, %rsi
100006b12:	jae	0x100006b24
100006b14:	leal	(%rbx,%rbx), %eax
100006b17:	movb	%al, (%r14)
100006b1a:	incq	%r14
100006b1d:	testq	%rbx, %rbx
100006b20:	jne	0x100006b56
100006b22:	jmp	0x100006b65
100006b24:	movq	%rbx, %rax
100006b27:	orq	$7, %rax
100006b2b:	leaq	1(%rax), %rcx
100006b2f:	cmpq	$23, %rax
100006b33:	movl	$26, %r12d
100006b39:	cmovneq	%rcx, %r12
100006b3d:	movq	%r12, %rdi
100006b40:	callq	0x100012678 ## symbol stub for: __Znwm
100006b45:	movq	%rax, 16(%r14)
100006b49:	incq	%r12
100006b4c:	movq	%r12, (%r14)
100006b4f:	movq	%rbx, 8(%r14)
100006b53:	movq	%rax, %r14
100006b56:	movzbl	%r15b, %esi
100006b5a:	movq	%r14, %rdi
100006b5d:	movq	%rbx, %rdx
100006b60:	callq	0x10001274a ## symbol stub for: _memset
100006b65:	movb	$0, (%r14,%rbx)
100006b6a:	popq	%rbx
100006b6b:	popq	%r12
100006b6d:	popq	%r14
100006b6f:	popq	%r15
100006b71:	popq	%rbp
100006b72:	retq
100006b73:	callq	0x100000bcc
100006b78:	pushq	%rbp
100006b79:	movq	%rsp, %rbp
100006b7c:	pushq	%r14
100006b7e:	pushq	%rbx
100006b7f:	subq	$48, %rsp
100006b83:	movq	58678(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100006b8a:	movq	(%rax), %rax
100006b8d:	movq	%rax, -24(%rbp)
100006b91:	movq	16(%rdi), %rax
100006b95:	leaq	4(%rax), %rcx
100006b99:	cmpq	8(%rdi), %rcx
100006b9d:	ja	0x100006bc6
100006b9f:	movq	(%rdi), %rdx
100006ba2:	movl	(%rdx,%rax), %eax
100006ba5:	movq	%rcx, 16(%rdi)
100006ba9:	movq	58640(%rip), %rcx ## literal pool symbol address: ___stack_chk_guard
100006bb0:	movq	(%rcx), %rcx
100006bb3:	cmpq	-24(%rbp), %rcx
100006bb7:	jne	0x100006c4f
100006bbd:	addq	$48, %rsp
100006bc1:	popq	%rbx
100006bc2:	popq	%r14
100006bc4:	popq	%rbp
100006bc5:	retq
100006bc6:	movl	$32, %edi
100006bcb:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
100006bd0:	movq	%rax, %rbx
100006bd3:	callq	0x1000125d6 ## symbol stub for: __ZNSt3__115system_categoryEv
100006bd8:	movl	$4072958624, %edx
100006bdd:	leaq	-64(%rbp), %rcx
100006be1:	movl	%edx, (%rcx)
100006be3:	movl	$2358274199, %edx
100006be8:	movl	%edx, 4(%rcx)
100006beb:	movl	$1038901570, %edx
100006bf0:	movl	%edx, 8(%rcx)
100006bf3:	movl	$1823043721, %edx
100006bf8:	movl	%edx, 12(%rcx)
100006bfb:	movl	$2477788100, %edx
100006c00:	leaq	-48(%rbp), %rsi
100006c04:	movl	%edx, (%rsi)
100006c06:	movl	$3825147063, %edx
100006c0b:	movl	%edx, 4(%rsi)
100006c0e:	movl	$1551962722, %edx
100006c13:	movl	%edx, 8(%rsi)
100006c16:	movl	$1823022309, %edx
100006c1b:	movl	%edx, 12(%rsi)
100006c1e:	movaps	(%rsi), %xmm0
100006c21:	xorps	(%rcx), %xmm0
100006c24:	movaps	%xmm0, (%rcx)
100006c27:	movq	%rbx, %rdi
100006c2a:	movl	$34, %esi
100006c2f:	movq	%rax, %rdx
100006c32:	callq	0x100012588 ## symbol stub for: __ZNSt3__112system_errorC1EiRKNS_14error_categoryEPKc
100006c37:	movq	58434(%rip), %rsi ## literal pool symbol address: __ZTINSt3__112system_errorE
100006c3e:	movq	58363(%rip), %rdx ## literal pool symbol address: __ZNSt3__112system_errorD1Ev
100006c45:	movq	%rbx, %rdi
100006c48:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
100006c4d:	ud2
100006c4f:	callq	0x1000126b4 ## symbol stub for: ___stack_chk_fail
100006c54:	movq	%rax, %r14
100006c57:	jmp	0x100006c64
100006c59:	movq	%rax, %r14
100006c5c:	movq	%rbx, %rdi
100006c5f:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
100006c64:	movq	%r14, %rdi
100006c67:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100006c6c:	pushq	%rbp
100006c6d:	movq	%rsp, %rbp
100006c70:	pushq	%r15
100006c72:	pushq	%r14
100006c74:	pushq	%rbx
100006c75:	pushq	%rax
100006c76:	xorps	%xmm0, %xmm0
100006c79:	movups	%xmm0, (%rdi)
100006c7c:	movq	$0, 16(%rdi)
100006c84:	testq	%rsi, %rsi
100006c87:	je	0x100006ca8
100006c89:	movq	%rsi, %r14
100006c8c:	movq	%rdi, %rbx
100006c8f:	callq	0x100006cd0
100006c94:	movq	8(%rbx), %rdi
100006c98:	leaq	(%rdi,%r14), %r15
100006c9c:	movq	%r14, %rsi
100006c9f:	callq	0x10001267e ## symbol stub for: ___bzero
100006ca4:	movq	%r15, 8(%rbx)
100006ca8:	addq	$8, %rsp
100006cac:	popq	%rbx
100006cad:	popq	%r14
100006caf:	popq	%r15
100006cb1:	popq	%rbp
100006cb2:	retq
100006cb3:	movq	%rax, %r14
100006cb6:	movq	(%rbx), %rdi
100006cb9:	testq	%rdi, %rdi
100006cbc:	je	0x100006cc7
100006cbe:	movq	%rdi, 8(%rbx)
100006cc2:	callq	0x10001266c ## symbol stub for: __ZdlPv
100006cc7:	movq	%r14, %rdi
100006cca:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100006ccf:	nop
100006cd0:	pushq	%rbp
100006cd1:	movq	%rsp, %rbp
100006cd4:	pushq	%r14
100006cd6:	pushq	%rbx
100006cd7:	testq	%rsi, %rsi
100006cda:	js	0x100006cfd
100006cdc:	movq	%rsi, %r14
100006cdf:	movq	%rdi, %rbx
100006ce2:	movq	%rsi, %rdi
100006ce5:	callq	0x100012678 ## symbol stub for: __Znwm
100006cea:	movq	%rax, (%rbx)
100006ced:	movq	%rax, 8(%rbx)
100006cf1:	addq	%r14, %rax
100006cf4:	movq	%rax, 16(%rbx)
100006cf8:	popq	%rbx
100006cf9:	popq	%r14
100006cfb:	popq	%rbp
100006cfc:	retq
100006cfd:	callq	0x100006d02
100006d02:	pushq	%rbp
100006d03:	movq	%rsp, %rbp
100006d06:	leaq	52569(%rip), %rdi ## literal pool for: "vector"
100006d0d:	callq	0x100000bdc
100006d12:	pushq	%rbp
100006d13:	movq	%rsp, %rbp
100006d16:	pushq	%r14
100006d18:	pushq	%rbx
100006d19:	subq	$48, %rsp
100006d1d:	movq	58268(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
100006d24:	movq	(%rax), %rax
100006d27:	movq	%rax, -24(%rbp)
100006d2b:	movq	16(%rdi), %rax
100006d2f:	leaq	1(%rax), %rcx
100006d33:	cmpq	8(%rdi), %rcx
100006d37:	ja	0x100006d61
100006d39:	movq	(%rdi), %rdx
100006d3c:	movzbl	(%rdx,%rax), %eax
100006d40:	movq	%rcx, 16(%rdi)
100006d44:	movq	58229(%rip), %rcx ## literal pool symbol address: ___stack_chk_guard
100006d4b:	movq	(%rcx), %rcx
100006d4e:	cmpq	-24(%rbp), %rcx
100006d52:	jne	0x100006dea
100006d58:	addq	$48, %rsp
100006d5c:	popq	%rbx
100006d5d:	popq	%r14
100006d5f:	popq	%rbp
100006d60:	retq
100006d61:	movl	$32, %edi
100006d66:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
100006d6b:	movq	%rax, %rbx
100006d6e:	callq	0x1000125d6 ## symbol stub for: __ZNSt3__115system_categoryEv
100006d73:	movl	$4072958624, %edx
100006d78:	leaq	-64(%rbp), %rcx
100006d7c:	movl	%edx, (%rcx)
100006d7e:	movl	$2358274199, %edx
100006d83:	movl	%edx, 4(%rcx)
100006d86:	movl	$1038901570, %edx
100006d8b:	movl	%edx, 8(%rcx)
100006d8e:	movl	$1823043721, %edx
100006d93:	movl	%edx, 12(%rcx)
100006d96:	movl	$2477788100, %edx
100006d9b:	leaq	-48(%rbp), %rsi
100006d9f:	movl	%edx, (%rsi)
100006da1:	movl	$3825147063, %edx
100006da6:	movl	%edx, 4(%rsi)
100006da9:	movl	$1551962722, %edx
100006dae:	movl	%edx, 8(%rsi)
100006db1:	movl	$1823022309, %edx
100006db6:	movl	%edx, 12(%rsi)
100006db9:	movaps	(%rsi), %xmm0
100006dbc:	xorps	(%rcx), %xmm0
100006dbf:	movaps	%xmm0, (%rcx)
100006dc2:	movq	%rbx, %rdi
100006dc5:	movl	$34, %esi
100006dca:	movq	%rax, %rdx
100006dcd:	callq	0x100012588 ## symbol stub for: __ZNSt3__112system_errorC1EiRKNS_14error_categoryEPKc
100006dd2:	movq	58023(%rip), %rsi ## literal pool symbol address: __ZTINSt3__112system_errorE
100006dd9:	movq	57952(%rip), %rdx ## literal pool symbol address: __ZNSt3__112system_errorD1Ev
100006de0:	movq	%rbx, %rdi
100006de3:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
100006de8:	ud2
100006dea:	callq	0x1000126b4 ## symbol stub for: ___stack_chk_fail
100006def:	movq	%rax, %r14
100006df2:	jmp	0x100006dff
100006df4:	movq	%rax, %r14
100006df7:	movq	%rbx, %rdi
100006dfa:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
100006dff:	movq	%r14, %rdi
100006e02:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100006e07:	nop
100006e08:	pushq	%rbp
100006e09:	movq	%rsp, %rbp
100006e0c:	pushq	%r15
100006e0e:	pushq	%r14
100006e10:	pushq	%r12
100006e12:	pushq	%rbx
100006e13:	movq	%rdx, %rbx
100006e16:	movq	%rsi, %r14
100006e19:	movq	%rdi, %r15
100006e1c:	cmpq	$22, %rdx
100006e20:	ja	0x100006e2d
100006e22:	leal	(%rbx,%rbx), %eax
100006e25:	movb	%al, (%r15)
100006e28:	incq	%r15
100006e2b:	jmp	0x100006e65
100006e2d:	cmpq	$-8, %rbx
100006e31:	jae	0x100006e7e
100006e33:	movq	%rbx, %rax
100006e36:	orq	$7, %rax
100006e3a:	leaq	1(%rax), %rcx
100006e3e:	cmpq	$23, %rax
100006e42:	movl	$26, %r12d
100006e48:	cmovneq	%rcx, %r12
100006e4c:	movq	%r12, %rdi
100006e4f:	callq	0x100012678 ## symbol stub for: __Znwm
100006e54:	movq	%rax, 16(%r15)
100006e58:	incq	%r12
100006e5b:	movq	%r12, (%r15)
100006e5e:	movq	%rbx, 8(%r15)
100006e62:	movq	%rax, %r15
100006e65:	incq	%rbx
100006e68:	movq	%r15, %rdi
100006e6b:	movq	%r14, %rsi
100006e6e:	movq	%rbx, %rdx
100006e71:	popq	%rbx
100006e72:	popq	%r12
100006e74:	popq	%r14
100006e76:	popq	%r15
100006e78:	popq	%rbp
100006e79:	jmp	0x100012744 ## symbol stub for: _memmove
100006e7e:	callq	0x100000bcc
100006e83:	nop
100006e84:	pushq	%rbp
100006e85:	movq	%rsp, %rbp
100006e88:	leaq	52183(%rip), %rdi ## literal pool for: "vector"
100006e8f:	callq	0x100000bdc
100006e94:	pushq	%rbp
100006e95:	movq	%rsp, %rbp
100006e98:	pushq	%rbx
100006e99:	pushq	%rax
100006e9a:	movq	%rsi, %rax
100006e9d:	shrq	$61, %rax
100006ea1:	jne	0x100006ebd
100006ea3:	movq	%rsi, %rbx
100006ea6:	leaq	(,%rsi,8), %rdi
100006eae:	callq	0x100012678 ## symbol stub for: __Znwm
100006eb3:	movq	%rbx, %rdx
100006eb6:	addq	$8, %rsp
100006eba:	popq	%rbx
100006ebb:	popq	%rbp
100006ebc:	retq
100006ebd:	callq	0x100005665
100006ec2:	pushq	%rbp
100006ec3:	movq	%rsp, %rbp
100006ec6:	pushq	%r14
100006ec8:	pushq	%rbx
100006ec9:	movq	(%rdi), %rax
100006ecc:	movq	-24(%rax), %rax
100006ed0:	leaq	(%rdi,%rax), %rbx
100006ed4:	leaq	58277(%rip), %rcx
100006edb:	leaq	24(%rcx), %rdx
100006edf:	leaq	(%rdi,%rax), %r14
100006ee3:	addq	$416, %r14
100006eea:	movq	%rdx, -416(%r14)
100006ef1:	addq	$64, %rcx
100006ef5:	movq	%rcx, (%r14)
100006ef8:	addq	%rax, %rdi
100006efb:	addq	$8, %rdi
100006eff:	callq	0x100005ac2
100006f04:	leaq	58309(%rip), %rsi
100006f0b:	addq	$8, %rsi
100006f0f:	movq	%rbx, %rdi
100006f12:	callq	0x1000125be ## symbol stub for: __ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEED2Ev
100006f17:	movq	%r14, %rdi
100006f1a:	popq	%rbx
100006f1b:	popq	%r14
100006f1d:	popq	%rbp
100006f1e:	jmp	0x100012648 ## symbol stub for: __ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
100006f23:	nop
100006f24:	pushq	%rbp
100006f25:	movq	%rsp, %rbp
100006f28:	pushq	%r14
100006f2a:	pushq	%rbx
100006f2b:	movq	%rdi, %rbx
100006f2e:	leaq	58187(%rip), %rax
100006f35:	leaq	24(%rax), %rcx
100006f39:	movq	%rcx, (%rdi)
100006f3c:	leaq	416(%rdi), %r14
100006f43:	addq	$64, %rax
100006f47:	movq	%rax, 416(%rdi)
100006f4e:	addq	$8, %rdi
100006f52:	callq	0x100005ac2
100006f57:	leaq	58226(%rip), %rsi
100006f5e:	addq	$8, %rsi
100006f62:	movq	%rbx, %rdi
100006f65:	callq	0x1000125be ## symbol stub for: __ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEED2Ev
100006f6a:	movq	%r14, %rdi
100006f6d:	callq	0x100012648 ## symbol stub for: __ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
100006f72:	movq	%rbx, %rdi
100006f75:	popq	%rbx
100006f76:	popq	%r14
100006f78:	popq	%rbp
100006f79:	jmp	0x10001266c ## symbol stub for: __ZdlPv
100006f7e:	pushq	%rbp
100006f7f:	movq	%rsp, %rbp
100006f82:	pushq	%r14
100006f84:	pushq	%rbx
100006f85:	movq	(%rdi), %rax
100006f88:	movq	-24(%rax), %rax
100006f8c:	leaq	(%rdi,%rax), %rbx
100006f90:	leaq	58089(%rip), %rcx
100006f97:	leaq	24(%rcx), %rdx
100006f9b:	leaq	(%rdi,%rax), %r14
100006f9f:	addq	$416, %r14
100006fa6:	movq	%rdx, -416(%r14)
100006fad:	addq	$64, %rcx
100006fb1:	movq	%rcx, (%r14)
100006fb4:	addq	%rax, %rdi
100006fb7:	addq	$8, %rdi
100006fbb:	callq	0x100005ac2
100006fc0:	leaq	58121(%rip), %rsi
100006fc7:	addq	$8, %rsi
100006fcb:	movq	%rbx, %rdi
100006fce:	callq	0x1000125be ## symbol stub for: __ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEED2Ev
100006fd3:	movq	%r14, %rdi
100006fd6:	callq	0x100012648 ## symbol stub for: __ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
100006fdb:	movq	%rbx, %rdi
100006fde:	popq	%rbx
100006fdf:	popq	%r14
100006fe1:	popq	%rbp
100006fe2:	jmp	0x10001266c ## symbol stub for: __ZdlPv
100006fe7:	nop
100006fe8:	pushq	%rbp
100006fe9:	movq	%rsp, %rbp
100006fec:	pushq	%r15
100006fee:	pushq	%r14
100006ff0:	pushq	%r13
100006ff2:	pushq	%r12
100006ff4:	pushq	%rbx
100006ff5:	pushq	%rax
100006ff6:	movq	%rsi, %r14
100006ff9:	movq	%rdi, %rbx
100006ffc:	movb	(%rdi), %r12b
100006fff:	testb	$1, %r12b
100007003:	jne	0x100007016
100007005:	movzbl	%r12b, %r13d
100007009:	shrl	%r13d
10000700c:	movl	$22, %eax
100007011:	movl	%r12d, %r15d
100007014:	jmp	0x100007027
100007016:	movq	(%rbx), %r15
100007019:	movq	8(%rbx), %r13
10000701d:	movq	%r15, %rax
100007020:	andq	$-2, %rax
100007024:	decq	%rax
100007027:	cmpq	$22, %r14
10000702b:	ja	0x100007033
10000702d:	leaq	1(%rbx), %rdi
100007031:	jmp	0x100007057
100007033:	leaq	1(%r14), %rdi
100007037:	cmpq	%r14, %rax
10000703a:	jae	0x1000070d4
100007040:	callq	0x100012678 ## symbol stub for: __Znwm
100007045:	movq	%rax, %rdi
100007048:	testb	$1, %r15b
10000704c:	jne	0x100007057
10000704e:	leaq	1(%rbx), %rax
100007052:	xorl	%r12d, %r12d
100007055:	jmp	0x10000705e
100007057:	movq	16(%rbx), %rax
10000705b:	movb	$1, %r12b
10000705e:	testb	$1, %r15b
100007062:	jne	0x10000706d
100007064:	shrb	%r15b
100007067:	movzbl	%r15b, %edx
10000706b:	jmp	0x100007071
10000706d:	movq	8(%rbx), %rdx
100007071:	incq	%rdx
100007074:	je	0x100007092
100007076:	movq	%rdi, %r15
100007079:	movq	%r13, -48(%rbp)
10000707d:	movq	%rax, %r13
100007080:	movq	%rax, %rsi
100007083:	callq	0x100012744 ## symbol stub for: _memmove
100007088:	movq	%r13, %rax
10000708b:	movq	-48(%rbp), %r13
10000708f:	movq	%r15, %rdi
100007092:	testb	%r12b, %r12b
100007095:	je	0x1000070a5
100007097:	movq	%rdi, %r15
10000709a:	movq	%rax, %rdi
10000709d:	callq	0x10001266c ## symbol stub for: __ZdlPv
1000070a2:	movq	%r15, %rdi
1000070a5:	cmpq	$23, %r14
1000070a9:	jae	0x1000070b3
1000070ab:	addb	%r13b, %r13b
1000070ae:	movb	%r13b, (%rbx)
1000070b1:	jmp	0x1000070c5
1000070b3:	incq	%r14
1000070b6:	orq	$1, %r14
1000070ba:	movq	%r14, (%rbx)
1000070bd:	movq	%r13, 8(%rbx)
1000070c1:	movq	%rdi, 16(%rbx)
1000070c5:	addq	$8, %rsp
1000070c9:	popq	%rbx
1000070ca:	popq	%r12
1000070cc:	popq	%r13
1000070ce:	popq	%r14
1000070d0:	popq	%r15
1000070d2:	popq	%rbp
1000070d3:	retq
1000070d4:	callq	0x100012678 ## symbol stub for: __Znwm
1000070d9:	movq	%rax, %rdi
1000070dc:	testb	$1, %r12b
1000070e0:	je	0x1000070f8
1000070e2:	movq	(%rbx), %r15
1000070e5:	movq	%r15, %rax
1000070e8:	andq	$-2, %rax
1000070ec:	decq	%rax
1000070ef:	cmpq	%r14, %rax
1000070f2:	jae	0x100007048
1000070f8:	addq	$8, %rsp
1000070fc:	popq	%rbx
1000070fd:	popq	%r12
1000070ff:	popq	%r13
100007101:	popq	%r14
100007103:	popq	%r15
100007105:	popq	%rbp
100007106:	jmp	0x10001266c ## symbol stub for: __ZdlPv
10000710b:	movq	%rax, %rdi
10000710e:	callq	0x100012690 ## symbol stub for: ___cxa_begin_catch
100007113:	addq	$8, %rsp
100007117:	popq	%rbx
100007118:	popq	%r12
10000711a:	popq	%r13
10000711c:	popq	%r14
10000711e:	popq	%r15
100007120:	popq	%rbp
100007121:	jmp	0x100012696 ## symbol stub for: ___cxa_end_catch
100007126:	pushq	%rbp
100007127:	movq	%rsp, %rbp
10000712a:	pushq	%r14
10000712c:	pushq	%rbx
10000712d:	subq	$16, %rsp
100007131:	xorps	%xmm0, %xmm0
100007134:	movups	%xmm0, (%rdi)
100007137:	movq	$0, 16(%rdi)
10000713f:	movq	%rdi, -32(%rbp)
100007143:	movb	$0, -24(%rbp)
100007147:	testq	%rsi, %rsi
10000714a:	je	0x100007162
10000714c:	movq	%rsi, %rbx
10000714f:	movq	%rdi, %r14
100007152:	callq	0x100007180
100007157:	movq	%r14, %rdi
10000715a:	movq	%rbx, %rsi
10000715d:	callq	0x1000071bc
100007162:	addq	$16, %rsp
100007166:	popq	%rbx
100007167:	popq	%r14
100007169:	popq	%rbp
10000716a:	retq
10000716b:	movq	%rax, %rbx
10000716e:	leaq	-32(%rbp), %rdi
100007172:	callq	0x1000058a2
100007177:	movq	%rbx, %rdi
10000717a:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000717f:	nop
100007180:	pushq	%rbp
100007181:	movq	%rsp, %rbp
100007184:	pushq	%rbx
100007185:	pushq	%rax
100007186:	movabsq	$209622091746699451, %rax
100007190:	cmpq	%rax, %rsi
100007193:	jae	0x1000071b6
100007195:	movq	%rdi, %rbx
100007198:	callq	0x100007230
10000719d:	movq	%rax, (%rbx)
1000071a0:	movq	%rax, 8(%rbx)
1000071a4:	imulq	$88, %rdx, %rcx
1000071a8:	addq	%rax, %rcx
1000071ab:	movq	%rcx, 16(%rbx)
1000071af:	addq	$8, %rsp
1000071b3:	popq	%rbx
1000071b4:	popq	%rbp
1000071b5:	retq
1000071b6:	callq	0x100007220
1000071bb:	nop
1000071bc:	pushq	%rbp
1000071bd:	movq	%rsp, %rbp
1000071c0:	pushq	%r15
1000071c2:	pushq	%r14
1000071c4:	pushq	%r12
1000071c6:	pushq	%rbx
1000071c7:	movq	%rdi, %rbx
1000071ca:	movq	8(%rdi), %r14
1000071ce:	testq	%rsi, %rsi
1000071d1:	je	0x100007207
1000071d3:	imulq	$88, %rsi, %r12
1000071d7:	leaq	(%r14,%r12), %r15
1000071db:	movq	%r14, %rdi
1000071de:	callq	0x100007260
1000071e3:	xorps	%xmm0, %xmm0
1000071e6:	movups	%xmm0, 72(%r14)
1000071eb:	movups	%xmm0, 56(%r14)
1000071f0:	movups	%xmm0, 40(%r14)
1000071f5:	movups	%xmm0, 24(%r14)
1000071fa:	addq	$88, %r14
1000071fe:	addq	$-88, %r12
100007202:	jne	0x1000071db
100007204:	movq	%r15, %r14
100007207:	movq	%r14, 8(%rbx)
10000720b:	popq	%rbx
10000720c:	popq	%r12
10000720e:	popq	%r14
100007210:	popq	%r15
100007212:	popq	%rbp
100007213:	retq
100007214:	movq	%r14, 8(%rbx)
100007218:	movq	%rax, %rdi
10000721b:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100007220:	pushq	%rbp
100007221:	movq	%rsp, %rbp
100007224:	leaq	51259(%rip), %rdi ## literal pool for: "vector"
10000722b:	callq	0x100000bdc
100007230:	pushq	%rbp
100007231:	movq	%rsp, %rbp
100007234:	pushq	%rbx
100007235:	pushq	%rax
100007236:	movabsq	$209622091746699451, %rax
100007240:	cmpq	%rax, %rsi
100007243:	jae	0x10000725b
100007245:	movq	%rsi, %rbx
100007248:	imulq	$88, %rsi, %rdi
10000724c:	callq	0x100012678 ## symbol stub for: __Znwm
100007251:	movq	%rbx, %rdx
100007254:	addq	$8, %rsp
100007258:	popq	%rbx
100007259:	popq	%rbp
10000725a:	retq
10000725b:	callq	0x100005665
100007260:	pushq	%rbp
100007261:	movq	%rsp, %rbp
100007264:	pushq	%r14
100007266:	pushq	%rbx
100007267:	movq	%rdi, %rbx
10000726a:	callq	0x100012618 ## symbol stub for: __ZNSt3__16localeC1Ev
10000726f:	movq	56794(%rip), %rsi ## literal pool symbol address: __ZNSt3__15ctypeIcE2idE
100007276:	movq	%rbx, %rdi
100007279:	callq	0x100012534 ## symbol stub for: __ZNKSt3__16locale9use_facetERNS0_2idE
10000727e:	movq	%rax, 8(%rbx)
100007282:	movq	56799(%rip), %rsi ## literal pool symbol address: __ZNSt3__17collateIcE2idE
100007289:	movq	%rbx, %rdi
10000728c:	callq	0x100012534 ## symbol stub for: __ZNKSt3__16locale9use_facetERNS0_2idE
100007291:	movq	%rax, 16(%rbx)
100007295:	popq	%rbx
100007296:	popq	%r14
100007298:	popq	%rbp
100007299:	retq
10000729a:	movq	%rax, %r14
10000729d:	movq	%rbx, %rdi
1000072a0:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
1000072a5:	movq	%r14, %rdi
1000072a8:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
1000072ad:	nop
1000072ae:	pushq	%rbp
1000072af:	movq	%rsp, %rbp
1000072b2:	pushq	%r14
1000072b4:	pushq	%rbx
1000072b5:	movq	%rdx, %r14
1000072b8:	movq	%rdi, %rbx
1000072bb:	xorl	%edx, %edx
1000072bd:	callq	0x10000730c
1000072c2:	leaq	64(%rbx), %rdi
1000072c6:	testb	$1, (%r14)
1000072ca:	jne	0x1000072dd
1000072cc:	movq	16(%r14), %rax
1000072d0:	movq	%rax, 16(%rdi)
1000072d4:	movups	(%r14), %xmm0
1000072d8:	movups	%xmm0, (%rdi)
1000072db:	jmp	0x1000072ea
1000072dd:	movq	8(%r14), %rdx
1000072e1:	movq	16(%r14), %rsi
1000072e5:	callq	0x100006e08
1000072ea:	popq	%rbx
1000072eb:	popq	%r14
1000072ed:	popq	%rbp
1000072ee:	retq
1000072ef:	movq	%rax, %r14
1000072f2:	leaq	40(%rbx), %rdi
1000072f6:	callq	0x10000e492
1000072fb:	movq	%rbx, %rdi
1000072fe:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
100007303:	movq	%r14, %rdi
100007306:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000730b:	nop
10000730c:	pushq	%rbp
10000730d:	movq	%rsp, %rbp
100007310:	pushq	%r15
100007312:	pushq	%r14
100007314:	pushq	%rbx
100007315:	pushq	%rax
100007316:	movl	%edx, %r15d
100007319:	movq	%rsi, %r14
10000731c:	movq	%rdi, %rbx
10000731f:	callq	0x100007260
100007324:	movl	%r15d, 24(%rbx)
100007328:	xorps	%xmm0, %xmm0
10000732b:	movups	%xmm0, 28(%rbx)
10000732f:	movups	%xmm0, 44(%rbx)
100007333:	movl	$0, 60(%rbx)
10000733a:	movzbl	(%r14), %r15d
10000733e:	testb	$1, %r15b
100007342:	je	0x10000734e
100007344:	movq	8(%r14), %r15
100007348:	movq	16(%r14), %r14
10000734c:	jmp	0x100007354
10000734e:	incq	%r14
100007351:	shrl	%r15d
100007354:	addq	%r14, %r15
100007357:	movq	%rbx, %rdi
10000735a:	movq	%r14, %rsi
10000735d:	movq	%r15, %rdx
100007360:	callq	0x100007398
100007365:	cmpq	%r15, %rax
100007368:	jne	0x100007375
10000736a:	addq	$8, %rsp
10000736e:	popq	%rbx
10000736f:	popq	%r14
100007371:	popq	%r15
100007373:	popq	%rbp
100007374:	retq
100007375:	callq	0x1000074b4
10000737a:	ud2
10000737c:	movq	%rax, %r14
10000737f:	leaq	40(%rbx), %rdi
100007383:	callq	0x10000e492
100007388:	movq	%rbx, %rdi
10000738b:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
100007390:	movq	%r14, %rdi
100007393:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100007398:	pushq	%rbp
100007399:	movq	%rsp, %rbp
10000739c:	pushq	%r15
10000739e:	pushq	%r14
1000073a0:	pushq	%r12
1000073a2:	pushq	%rbx
1000073a3:	movq	%rdx, %rbx
1000073a6:	movq	%rsi, %r14
1000073a9:	movq	%rdi, %r15
1000073ac:	movl	$8, %edi
1000073b1:	callq	0x100012678 ## symbol stub for: __Znwm
1000073b6:	movq	%rax, %r12
1000073b9:	leaq	57240(%rip), %rax
1000073c0:	addq	$16, %rax
1000073c4:	movq	%rax, (%r12)
1000073c8:	movl	$16, %edi
1000073cd:	callq	0x100012678 ## symbol stub for: __Znwm
1000073d2:	leaq	40(%r15), %rdi
1000073d6:	movq	%r12, 8(%rax)
1000073da:	leaq	57375(%rip), %rcx
1000073e1:	addq	$16, %rcx
1000073e5:	movq	%rcx, (%rax)
1000073e8:	movq	%rax, %rsi
1000073eb:	callq	0x1000074fe
1000073f0:	movq	40(%r15), %rax
1000073f4:	movq	%rax, 56(%r15)
1000073f8:	movl	$496, %eax
1000073fd:	andl	24(%r15), %eax
100007401:	cmpl	$63, %eax
100007404:	jg	0x100007419
100007406:	testl	%eax, %eax
100007408:	je	0x100007484
10000740a:	cmpl	$16, %eax
10000740d:	je	0x100007458
10000740f:	cmpl	$32, %eax
100007412:	je	0x100007442
100007414:	jmp	0x10000749a
100007419:	cmpl	$64, %eax
10000741c:	je	0x100007442
10000741e:	cmpl	$128, %eax
100007423:	je	0x10000746e
100007425:	cmpl	$256, %eax
10000742a:	jne	0x10000749a
10000742c:	movq	%r15, %rdi
10000742f:	movq	%r14, %rsi
100007432:	movq	%rbx, %rdx
100007435:	popq	%rbx
100007436:	popq	%r12
100007438:	popq	%r14
10000743a:	popq	%r15
10000743c:	popq	%rbp
10000743d:	jmp	0x100007918
100007442:	movq	%r15, %rdi
100007445:	movq	%r14, %rsi
100007448:	movq	%rbx, %rdx
10000744b:	popq	%rbx
10000744c:	popq	%r12
10000744e:	popq	%r14
100007450:	popq	%r15
100007452:	popq	%rbp
100007453:	jmp	0x100007756
100007458:	movq	%r15, %rdi
10000745b:	movq	%r14, %rsi
10000745e:	movq	%rbx, %rdx
100007461:	popq	%rbx
100007462:	popq	%r12
100007464:	popq	%r14
100007466:	popq	%r15
100007468:	popq	%rbp
100007469:	jmp	0x100007652
10000746e:	movq	%r15, %rdi
100007471:	movq	%r14, %rsi
100007474:	movq	%rbx, %rdx
100007477:	popq	%rbx
100007478:	popq	%r12
10000747a:	popq	%r14
10000747c:	popq	%r15
10000747e:	popq	%rbp
10000747f:	jmp	0x1000077de
100007484:	movq	%r15, %rdi
100007487:	movq	%r14, %rsi
10000748a:	movq	%rbx, %rdx
10000748d:	popq	%rbx
10000748e:	popq	%r12
100007490:	popq	%r14
100007492:	popq	%r15
100007494:	popq	%rbp
100007495:	jmp	0x100007562
10000749a:	callq	0x100007a52
10000749f:	movq	%rax, %rbx
1000074a2:	movq	(%r12), %rax
1000074a6:	movq	%r12, %rdi
1000074a9:	callq	*8(%rax)
1000074ac:	movq	%rbx, %rdi
1000074af:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
1000074b4:	pushq	%rbp
1000074b5:	movq	%rsp, %rbp
1000074b8:	pushq	%r14
1000074ba:	pushq	%rbx
1000074bb:	movl	$24, %edi
1000074c0:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
1000074c5:	movq	%rax, %rbx
1000074c8:	movq	%rax, %rdi
1000074cb:	movl	$17, %esi
1000074d0:	callq	0x100012558 ## symbol stub for: __ZNSt3__111regex_errorC1ENS_15regex_constants10error_typeE
1000074d5:	movq	56220(%rip), %rsi ## literal pool symbol address: __ZTINSt3__111regex_errorE
1000074dc:	movq	56141(%rip), %rdx ## literal pool symbol address: __ZNSt3__111regex_errorD1Ev
1000074e3:	movq	%rbx, %rdi
1000074e6:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
1000074eb:	movq	%rax, %r14
1000074ee:	movq	%rbx, %rdi
1000074f1:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
1000074f6:	movq	%r14, %rdi
1000074f9:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
1000074fe:	pushq	%rbp
1000074ff:	movq	%rsp, %rbp
100007502:	pushq	%r15
100007504:	pushq	%r14
100007506:	pushq	%rbx
100007507:	subq	$24, %rsp
10000750b:	movq	%rdi, %r14
10000750e:	leaq	-48(%rbp), %r15
100007512:	movq	%r15, %rdi
100007515:	callq	0x100007ac4
10000751a:	movq	8(%r14), %rbx
10000751e:	movups	(%r14), %xmm0
100007522:	movaps	(%r15), %xmm1
100007526:	movaps	%xmm0, (%r15)
10000752a:	movups	%xmm1, (%r14)
10000752e:	testq	%rbx, %rbx
100007531:	je	0x100007556
100007533:	movq	$-1, %rax
10000753a:	lock
10000753b:	xaddq	%rax, 8(%rbx)
100007540:	testq	%rax, %rax
100007543:	jne	0x100007556
100007545:	movq	(%rbx), %rax
100007548:	movq	%rbx, %rdi
10000754b:	callq	*16(%rax)
10000754e:	movq	%rbx, %rdi
100007551:	callq	0x1000125dc ## symbol stub for: __ZNSt3__119__shared_weak_count14__release_weakEv
100007556:	addq	$24, %rsp
10000755a:	popq	%rbx
10000755b:	popq	%r14
10000755d:	popq	%r15
10000755f:	popq	%rbp
100007560:	retq
100007561:	nop
100007562:	pushq	%rbp
100007563:	movq	%rsp, %rbp
100007566:	pushq	%r15
100007568:	pushq	%r14
10000756a:	pushq	%r13
10000756c:	pushq	%r12
10000756e:	pushq	%rbx
10000756f:	subq	$24, %rsp
100007573:	movq	%rdx, %rbx
100007576:	movq	%rsi, %r13
100007579:	movq	%rdi, %r14
10000757c:	movq	56(%rdi), %rax
100007580:	movq	%rax, -56(%rbp)
100007584:	callq	0x100007c3c
100007589:	movq	%rax, %r15
10000758c:	cmpq	%r13, %rax
10000758f:	jne	0x1000075c5
100007591:	movl	$16, %edi
100007596:	callq	0x100012678 ## symbol stub for: __Znwm
10000759b:	movq	56(%r14), %rcx
10000759f:	movq	8(%rcx), %rdx
1000075a3:	movq	%rdx, 8(%rax)
1000075a7:	leaq	56914(%rip), %rdx
1000075ae:	addq	$16, %rdx
1000075b2:	movq	%rdx, (%rax)
1000075b5:	movq	%rax, 8(%rcx)
1000075b9:	movq	56(%r14), %rax
1000075bd:	movq	8(%rax), %rax
1000075c1:	movq	%rax, 56(%r14)
1000075c5:	cmpq	%rbx, %r15
1000075c8:	je	0x100007640
1000075ca:	leaq	56879(%rip), %rax
1000075d1:	addq	$16, %rax
1000075d5:	movq	%rax, -48(%rbp)
1000075d9:	cmpb	$124, (%r15)
1000075dd:	jne	0x100007640
1000075df:	movq	56(%r14), %r13
1000075e3:	movq	%r15, %r12
1000075e6:	incq	%r12
1000075e9:	movq	%r14, %rdi
1000075ec:	movq	%r12, %rsi
1000075ef:	movq	%rbx, %rdx
1000075f2:	callq	0x100007c3c
1000075f7:	movq	%rax, %r15
1000075fa:	cmpq	%r12, %rax
1000075fd:	jne	0x10000762c
1000075ff:	movl	$16, %edi
100007604:	callq	0x100012678 ## symbol stub for: __Znwm
100007609:	movq	56(%r14), %rcx
10000760d:	movq	8(%rcx), %rdx
100007611:	movq	%rdx, 8(%rax)
100007615:	movq	-48(%rbp), %rdx
100007619:	movq	%rdx, (%rax)
10000761c:	movq	%rax, 8(%rcx)
100007620:	movq	56(%r14), %rax
100007624:	movq	8(%rax), %rax
100007628:	movq	%rax, 56(%r14)
10000762c:	movq	%r14, %rdi
10000762f:	movq	-56(%rbp), %rsi
100007633:	movq	%r13, %rdx
100007636:	callq	0x100007c74
10000763b:	cmpq	%rbx, %r15
10000763e:	jne	0x1000075d9
100007640:	movq	%r15, %rax
100007643:	addq	$24, %rsp
100007647:	popq	%rbx
100007648:	popq	%r12
10000764a:	popq	%r13
10000764c:	popq	%r14
10000764e:	popq	%r15
100007650:	popq	%rbp
100007651:	retq
100007652:	pushq	%rbp
100007653:	movq	%rsp, %rbp
100007656:	pushq	%r15
100007658:	pushq	%r14
10000765a:	pushq	%r12
10000765c:	pushq	%rbx
10000765d:	movq	%rsi, %r15
100007660:	cmpq	%rdx, %rsi
100007663:	je	0x100007745
100007669:	movq	%rdx, %rbx
10000766c:	movq	%rdi, %r14
10000766f:	cmpb	$94, (%r15)
100007673:	jne	0x1000076bf
100007675:	movl	$24, %edi
10000767a:	callq	0x100012678 ## symbol stub for: __Znwm
10000767f:	movl	$1520, %ecx
100007684:	andl	24(%r14), %ecx
100007688:	leaq	56857(%rip), %rdx
10000768f:	addq	$16, %rdx
100007693:	cmpl	$1024, %ecx
100007699:	movq	56(%r14), %rcx
10000769d:	movq	8(%rcx), %rsi
1000076a1:	movq	%rsi, 8(%rax)
1000076a5:	movq	%rdx, (%rax)
1000076a8:	sete	16(%rax)
1000076ac:	movq	%rax, 8(%rcx)
1000076b0:	movq	56(%r14), %rax
1000076b4:	movq	8(%rax), %rax
1000076b8:	movq	%rax, 56(%r14)
1000076bc:	incq	%r15
1000076bf:	cmpq	%rbx, %r15
1000076c2:	je	0x10000773a
1000076c4:	movq	%r15, %r12
1000076c7:	movq	%r14, %rdi
1000076ca:	movq	%r15, %rsi
1000076cd:	movq	%rbx, %rdx
1000076d0:	callq	0x10000dc9c
1000076d5:	movq	%rax, %r15
1000076d8:	cmpq	%r12, %rax
1000076db:	jne	0x1000076c4
1000076dd:	cmpq	%rbx, %r12
1000076e0:	je	0x10000773d
1000076e2:	leaq	1(%r12), %r15
1000076e7:	cmpq	%rbx, %r15
1000076ea:	jne	0x10000773d
1000076ec:	cmpb	$36, (%r12)
1000076f1:	jne	0x10000773d
1000076f3:	movl	$24, %edi
1000076f8:	callq	0x100012678 ## symbol stub for: __Znwm
1000076fd:	movl	$1520, %ecx
100007702:	andl	24(%r14), %ecx
100007706:	leaq	56803(%rip), %rdx
10000770d:	addq	$16, %rdx
100007711:	cmpl	$1024, %ecx
100007717:	movq	56(%r14), %rcx
10000771b:	movq	8(%rcx), %rsi
10000771f:	movq	%rsi, 8(%rax)
100007723:	movq	%rdx, (%rax)
100007726:	sete	16(%rax)
10000772a:	movq	%rax, 8(%rcx)
10000772e:	movq	56(%r14), %rax
100007732:	movq	8(%rax), %rax
100007736:	movq	%rax, 56(%r14)
10000773a:	movq	%r15, %r12
10000773d:	movq	%r12, %r15
100007740:	cmpq	%rbx, %r12
100007743:	jne	0x100007751
100007745:	movq	%r15, %rax
100007748:	popq	%rbx
100007749:	popq	%r12
10000774b:	popq	%r14
10000774d:	popq	%r15
10000774f:	popq	%rbp
100007750:	retq
100007751:	callq	0x10000dc51
100007756:	pushq	%rbp
100007757:	movq	%rsp, %rbp
10000775a:	pushq	%r15
10000775c:	pushq	%r14
10000775e:	pushq	%r13
100007760:	pushq	%r12
100007762:	pushq	%rbx
100007763:	pushq	%rax
100007764:	movq	%rdx, %rbx
100007767:	movq	%rsi, %r15
10000776a:	movq	%rdi, %r14
10000776d:	movq	56(%rdi), %rax
100007771:	movq	%rax, -48(%rbp)
100007775:	callq	0x10000e170
10000777a:	cmpq	%r15, %rax
10000777d:	je	0x1000077d9
10000777f:	movq	%rax, %r12
100007782:	cmpq	%rbx, %rax
100007785:	je	0x1000077c4
100007787:	cmpb	$124, (%r12)
10000778c:	jne	0x1000077c4
10000778e:	movq	56(%r14), %r15
100007792:	incq	%r12
100007795:	movq	%r14, %rdi
100007798:	movq	%r12, %rsi
10000779b:	movq	%rbx, %rdx
10000779e:	callq	0x10000e170
1000077a3:	cmpq	%r12, %rax
1000077a6:	je	0x1000077d9
1000077a8:	movq	%rax, %r13
1000077ab:	movq	%r14, %rdi
1000077ae:	movq	-48(%rbp), %rsi
1000077b2:	movq	%r15, %rdx
1000077b5:	callq	0x100007c74
1000077ba:	movq	%r13, %r12
1000077bd:	cmpq	%rbx, %r13
1000077c0:	jne	0x100007787
1000077c2:	jmp	0x1000077c7
1000077c4:	movq	%r12, %r13
1000077c7:	movq	%r13, %rax
1000077ca:	addq	$8, %rsp
1000077ce:	popq	%rbx
1000077cf:	popq	%r12
1000077d1:	popq	%r13
1000077d3:	popq	%r14
1000077d5:	popq	%r15
1000077d7:	popq	%rbp
1000077d8:	retq
1000077d9:	callq	0x10000dc51
1000077de:	pushq	%rbp
1000077df:	movq	%rsp, %rbp
1000077e2:	pushq	%r15
1000077e4:	pushq	%r14
1000077e6:	pushq	%r13
1000077e8:	pushq	%r12
1000077ea:	pushq	%rbx
1000077eb:	subq	$24, %rsp
1000077ef:	movq	%rdx, %rbx
1000077f2:	movq	%rsi, %r15
1000077f5:	movq	%rdi, %r14
1000077f8:	movq	56(%rdi), %r12
1000077fc:	subq	%rsi, %rdx
1000077ff:	movq	%rsi, %rdi
100007802:	movl	$10, %esi
100007807:	callq	0x100012732 ## symbol stub for: _memchr
10000780c:	movq	%rax, %r13
10000780f:	testq	%rax, %rax
100007812:	cmoveq	%rbx, %r13
100007816:	cmpq	%r15, %r13
100007819:	movq	%r12, -56(%rbp)
10000781d:	je	0x10000782f
10000781f:	movq	%r14, %rdi
100007822:	movq	%r15, %rsi
100007825:	movq	%r13, %rdx
100007828:	callq	0x100007652
10000782d:	jmp	0x100007861
10000782f:	movl	$16, %edi
100007834:	callq	0x100012678 ## symbol stub for: __Znwm
100007839:	movq	8(%r12), %rcx
10000783e:	movq	%rcx, 8(%rax)
100007842:	leaq	56247(%rip), %rcx
100007849:	addq	$16, %rcx
10000784d:	movq	%rcx, (%rax)
100007850:	movq	%rax, 8(%r12)
100007855:	movq	56(%r14), %rax
100007859:	movq	8(%rax), %rax
10000785d:	movq	%rax, 56(%r14)
100007861:	xorl	%r12d, %r12d
100007864:	cmpq	%rbx, %r13
100007867:	setne	%r12b
10000786b:	addq	%r13, %r12
10000786e:	cmpq	%rbx, %r12
100007871:	je	0x100007906
100007877:	leaq	56194(%rip), %rax
10000787e:	addq	$16, %rax
100007882:	movq	%rax, -48(%rbp)
100007886:	movq	%rbx, %rdx
100007889:	subq	%r12, %rdx
10000788c:	movq	%r12, %rdi
10000788f:	movl	$10, %esi
100007894:	callq	0x100012732 ## symbol stub for: _memchr
100007899:	movq	%rax, %r13
10000789c:	testq	%rax, %rax
10000789f:	cmoveq	%rbx, %r13
1000078a3:	movq	56(%r14), %r15
1000078a7:	cmpq	%r12, %r13
1000078aa:	je	0x1000078bc
1000078ac:	movq	%r14, %rdi
1000078af:	movq	%r12, %rsi
1000078b2:	movq	%r13, %rdx
1000078b5:	callq	0x100007652
1000078ba:	jmp	0x1000078e5
1000078bc:	movl	$16, %edi
1000078c1:	callq	0x100012678 ## symbol stub for: __Znwm
1000078c6:	movq	8(%r15), %rcx
1000078ca:	movq	%rcx, 8(%rax)
1000078ce:	movq	-48(%rbp), %rcx
1000078d2:	movq	%rcx, (%rax)
1000078d5:	movq	%rax, 8(%r15)
1000078d9:	movq	56(%r14), %rax
1000078dd:	movq	8(%rax), %rax
1000078e1:	movq	%rax, 56(%r14)
1000078e5:	movq	%r14, %rdi
1000078e8:	movq	-56(%rbp), %rsi
1000078ec:	movq	%r15, %rdx
1000078ef:	callq	0x100007c74
1000078f4:	xorl	%r12d, %r12d
1000078f7:	cmpq	%rbx, %r13
1000078fa:	setne	%r12b
1000078fe:	addq	%r13, %r12
100007901:	cmpq	%rbx, %r12
100007904:	jne	0x100007886
100007906:	movq	%r12, %rax
100007909:	addq	$24, %rsp
10000790d:	popq	%rbx
10000790e:	popq	%r12
100007910:	popq	%r13
100007912:	popq	%r14
100007914:	popq	%r15
100007916:	popq	%rbp
100007917:	retq
100007918:	pushq	%rbp
100007919:	movq	%rsp, %rbp
10000791c:	pushq	%r15
10000791e:	pushq	%r14
100007920:	pushq	%r13
100007922:	pushq	%r12
100007924:	pushq	%rbx
100007925:	subq	$24, %rsp
100007929:	movq	%rdx, %rbx
10000792c:	movq	%rsi, %r15
10000792f:	movq	%rdi, %r14
100007932:	movq	56(%rdi), %r12
100007936:	subq	%rsi, %rdx
100007939:	movq	%rsi, %rdi
10000793c:	movl	$10, %esi
100007941:	callq	0x100012732 ## symbol stub for: _memchr
100007946:	movq	%rax, %r13
100007949:	testq	%rax, %rax
10000794c:	cmoveq	%rbx, %r13
100007950:	cmpq	%r15, %r13
100007953:	movq	%r12, -56(%rbp)
100007957:	je	0x100007969
100007959:	movq	%r14, %rdi
10000795c:	movq	%r15, %rsi
10000795f:	movq	%r13, %rdx
100007962:	callq	0x100007756
100007967:	jmp	0x10000799b
100007969:	movl	$16, %edi
10000796e:	callq	0x100012678 ## symbol stub for: __Znwm
100007973:	movq	8(%r12), %rcx
100007978:	movq	%rcx, 8(%rax)
10000797c:	leaq	55933(%rip), %rcx
100007983:	addq	$16, %rcx
100007987:	movq	%rcx, (%rax)
10000798a:	movq	%rax, 8(%r12)
10000798f:	movq	56(%r14), %rax
100007993:	movq	8(%rax), %rax
100007997:	movq	%rax, 56(%r14)
10000799b:	xorl	%r12d, %r12d
10000799e:	cmpq	%rbx, %r13
1000079a1:	setne	%r12b
1000079a5:	addq	%r13, %r12
1000079a8:	cmpq	%rbx, %r12
1000079ab:	je	0x100007a40
1000079b1:	leaq	55880(%rip), %rax
1000079b8:	addq	$16, %rax
1000079bc:	movq	%rax, -48(%rbp)
1000079c0:	movq	%rbx, %rdx
1000079c3:	subq	%r12, %rdx
1000079c6:	movq	%r12, %rdi
1000079c9:	movl	$10, %esi
1000079ce:	callq	0x100012732 ## symbol stub for: _memchr
1000079d3:	movq	%rax, %r13
1000079d6:	testq	%rax, %rax
1000079d9:	cmoveq	%rbx, %r13
1000079dd:	movq	56(%r14), %r15
1000079e1:	cmpq	%r12, %r13
1000079e4:	je	0x1000079f6
1000079e6:	movq	%r14, %rdi
1000079e9:	movq	%r12, %rsi
1000079ec:	movq	%r13, %rdx
1000079ef:	callq	0x100007756
1000079f4:	jmp	0x100007a1f
1000079f6:	movl	$16, %edi
1000079fb:	callq	0x100012678 ## symbol stub for: __Znwm
100007a00:	movq	8(%r15), %rcx
100007a04:	movq	%rcx, 8(%rax)
100007a08:	movq	-48(%rbp), %rcx
100007a0c:	movq	%rcx, (%rax)
100007a0f:	movq	%rax, 8(%r15)
100007a13:	movq	56(%r14), %rax
100007a17:	movq	8(%rax), %rax
100007a1b:	movq	%rax, 56(%r14)
100007a1f:	movq	%r14, %rdi
100007a22:	movq	-56(%rbp), %rsi
100007a26:	movq	%r15, %rdx
100007a29:	callq	0x100007c74
100007a2e:	xorl	%r12d, %r12d
100007a31:	cmpq	%rbx, %r13
100007a34:	setne	%r12b
100007a38:	addq	%r13, %r12
100007a3b:	cmpq	%rbx, %r12
100007a3e:	jne	0x1000079c0
100007a40:	movq	%r12, %rax
100007a43:	addq	$24, %rsp
100007a47:	popq	%rbx
100007a48:	popq	%r12
100007a4a:	popq	%r13
100007a4c:	popq	%r14
100007a4e:	popq	%r15
100007a50:	popq	%rbp
100007a51:	retq
100007a52:	pushq	%rbp
100007a53:	movq	%rsp, %rbp
100007a56:	pushq	%r14
100007a58:	pushq	%rbx
100007a59:	movl	$24, %edi
100007a5e:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
100007a63:	movq	%rax, %rbx
100007a66:	movq	%rax, %rdi
100007a69:	movl	$14, %esi
100007a6e:	callq	0x100012558 ## symbol stub for: __ZNSt3__111regex_errorC1ENS_15regex_constants10error_typeE
100007a73:	movq	54782(%rip), %rsi ## literal pool symbol address: __ZTINSt3__111regex_errorE
100007a7a:	movq	54703(%rip), %rdx ## literal pool symbol address: __ZNSt3__111regex_errorD1Ev
100007a81:	movq	%rbx, %rdi
100007a84:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
100007a89:	movq	%rax, %r14
100007a8c:	movq	%rbx, %rdi
100007a8f:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
100007a94:	movq	%r14, %rdi
100007a97:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100007a9c:	pushq	%rbp
100007a9d:	movq	%rsp, %rbp
100007aa0:	popq	%rbp
100007aa1:	retq
100007aa2:	pushq	%rbp
100007aa3:	movq	%rsp, %rbp
100007aa6:	popq	%rbp
100007aa7:	jmp	0x10001266c ## symbol stub for: __ZdlPv
100007aac:	pushq	%rbp
100007aad:	movq	%rsp, %rbp
100007ab0:	movl	$4294966296, (%rsi)
100007ab6:	popq	%rbp
100007ab7:	retq
100007ab8:	pushq	%rbp
100007ab9:	movq	%rsp, %rbp
100007abc:	popq	%rbp
100007abd:	retq
100007abe:	pushq	%rbp
100007abf:	movq	%rsp, %rbp
100007ac2:	popq	%rbp
100007ac3:	retq
100007ac4:	pushq	%rbp
100007ac5:	movq	%rsp, %rbp
100007ac8:	pushq	%r14
100007aca:	pushq	%rbx
100007acb:	movq	%rsi, %rbx
100007ace:	movq	%rdi, %r14
100007ad1:	movq	%rsi, (%rdi)
100007ad4:	movl	$32, %edi
100007ad9:	callq	0x100012678 ## symbol stub for: __Znwm
100007ade:	xorps	%xmm0, %xmm0
100007ae1:	movups	%xmm0, 8(%rax)
100007ae5:	leaq	55492(%rip), %rcx
100007aec:	addq	$16, %rcx
100007af0:	movq	%rcx, (%rax)
100007af3:	movq	%rbx, 24(%rax)
100007af7:	movq	%rax, 8(%r14)
100007afb:	popq	%rbx
100007afc:	popq	%r14
100007afe:	popq	%rbp
100007aff:	retq
100007b00:	movq	%rax, %r14
100007b03:	testq	%rbx, %rbx
100007b06:	je	0x100007b11
100007b08:	movq	(%rbx), %rax
100007b0b:	movq	%rbx, %rdi
100007b0e:	callq	*8(%rax)
100007b11:	movq	%r14, %rdi
100007b14:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100007b19:	nop
100007b1a:	pushq	%rbp
100007b1b:	movq	%rsp, %rbp
100007b1e:	popq	%rbp
100007b1f:	jmp	0x1000125e2 ## symbol stub for: __ZNSt3__119__shared_weak_countD2Ev
100007b24:	pushq	%rbp
100007b25:	movq	%rsp, %rbp
100007b28:	pushq	%rbx
100007b29:	pushq	%rax
100007b2a:	movq	%rdi, %rbx
100007b2d:	callq	0x1000125e2 ## symbol stub for: __ZNSt3__119__shared_weak_countD2Ev
100007b32:	movq	%rbx, %rdi
100007b35:	addq	$8, %rsp
100007b39:	popq	%rbx
100007b3a:	popq	%rbp
100007b3b:	jmp	0x10001266c ## symbol stub for: __ZdlPv
100007b40:	pushq	%rbp
100007b41:	movq	%rsp, %rbp
100007b44:	movq	24(%rdi), %rdi
100007b48:	testq	%rdi, %rdi
100007b4b:	je	0x100007b54
100007b4d:	movq	(%rdi), %rax
100007b50:	popq	%rbp
100007b51:	jmpq	*8(%rax)
100007b54:	popq	%rbp
100007b55:	retq
100007b56:	pushq	%rbp
100007b57:	movq	%rsp, %rbp
100007b5a:	movq	8(%rsi), %rcx
100007b5e:	xorl	%eax, %eax
100007b60:	cmpq	54649(%rip), %rcx ## literal pool symbol address: __ZTSNSt3__110shared_ptrINS_13__empty_stateIcEEE27__shared_ptr_default_deleteIS2_S2_EE
100007b67:	cmoveq	%rdi, %rax
100007b6b:	popq	%rbp
100007b6c:	retq
100007b6d:	nop
100007b6e:	pushq	%rbp
100007b6f:	movq	%rsp, %rbp
100007b72:	popq	%rbp
100007b73:	jmp	0x10001266c ## symbol stub for: __ZdlPv
100007b78:	pushq	%rbp
100007b79:	movq	%rsp, %rbp
100007b7c:	leaq	55541(%rip), %rax
100007b83:	addq	$16, %rax
100007b87:	movq	%rax, (%rdi)
100007b8a:	movq	8(%rdi), %rdi
100007b8e:	testq	%rdi, %rdi
100007b91:	je	0x100007b9a
100007b93:	movq	(%rdi), %rax
100007b96:	popq	%rbp
100007b97:	jmpq	*8(%rax)
100007b9a:	popq	%rbp
100007b9b:	retq
100007b9c:	pushq	%rbp
100007b9d:	movq	%rsp, %rbp
100007ba0:	pushq	%rbx
100007ba1:	pushq	%rax
100007ba2:	movq	%rdi, %rbx
100007ba5:	leaq	55500(%rip), %rax
100007bac:	addq	$16, %rax
100007bb0:	movq	%rax, (%rdi)
100007bb3:	movq	8(%rdi), %rdi
100007bb7:	testq	%rdi, %rdi
100007bba:	je	0x100007bc2
100007bbc:	movq	(%rdi), %rax
100007bbf:	callq	*8(%rax)
100007bc2:	movq	%rbx, %rdi
100007bc5:	addq	$8, %rsp
100007bc9:	popq	%rbx
100007bca:	popq	%rbp
100007bcb:	jmp	0x10001266c ## symbol stub for: __ZdlPv
100007bd0:	pushq	%rbp
100007bd1:	movq	%rsp, %rbp
100007bd4:	movl	$4294966302, (%rsi)
100007bda:	movq	8(%rdi), %rax
100007bde:	movq	%rax, 80(%rsi)
100007be2:	popq	%rbp
100007be3:	retq
100007be4:	pushq	%rbp
100007be5:	movq	%rsp, %rbp
100007be8:	leaq	55433(%rip), %rax
100007bef:	addq	$16, %rax
100007bf3:	movq	%rax, (%rdi)
100007bf6:	movq	8(%rdi), %rdi
100007bfa:	testq	%rdi, %rdi
100007bfd:	je	0x100007c06
100007bff:	movq	(%rdi), %rax
100007c02:	popq	%rbp
100007c03:	jmpq	*8(%rax)
100007c06:	popq	%rbp
100007c07:	retq
100007c08:	pushq	%rbp
100007c09:	movq	%rsp, %rbp
100007c0c:	pushq	%rbx
100007c0d:	pushq	%rax
100007c0e:	movq	%rdi, %rbx
100007c11:	leaq	55392(%rip), %rax
100007c18:	addq	$16, %rax
100007c1c:	movq	%rax, (%rdi)
100007c1f:	movq	8(%rdi), %rdi
100007c23:	testq	%rdi, %rdi
100007c26:	je	0x100007c2e
100007c28:	movq	(%rdi), %rax
100007c2b:	callq	*8(%rax)
100007c2e:	movq	%rbx, %rdi
100007c31:	addq	$8, %rsp
100007c35:	popq	%rbx
100007c36:	popq	%rbp
100007c37:	jmp	0x10001266c ## symbol stub for: __ZdlPv
100007c3c:	pushq	%rbp
100007c3d:	movq	%rsp, %rbp
100007c40:	pushq	%r15
100007c42:	pushq	%r14
100007c44:	pushq	%rbx
100007c45:	pushq	%rax
100007c46:	movq	%rdx, %rbx
100007c49:	movq	%rsi, %rax
100007c4c:	movq	%rdi, %r14
100007c4f:	movq	%rax, %r15
100007c52:	movq	%r14, %rdi
100007c55:	movq	%rax, %rsi
100007c58:	movq	%rbx, %rdx
100007c5b:	callq	0x100007d26
100007c60:	cmpq	%r15, %rax
100007c63:	jne	0x100007c4f
100007c65:	movq	%r15, %rax
100007c68:	addq	$8, %rsp
100007c6c:	popq	%rbx
100007c6d:	popq	%r14
100007c6f:	popq	%r15
100007c71:	popq	%rbp
100007c72:	retq
100007c73:	nop
100007c74:	pushq	%rbp
100007c75:	movq	%rsp, %rbp
100007c78:	pushq	%r15
100007c7a:	pushq	%r14
100007c7c:	pushq	%rbx
100007c7d:	pushq	%rax
100007c7e:	movq	%rdx, %rbx
100007c81:	movq	%rsi, %r15
100007c84:	movq	%rdi, %r14
100007c87:	movl	$24, %edi
100007c8c:	callq	0x100012678 ## symbol stub for: __Znwm
100007c91:	movq	8(%r15), %rcx
100007c95:	movq	8(%rbx), %rdx
100007c99:	movq	%rcx, 8(%rax)
100007c9d:	movq	%rdx, 16(%rax)
100007ca1:	leaq	56520(%rip), %rcx
100007ca8:	addq	$16, %rcx
100007cac:	movq	%rcx, (%rax)
100007caf:	movq	%rax, 8(%r15)
100007cb3:	xorl	%r15d, %r15d
100007cb6:	movq	%r15, 8(%rbx)
100007cba:	movl	$16, %edi
100007cbf:	callq	0x100012678 ## symbol stub for: __Znwm
100007cc4:	movq	56(%r14), %rcx
100007cc8:	movq	8(%rcx), %rcx
100007ccc:	movq	%rcx, 8(%rax)
100007cd0:	leaq	55081(%rip), %rcx
100007cd7:	addq	$16, %rcx
100007cdb:	movq	%rcx, (%rax)
100007cde:	movq	%rax, 8(%rbx)
100007ce2:	movq	56(%r14), %rax
100007ce6:	movq	%r15, 8(%rax)
100007cea:	movl	$16, %edi
100007cef:	callq	0x100012678 ## symbol stub for: __Znwm
100007cf4:	movq	8(%rbx), %rcx
100007cf8:	movq	%rcx, 8(%rax)
100007cfc:	leaq	56501(%rip), %rcx
100007d03:	addq	$16, %rcx
100007d07:	movq	%rcx, (%rax)
100007d0a:	movq	56(%r14), %rcx
100007d0e:	movq	%rax, 8(%rcx)
100007d12:	movq	8(%rbx), %rax
100007d16:	movq	%rax, 56(%r14)
100007d1a:	addq	$8, %rsp
100007d1e:	popq	%rbx
100007d1f:	popq	%r14
100007d21:	popq	%r15
100007d23:	popq	%rbp
100007d24:	retq
100007d25:	nop
100007d26:	pushq	%rbp
100007d27:	movq	%rsp, %rbp
100007d2a:	pushq	%r15
100007d2c:	pushq	%r14
100007d2e:	pushq	%r13
100007d30:	pushq	%r12
100007d32:	pushq	%rbx
100007d33:	pushq	%rax
100007d34:	movq	%rdx, %rbx
100007d37:	movq	%rsi, %r15
100007d3a:	movq	%rdi, %r14
100007d3d:	callq	0x100007da6
100007d42:	movq	%rax, %rcx
100007d45:	cmpq	%r15, %rax
100007d48:	je	0x100007d5c
100007d4a:	movq	%rcx, %rax
100007d4d:	addq	$8, %rsp
100007d51:	popq	%rbx
100007d52:	popq	%r12
100007d54:	popq	%r13
100007d56:	popq	%r14
100007d58:	popq	%r15
100007d5a:	popq	%rbp
100007d5b:	retq
100007d5c:	movq	56(%r14), %r12
100007d60:	movl	28(%r14), %r13d
100007d64:	movq	%r14, %rdi
100007d67:	movq	%r15, %rsi
100007d6a:	movq	%rbx, %rdx
100007d6d:	callq	0x100007fee
100007d72:	movq	%r15, %rcx
100007d75:	cmpq	%r15, %rax
100007d78:	je	0x100007d4a
100007d7a:	incl	%r13d
100007d7d:	movl	28(%r14), %r9d
100007d81:	incl	%r9d
100007d84:	movq	%r14, %rdi
100007d87:	movq	%rax, %rsi
100007d8a:	movq	%rbx, %rdx
100007d8d:	movq	%r12, %rcx
100007d90:	movl	%r13d, %r8d
100007d93:	addq	$8, %rsp
100007d97:	popq	%rbx
100007d98:	popq	%r12
100007d9a:	popq	%r13
100007d9c:	popq	%r14
100007d9e:	popq	%r15
100007da0:	popq	%rbp
100007da1:	jmp	0x100008184
100007da6:	pushq	%rbp
100007da7:	movq	%rsp, %rbp
100007daa:	pushq	%r15
100007dac:	pushq	%r14
100007dae:	pushq	%r12
100007db0:	pushq	%rbx
100007db1:	subq	$64, %rsp
100007db5:	movq	%rsi, %rbx
100007db8:	cmpq	%rdx, %rsi
100007dbb:	je	0x100007f01
100007dc1:	movq	%rdx, %r15
100007dc4:	movq	%rdi, %r14
100007dc7:	movzbl	(%rbx), %eax
100007dca:	cmpl	$91, %eax
100007dcd:	jg	0x100007e91
100007dd3:	cmpl	$36, %eax
100007dd6:	je	0x100007eb7
100007ddc:	cmpl	$40, %eax
100007ddf:	jne	0x100007f01
100007de5:	leaq	1(%rbx), %rax
100007de9:	cmpq	%r15, %rax
100007dec:	je	0x100007f01
100007df2:	cmpb	$63, (%rax)
100007df5:	jne	0x100007f01
100007dfb:	leaq	2(%rbx), %rax
100007dff:	cmpq	%r15, %rax
100007e02:	je	0x100007f01
100007e08:	movzbl	(%rax), %eax
100007e0b:	cmpl	$33, %eax
100007e0e:	je	0x100007f41
100007e14:	cmpl	$61, %eax
100007e17:	jne	0x100007f01
100007e1d:	leaq	-96(%rbp), %r12
100007e21:	movq	%r12, %rdi
100007e24:	callq	0x100007260
100007e29:	xorps	%xmm0, %xmm0
100007e2c:	movups	%xmm0, 40(%r12)
100007e32:	movups	%xmm0, 24(%r12)
100007e38:	movq	$0, 56(%r12)
100007e41:	movl	24(%r14), %eax
100007e45:	movl	%eax, 24(%r12)
100007e4a:	addq	$3, %rbx
100007e4e:	movq	%r12, %rdi
100007e51:	movq	%rbx, %rsi
100007e54:	movq	%r15, %rdx
100007e57:	callq	0x100007398
100007e5c:	movq	%rax, %rbx
100007e5f:	leaq	-96(%rbp), %rsi
100007e63:	movl	28(%rsi), %r12d
100007e67:	movl	28(%r14), %ecx
100007e6b:	movq	%r14, %rdi
100007e6e:	xorl	%edx, %edx
100007e70:	callq	0x10000851e
100007e75:	addl	%r12d, 28(%r14)
100007e79:	cmpq	%r15, %rbx
100007e7c:	je	0x100007e87
100007e7e:	cmpb	$41, (%rbx)
100007e81:	je	0x100007faa
100007e87:	callq	0x100008594
100007e8c:	jmp	0x100007fc9
100007e91:	cmpl	$92, %eax
100007e94:	je	0x100007f11
100007e96:	cmpl	$94, %eax
100007e99:	jne	0x100007f01
100007e9b:	movl	$24, %edi
100007ea0:	callq	0x100012678 ## symbol stub for: __Znwm
100007ea5:	movl	$1520, %ecx
100007eaa:	andl	24(%r14), %ecx
100007eae:	leaq	54771(%rip), %rdx
100007eb5:	jmp	0x100007ed1
100007eb7:	movl	$24, %edi
100007ebc:	callq	0x100012678 ## symbol stub for: __Znwm
100007ec1:	movl	$1520, %ecx
100007ec6:	andl	24(%r14), %ecx
100007eca:	leaq	54815(%rip), %rdx
100007ed1:	addq	$16, %rdx
100007ed5:	cmpl	$1024, %ecx
100007edb:	movq	56(%r14), %rcx
100007edf:	movq	8(%rcx), %rsi
100007ee3:	movq	%rsi, 8(%rax)
100007ee7:	movq	%rdx, (%rax)
100007eea:	sete	16(%rax)
100007eee:	movq	%rax, 8(%rcx)
100007ef2:	movq	56(%r14), %rax
100007ef6:	movq	8(%rax), %rax
100007efa:	movq	%rax, 56(%r14)
100007efe:	incq	%rbx
100007f01:	movq	%rbx, %rax
100007f04:	addq	$64, %rsp
100007f08:	popq	%rbx
100007f09:	popq	%r12
100007f0b:	popq	%r14
100007f0d:	popq	%r15
100007f0f:	popq	%rbp
100007f10:	retq
100007f11:	leaq	1(%rbx), %rax
100007f15:	cmpq	%r15, %rax
100007f18:	je	0x100007f01
100007f1a:	movzbl	(%rax), %eax
100007f1d:	cmpl	$66, %eax
100007f20:	je	0x100007f2e
100007f22:	cmpl	$98, %eax
100007f25:	jne	0x100007f01
100007f27:	movq	%r14, %rdi
100007f2a:	xorl	%esi, %esi
100007f2c:	jmp	0x100007f36
100007f2e:	movq	%r14, %rdi
100007f31:	movl	$1, %esi
100007f36:	callq	0x1000084ae
100007f3b:	addq	$2, %rbx
100007f3f:	jmp	0x100007f01
100007f41:	leaq	-96(%rbp), %r12
100007f45:	movq	%r12, %rdi
100007f48:	callq	0x100007260
100007f4d:	xorps	%xmm0, %xmm0
100007f50:	movups	%xmm0, 40(%r12)
100007f56:	movups	%xmm0, 24(%r12)
100007f5c:	movq	$0, 56(%r12)
100007f65:	movl	24(%r14), %eax
100007f69:	movl	%eax, 24(%r12)
100007f6e:	addq	$3, %rbx
100007f72:	movq	%r12, %rdi
100007f75:	movq	%rbx, %rsi
100007f78:	movq	%r15, %rdx
100007f7b:	callq	0x100007398
100007f80:	movq	%rax, %rbx
100007f83:	leaq	-96(%rbp), %rsi
100007f87:	movl	28(%rsi), %r12d
100007f8b:	movl	28(%r14), %ecx
100007f8f:	movq	%r14, %rdi
100007f92:	movl	$1, %edx
100007f97:	callq	0x10000851e
100007f9c:	addl	%r12d, 28(%r14)
100007fa0:	cmpq	%r15, %rbx
100007fa3:	je	0x100007fc4
100007fa5:	cmpb	$41, (%rbx)
100007fa8:	jne	0x100007fc4
100007faa:	incq	%rbx
100007fad:	leaq	-56(%rbp), %rdi
100007fb1:	callq	0x10000e492
100007fb6:	leaq	-96(%rbp), %rdi
100007fba:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
100007fbf:	jmp	0x100007f01
100007fc4:	callq	0x100008594
100007fc9:	ud2
100007fcb:	jmp	0x100007fd1
100007fcd:	jmp	0x100007fd1
100007fcf:	jmp	0x100007fd1
100007fd1:	movq	%rax, %rbx
100007fd4:	leaq	-56(%rbp), %rdi
100007fd8:	callq	0x10000e492
100007fdd:	leaq	-96(%rbp), %rdi
100007fe1:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
100007fe6:	movq	%rbx, %rdi
100007fe9:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100007fee:	pushq	%rbp
100007fef:	movq	%rsp, %rbp
100007ff2:	pushq	%r15
100007ff4:	pushq	%r14
100007ff6:	pushq	%r13
100007ff8:	pushq	%r12
100007ffa:	pushq	%rbx
100007ffb:	pushq	%rax
100007ffc:	movq	%rsi, %rbx
100007fff:	cmpq	%rdx, %rsi
100008002:	je	0x100008138
100008008:	movq	%rdx, %r15
10000800b:	movq	%rdi, %r14
10000800e:	movzbl	(%rbx), %eax
100008011:	cmpl	$62, %eax
100008014:	jg	0x100008061
100008016:	cmpl	$40, %eax
100008019:	je	0x1000080ad
10000801f:	cmpl	$46, %eax
100008022:	jne	0x10000814a
100008028:	movl	$16, %edi
10000802d:	callq	0x100012678 ## symbol stub for: __Znwm
100008032:	movq	56(%r14), %rcx
100008036:	movq	8(%rcx), %rdx
10000803a:	movq	%rdx, 8(%rax)
10000803e:	leaq	54659(%rip), %rdx
100008045:	addq	$16, %rdx
100008049:	movq	%rdx, (%rax)
10000804c:	movq	%rax, 8(%rcx)
100008050:	movq	56(%r14), %rax
100008054:	movq	8(%rax), %rax
100008058:	movq	%rax, 56(%r14)
10000805c:	jmp	0x100008135
100008061:	cmpl	$91, %eax
100008064:	jg	0x100008088
100008066:	jne	0x10000816e
10000806c:	movq	%r14, %rdi
10000806f:	movq	%rbx, %rsi
100008072:	movq	%r15, %rdx
100008075:	addq	$8, %rsp
100008079:	popq	%rbx
10000807a:	popq	%r12
10000807c:	popq	%r13
10000807e:	popq	%r14
100008080:	popq	%r15
100008082:	popq	%rbp
100008083:	jmp	0x100009a96
100008088:	cmpl	$92, %eax
10000808b:	jne	0x100008175
100008091:	movq	%r14, %rdi
100008094:	movq	%rbx, %rsi
100008097:	movq	%r15, %rdx
10000809a:	addq	$8, %rsp
10000809e:	popq	%rbx
10000809f:	popq	%r12
1000080a1:	popq	%r13
1000080a3:	popq	%r14
1000080a5:	popq	%r15
1000080a7:	popq	%rbp
1000080a8:	jmp	0x100009a1e
1000080ad:	leaq	1(%rbx), %r12
1000080b1:	cmpq	%r15, %r12
1000080b4:	je	0x10000817f
1000080ba:	leaq	2(%rbx), %rax
1000080be:	cmpq	%r15, %rax
1000080c1:	je	0x1000080fb
1000080c3:	cmpb	$63, (%r12)
1000080c8:	jne	0x1000080fb
1000080ca:	cmpb	$58, (%rax)
1000080cd:	jne	0x1000080fb
1000080cf:	incl	36(%r14)
1000080d3:	addq	$3, %rbx
1000080d7:	movq	%r14, %rdi
1000080da:	movq	%rbx, %rsi
1000080dd:	movq	%r15, %rdx
1000080e0:	callq	0x100007562
1000080e5:	cmpq	%r15, %rax
1000080e8:	je	0x10000817f
1000080ee:	movq	%rax, %rbx
1000080f1:	cmpb	$41, (%rax)
1000080f4:	je	0x100008131
1000080f6:	jmp	0x10000817f
1000080fb:	movq	%r14, %rdi
1000080fe:	callq	0x100009b7a
100008103:	movl	28(%r14), %r13d
100008107:	incl	36(%r14)
10000810b:	movq	%r14, %rdi
10000810e:	movq	%r12, %rsi
100008111:	movq	%r15, %rdx
100008114:	callq	0x100007562
100008119:	cmpq	%r15, %rax
10000811c:	je	0x10000817f
10000811e:	movq	%rax, %rbx
100008121:	cmpb	$41, (%rax)
100008124:	jne	0x10000817f
100008126:	movq	%r14, %rdi
100008129:	movl	%r13d, %esi
10000812c:	callq	0x100009bd0
100008131:	decl	36(%r14)
100008135:	incq	%rbx
100008138:	movq	%rbx, %rax
10000813b:	addq	$8, %rsp
10000813f:	popq	%rbx
100008140:	popq	%r12
100008142:	popq	%r13
100008144:	popq	%r14
100008146:	popq	%r15
100008148:	popq	%rbp
100008149:	retq
10000814a:	addl	$-42, %eax
10000814d:	cmpl	$2, %eax
100008150:	jb	0x10000817a
100008152:	movq	%r14, %rdi
100008155:	movq	%rbx, %rsi
100008158:	movq	%r15, %rdx
10000815b:	addq	$8, %rsp
10000815f:	popq	%rbx
100008160:	popq	%r12
100008162:	popq	%r13
100008164:	popq	%r14
100008166:	popq	%r15
100008168:	popq	%rbp
100008169:	jmp	0x100009c6a
10000816e:	cmpl	$63, %eax
100008171:	jne	0x100008152
100008173:	jmp	0x10000817a
100008175:	cmpl	$123, %eax
100008178:	jne	0x100008152
10000817a:	callq	0x100009c20
10000817f:	callq	0x100008594
100008184:	pushq	%rbp
100008185:	movq	%rsp, %rbp
100008188:	pushq	%r15
10000818a:	pushq	%r14
10000818c:	pushq	%r13
10000818e:	pushq	%r12
100008190:	pushq	%rbx
100008191:	subq	$40, %rsp
100008195:	movq	%rsi, %r12
100008198:	cmpq	%rdx, %rsi
10000819b:	je	0x100008336
1000081a1:	movq	%rdx, %r15
1000081a4:	movq	%rdi, %r14
1000081a7:	movl	24(%rdi), %r13d
1000081ab:	movzbl	(%r12), %eax
1000081b0:	cmpl	$62, %eax
1000081b3:	jg	0x10000820b
1000081b5:	cmpl	$42, %eax
1000081b8:	je	0x1000082b7
1000081be:	cmpl	$43, %eax
1000081c1:	jne	0x100008336
1000081c7:	leaq	1(%r12), %rbx
1000081cc:	testl	$496, %r13d
1000081d3:	setne	%al
1000081d6:	cmpq	%r15, %rbx
1000081d9:	sete	%dl
1000081dc:	orb	%al, %dl
1000081de:	jne	0x10000833e
1000081e4:	cmpb	$63, (%rbx)
1000081e7:	jne	0x10000833e
1000081ed:	addq	$2, %r12
1000081f1:	movl	%r8d, %r8d
1000081f4:	movl	%r9d, %r9d
1000081f7:	movl	$0, (%rsp)
1000081fe:	movl	$1, %esi
100008203:	movq	%r14, %rdi
100008206:	jmp	0x1000082ef
10000820b:	cmpl	$63, %eax
10000820e:	je	0x1000082f8
100008214:	cmpl	$123, %eax
100008217:	jne	0x100008336
10000821d:	movl	%r8d, -48(%rbp)
100008221:	movl	%r9d, -52(%rbp)
100008225:	movq	%rcx, -64(%rbp)
100008229:	incq	%r12
10000822c:	leaq	-44(%rbp), %rcx
100008230:	movq	%r14, %rdi
100008233:	movq	%r12, %rsi
100008236:	movq	%r15, %rdx
100008239:	callq	0x10000d786
10000823e:	cmpq	%r12, %rax
100008241:	je	0x1000084a4
100008247:	cmpq	%r15, %rax
10000824a:	je	0x1000084a9
100008250:	movzbl	(%rax), %edx
100008253:	cmpl	$44, %edx
100008256:	movq	-64(%rbp), %rcx
10000825a:	movl	-52(%rbp), %edi
10000825d:	movl	-48(%rbp), %r8d
100008261:	je	0x10000838f
100008267:	cmpl	$125, %edx
10000826a:	jne	0x1000084a4
100008270:	leaq	1(%rax), %rbx
100008274:	testl	$496, %r13d
10000827b:	setne	%sil
10000827f:	cmpq	%r15, %rbx
100008282:	sete	%dl
100008285:	orb	%sil, %dl
100008288:	jne	0x1000083e5
10000828e:	cmpb	$63, (%rbx)
100008291:	jne	0x1000083e5
100008297:	addq	$2, %rax
10000829b:	movslq	-44(%rbp), %rdx
10000829f:	movl	%r8d, %r8d
1000082a2:	movl	%edi, %r9d
1000082a5:	movl	$0, (%rsp)
1000082ac:	movq	%r14, %rdi
1000082af:	movq	%rax, %rbx
1000082b2:	jmp	0x1000083f9
1000082b7:	leaq	1(%r12), %rbx
1000082bc:	testl	$496, %r13d
1000082c3:	setne	%al
1000082c6:	cmpq	%r15, %rbx
1000082c9:	sete	%dl
1000082cc:	orb	%al, %dl
1000082ce:	jne	0x100008355
1000082d4:	cmpb	$63, (%rbx)
1000082d7:	jne	0x100008355
1000082d9:	addq	$2, %r12
1000082dd:	movl	%r8d, %r8d
1000082e0:	movl	%r9d, %r9d
1000082e3:	movl	$0, (%rsp)
1000082ea:	movq	%r14, %rdi
1000082ed:	xorl	%esi, %esi
1000082ef:	movq	$-1, %rdx
1000082f6:	jmp	0x100008331
1000082f8:	leaq	1(%r12), %rbx
1000082fd:	testl	$496, %r13d
100008304:	setne	%al
100008307:	cmpq	%r15, %rbx
10000830a:	sete	%dl
10000830d:	orb	%al, %dl
10000830f:	jne	0x100008373
100008311:	cmpb	$63, (%rbx)
100008314:	jne	0x100008373
100008316:	addq	$2, %r12
10000831a:	movl	%r8d, %r8d
10000831d:	movl	%r9d, %r9d
100008320:	movl	$0, (%rsp)
100008327:	movl	$1, %edx
10000832c:	movq	%r14, %rdi
10000832f:	xorl	%esi, %esi
100008331:	callq	0x10000d64c
100008336:	movq	%r12, %rbx
100008339:	jmp	0x10000847c
10000833e:	movl	%r8d, %r8d
100008341:	movl	%r9d, %r9d
100008344:	movl	$1, (%rsp)
10000834b:	movl	$1, %esi
100008350:	movq	%r14, %rdi
100008353:	jmp	0x100008367
100008355:	movl	%r8d, %r8d
100008358:	movl	%r9d, %r9d
10000835b:	movl	$1, (%rsp)
100008362:	movq	%r14, %rdi
100008365:	xorl	%esi, %esi
100008367:	movq	$-1, %rdx
10000836e:	jmp	0x100008477
100008373:	movl	%r8d, %r8d
100008376:	movl	%r9d, %r9d
100008379:	movl	$1, (%rsp)
100008380:	movl	$1, %edx
100008385:	movq	%r14, %rdi
100008388:	xorl	%esi, %esi
10000838a:	jmp	0x100008477
10000838f:	leaq	1(%rax), %rbx
100008393:	cmpq	%r15, %rbx
100008396:	je	0x1000084a4
10000839c:	cmpb	$125, (%rbx)
10000839f:	jne	0x1000083fe
1000083a1:	leaq	2(%rax), %rbx
1000083a5:	testl	$496, %r13d
1000083ac:	setne	%sil
1000083b0:	cmpq	%r15, %rbx
1000083b3:	sete	%dl
1000083b6:	orb	%sil, %dl
1000083b9:	jne	0x10000848e
1000083bf:	cmpb	$63, (%rbx)
1000083c2:	jne	0x10000848e
1000083c8:	addq	$3, %rax
1000083cc:	movq	%rax, %rbx
1000083cf:	movslq	-44(%rbp), %rsi
1000083d3:	movl	%r8d, %r8d
1000083d6:	movl	%edi, %r9d
1000083d9:	movl	$0, (%rsp)
1000083e0:	jmp	0x100008350
1000083e5:	movslq	-44(%rbp), %rdx
1000083e9:	movl	%r8d, %r8d
1000083ec:	movl	%edi, %r9d
1000083ef:	movl	$1, (%rsp)
1000083f6:	movq	%r14, %rdi
1000083f9:	movq	%rdx, %rsi
1000083fc:	jmp	0x100008477
1000083fe:	leaq	-56(%rbp), %rcx
100008402:	movl	$4294967295, (%rcx)
100008408:	movq	%r14, %rdi
10000840b:	movq	%rbx, %rsi
10000840e:	movq	%r15, %rdx
100008411:	callq	0x10000d786
100008416:	cmpq	%rbx, %rax
100008419:	je	0x1000084a9
10000841f:	cmpq	%r15, %rax
100008422:	je	0x1000084a9
100008428:	cmpb	$125, (%rax)
10000842b:	jne	0x1000084a9
10000842d:	movslq	-56(%rbp), %rdx
100008431:	movslq	-44(%rbp), %rsi
100008435:	cmpl	%esi, %edx
100008437:	movq	-64(%rbp), %rcx
10000843b:	jl	0x1000084a4
10000843d:	leaq	1(%rax), %rbx
100008441:	movb	$1, %r10b
100008444:	testl	$496, %r13d
10000844b:	jne	0x100008465
10000844d:	cmpq	%r15, %rbx
100008450:	je	0x100008465
100008452:	movq	%rax, %rdi
100008455:	addq	$2, %rdi
100008459:	cmpb	$63, 1(%rax)
10000845d:	setne	%r10b
100008461:	cmoveq	%rdi, %rbx
100008465:	movl	-48(%rbp), %r8d
100008469:	movl	-52(%rbp), %r9d
10000846d:	movzbl	%r10b, %eax
100008471:	movl	%eax, (%rsp)
100008474:	movq	%r14, %rdi
100008477:	callq	0x10000d64c
10000847c:	movq	%rbx, %rax
10000847f:	addq	$40, %rsp
100008483:	popq	%rbx
100008484:	popq	%r12
100008486:	popq	%r13
100008488:	popq	%r14
10000848a:	popq	%r15
10000848c:	popq	%rbp
10000848d:	retq
10000848e:	movslq	-44(%rbp), %rsi
100008492:	movl	%r8d, %r8d
100008495:	movl	%edi, %r9d
100008498:	movl	$1, (%rsp)
10000849f:	jmp	0x100008350
1000084a4:	callq	0x10000d803
1000084a9:	callq	0x10000d84d
1000084ae:	pushq	%rbp
1000084af:	movq	%rsp, %rbp
1000084b2:	pushq	%r15
1000084b4:	pushq	%r14
1000084b6:	pushq	%rbx
1000084b7:	pushq	%rax
1000084b8:	movl	%esi, %ebx
1000084ba:	movq	%rdi, %r14
1000084bd:	movl	$48, %edi
1000084c2:	callq	0x100012678 ## symbol stub for: __Znwm
1000084c7:	movq	%rax, %r15
1000084ca:	movq	56(%r14), %rax
1000084ce:	movq	8(%rax), %rax
1000084d2:	movq	%rax, 8(%r15)
1000084d6:	leaq	53339(%rip), %rax
1000084dd:	addq	$16, %rax
1000084e1:	movq	%rax, (%r15)
1000084e4:	leaq	16(%r15), %rdi
1000084e8:	movq	%r14, %rsi
1000084eb:	callq	0x100012612 ## symbol stub for: __ZNSt3__16localeC1ERKS0_
1000084f0:	movups	8(%r14), %xmm0
1000084f5:	movups	%xmm0, 24(%r15)
1000084fa:	movb	%bl, 40(%r15)
1000084fe:	movq	56(%r14), %rax
100008502:	movq	%r15, 8(%rax)
100008506:	movq	56(%r14), %rax
10000850a:	movq	8(%rax), %rax
10000850e:	movq	%rax, 56(%r14)
100008512:	addq	$8, %rsp
100008516:	popq	%rbx
100008517:	popq	%r14
100008519:	popq	%r15
10000851b:	popq	%rbp
10000851c:	retq
10000851d:	nop
10000851e:	pushq	%rbp
10000851f:	movq	%rsp, %rbp
100008522:	pushq	%r15
100008524:	pushq	%r14
100008526:	pushq	%r13
100008528:	pushq	%r12
10000852a:	pushq	%rbx
10000852b:	pushq	%rax
10000852c:	movl	%ecx, %r15d
10000852f:	movl	%edx, %r12d
100008532:	movq	%rsi, %r13
100008535:	movq	%rdi, %rbx
100008538:	movl	$88, %edi
10000853d:	callq	0x100012678 ## symbol stub for: __Znwm
100008542:	movq	%rax, %r14
100008545:	movq	56(%rbx), %rax
100008549:	movq	8(%rax), %rcx
10000854d:	movq	%r14, %rdi
100008550:	movq	%r13, %rsi
100008553:	movl	%r12d, %edx
100008556:	movl	%r15d, %r8d
100008559:	callq	0x100008894
10000855e:	movq	56(%rbx), %rax
100008562:	movq	%r14, 8(%rax)
100008566:	movq	56(%rbx), %rax
10000856a:	movq	8(%rax), %rax
10000856e:	movq	%rax, 56(%rbx)
100008572:	addq	$8, %rsp
100008576:	popq	%rbx
100008577:	popq	%r12
100008579:	popq	%r13
10000857b:	popq	%r14
10000857d:	popq	%r15
10000857f:	popq	%rbp
100008580:	retq
100008581:	movq	%rax, %rbx
100008584:	movq	%r14, %rdi
100008587:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000858c:	movq	%rbx, %rdi
10000858f:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100008594:	pushq	%rbp
100008595:	movq	%rsp, %rbp
100008598:	pushq	%r14
10000859a:	pushq	%rbx
10000859b:	movl	$24, %edi
1000085a0:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
1000085a5:	movq	%rax, %rbx
1000085a8:	movq	%rax, %rdi
1000085ab:	movl	$6, %esi
1000085b0:	callq	0x100012558 ## symbol stub for: __ZNSt3__111regex_errorC1ENS_15regex_constants10error_typeE
1000085b5:	movq	51900(%rip), %rsi ## literal pool symbol address: __ZTINSt3__111regex_errorE
1000085bc:	movq	51821(%rip), %rdx ## literal pool symbol address: __ZNSt3__111regex_errorD1Ev
1000085c3:	movq	%rbx, %rdi
1000085c6:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
1000085cb:	movq	%rax, %r14
1000085ce:	movq	%rbx, %rdi
1000085d1:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
1000085d6:	movq	%r14, %rdi
1000085d9:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
1000085de:	pushq	%rbp
1000085df:	movq	%rsp, %rbp
1000085e2:	leaq	52879(%rip), %rax
1000085e9:	addq	$16, %rax
1000085ed:	movq	%rax, (%rdi)
1000085f0:	movq	8(%rdi), %rdi
1000085f4:	testq	%rdi, %rdi
1000085f7:	je	0x100008600
1000085f9:	movq	(%rdi), %rax
1000085fc:	popq	%rbp
1000085fd:	jmpq	*8(%rax)
100008600:	popq	%rbp
100008601:	retq
100008602:	pushq	%rbp
100008603:	movq	%rsp, %rbp
100008606:	pushq	%rbx
100008607:	pushq	%rax
100008608:	movq	%rdi, %rbx
10000860b:	leaq	52838(%rip), %rax
100008612:	addq	$16, %rax
100008616:	movq	%rax, (%rdi)
100008619:	movq	8(%rdi), %rdi
10000861d:	testq	%rdi, %rdi
100008620:	je	0x100008628
100008622:	movq	(%rdi), %rax
100008625:	callq	*8(%rax)
100008628:	movq	%rbx, %rdi
10000862b:	addq	$8, %rsp
10000862f:	popq	%rbx
100008630:	popq	%rbp
100008631:	jmp	0x10001266c ## symbol stub for: __ZdlPv
100008636:	pushq	%rbp
100008637:	movq	%rsp, %rbp
10000863a:	cmpb	$1, 92(%rsi)
10000863e:	jne	0x100008652
100008640:	movq	16(%rsi), %rax
100008644:	cmpq	8(%rsi), %rax
100008648:	jne	0x100008676
10000864a:	testb	$1, 88(%rsi)
10000864e:	je	0x10000866a
100008650:	jmp	0x100008676
100008652:	cmpb	$1, 16(%rdi)
100008656:	jne	0x100008676
100008658:	movq	16(%rsi), %rax
10000865c:	movzbl	-1(%rax), %eax
100008660:	cmpl	$13, %eax
100008663:	je	0x10000866a
100008665:	cmpl	$10, %eax
100008668:	jne	0x100008676
10000866a:	movl	$4294966302, (%rsi)
100008670:	movq	8(%rdi), %rax
100008674:	jmp	0x10000867e
100008676:	movl	$4294966303, (%rsi)
10000867c:	xorl	%eax, %eax
10000867e:	movq	%rax, 80(%rsi)
100008682:	popq	%rbp
100008683:	retq
100008684:	pushq	%rbp
100008685:	movq	%rsp, %rbp
100008688:	leaq	52713(%rip), %rax
10000868f:	addq	$16, %rax
100008693:	movq	%rax, (%rdi)
100008696:	movq	8(%rdi), %rdi
10000869a:	testq	%rdi, %rdi
10000869d:	je	0x1000086a6
10000869f:	movq	(%rdi), %rax
1000086a2:	popq	%rbp
1000086a3:	jmpq	*8(%rax)
1000086a6:	popq	%rbp
1000086a7:	retq
1000086a8:	pushq	%rbp
1000086a9:	movq	%rsp, %rbp
1000086ac:	pushq	%rbx
1000086ad:	pushq	%rax
1000086ae:	movq	%rdi, %rbx
1000086b1:	leaq	52672(%rip), %rax
1000086b8:	addq	$16, %rax
1000086bc:	movq	%rax, (%rdi)
1000086bf:	movq	8(%rdi), %rdi
1000086c3:	testq	%rdi, %rdi
1000086c6:	je	0x1000086ce
1000086c8:	movq	(%rdi), %rax
1000086cb:	callq	*8(%rax)
1000086ce:	movq	%rbx, %rdi
1000086d1:	addq	$8, %rsp
1000086d5:	popq	%rbx
1000086d6:	popq	%rbp
1000086d7:	jmp	0x10001266c ## symbol stub for: __ZdlPv
1000086dc:	movq	16(%rsi), %rax
1000086e0:	cmpq	24(%rsi), %rax
1000086e4:	jne	0x1000086f8
1000086e6:	testb	$2, 88(%rsi)
1000086ea:	jne	0x1000086f8
1000086ec:	movl	$4294966302, (%rsi)
1000086f2:	movq	8(%rdi), %rax
1000086f6:	jmp	0x100008724
1000086f8:	pushq	%rbp
1000086f9:	movq	%rsp, %rbp
1000086fc:	cmpb	$1, 16(%rdi)
100008700:	jne	0x10000871b
100008702:	movzbl	(%rax), %eax
100008705:	cmpl	$13, %eax
100008708:	je	0x10000870f
10000870a:	cmpl	$10, %eax
10000870d:	jne	0x10000871b
10000870f:	movl	$4294966302, (%rsi)
100008715:	movq	8(%rdi), %rax
100008719:	jmp	0x100008723
10000871b:	movl	$4294966303, (%rsi)
100008721:	xorl	%eax, %eax
100008723:	popq	%rbp
100008724:	movq	%rax, 80(%rsi)
100008728:	retq
100008729:	nop
10000872a:	pushq	%rbp
10000872b:	movq	%rsp, %rbp
10000872e:	pushq	%rbx
10000872f:	pushq	%rax
100008730:	movq	%rdi, %rbx
100008733:	leaq	52734(%rip), %rax
10000873a:	addq	$16, %rax
10000873e:	movq	%rax, (%rdi)
100008741:	addq	$16, %rdi
100008745:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
10000874a:	leaq	52519(%rip), %rax
100008751:	addq	$16, %rax
100008755:	movq	%rax, (%rbx)
100008758:	movq	8(%rbx), %rdi
10000875c:	testq	%rdi, %rdi
10000875f:	je	0x10000876d
100008761:	movq	(%rdi), %rax
100008764:	addq	$8, %rsp
100008768:	popq	%rbx
100008769:	popq	%rbp
10000876a:	jmpq	*8(%rax)
10000876d:	addq	$8, %rsp
100008771:	popq	%rbx
100008772:	popq	%rbp
100008773:	retq
100008774:	pushq	%rbp
100008775:	movq	%rsp, %rbp
100008778:	pushq	%rbx
100008779:	pushq	%rax
10000877a:	movq	%rdi, %rbx
10000877d:	leaq	52660(%rip), %rax
100008784:	addq	$16, %rax
100008788:	movq	%rax, (%rdi)
10000878b:	addq	$16, %rdi
10000878f:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
100008794:	leaq	52445(%rip), %rax
10000879b:	addq	$16, %rax
10000879f:	movq	%rax, (%rbx)
1000087a2:	movq	8(%rbx), %rdi
1000087a6:	testq	%rdi, %rdi
1000087a9:	je	0x1000087b1
1000087ab:	movq	(%rdi), %rax
1000087ae:	callq	*8(%rax)
1000087b1:	movq	%rbx, %rdi
1000087b4:	addq	$8, %rsp
1000087b8:	popq	%rbx
1000087b9:	popq	%rbp
1000087ba:	jmp	0x10001266c ## symbol stub for: __ZdlPv
1000087bf:	nop
1000087c0:	pushq	%rbp
1000087c1:	movq	%rsp, %rbp
1000087c4:	movq	8(%rsi), %rcx
1000087c8:	movq	24(%rsi), %rdx
1000087cc:	cmpq	%rdx, %rcx
1000087cf:	je	0x100008873
1000087d5:	movq	16(%rsi), %rax
1000087d9:	cmpq	%rdx, %rax
1000087dc:	je	0x10000884e
1000087de:	cmpq	%rcx, %rax
1000087e1:	jne	0x1000087f8
1000087e3:	movl	88(%rsi), %ecx
1000087e6:	testb	%cl, %cl
1000087e8:	js	0x1000087f8
1000087ea:	testb	$4, %cl
1000087ed:	jne	0x100008873
1000087f3:	movzbl	(%rax), %ecx
1000087f6:	jmp	0x100008858
1000087f8:	movzbl	-1(%rax), %r8d
1000087fd:	movzbl	(%rax), %ecx
100008800:	movl	$1, %eax
100008805:	movl	$1, %edx
10000880a:	cmpq	$95, %r8
10000880e:	je	0x10000882c
100008810:	testb	%r8b, %r8b
100008813:	js	0x10000882a
100008815:	movq	24(%rdi), %rdx
100008819:	movq	16(%rdx), %rdx
10000881d:	testb	$5, 1(%rdx,%r8,4)
100008823:	movl	$1, %edx
100008828:	jne	0x10000882c
10000882a:	xorl	%edx, %edx
10000882c:	cmpl	$95, %ecx
10000882f:	je	0x100008847
100008831:	testb	%cl, %cl
100008833:	js	0x100008845
100008835:	movq	24(%rdi), %r8
100008839:	movq	16(%r8), %r8
10000883d:	testb	$5, 1(%r8,%rcx,4)
100008843:	jne	0x100008847
100008845:	xorl	%eax, %eax
100008847:	cmpl	%eax, %edx
100008849:	setne	%al
10000884c:	jmp	0x100008875
10000884e:	testb	$8, 88(%rsi)
100008852:	jne	0x100008873
100008854:	movzbl	-1(%rax), %ecx
100008858:	movb	$1, %al
10000885a:	cmpq	$95, %rcx
10000885e:	je	0x100008875
100008860:	testb	%cl, %cl
100008862:	js	0x100008873
100008864:	movq	24(%rdi), %rdx
100008868:	movq	16(%rdx), %rdx
10000886c:	testb	$5, 1(%rdx,%rcx,4)
100008871:	jne	0x100008875
100008873:	xorl	%eax, %eax
100008875:	cmpb	%al, 40(%rdi)
100008878:	jne	0x100008883
10000887a:	movl	$4294966303, %ecx
10000887f:	xorl	%eax, %eax
100008881:	jmp	0x10000888c
100008883:	movq	8(%rdi), %rax
100008887:	movl	$4294966302, %ecx
10000888c:	movl	%ecx, (%rsi)
10000888e:	movq	%rax, 80(%rsi)
100008892:	popq	%rbp
100008893:	retq
100008894:	pushq	%rbp
100008895:	movq	%rsp, %rbp
100008898:	pushq	%r15
10000889a:	pushq	%r14
10000889c:	pushq	%r12
10000889e:	pushq	%rbx
10000889f:	movl	%r8d, %ebx
1000088a2:	movl	%edx, %r14d
1000088a5:	movq	%rsi, %r12
1000088a8:	movq	%rdi, %r15
1000088ab:	movq	%rcx, 8(%rdi)
1000088af:	leaq	52426(%rip), %rax
1000088b6:	addq	$16, %rax
1000088ba:	movq	%rax, (%rdi)
1000088bd:	addq	$16, %rdi
1000088c1:	callq	0x100012612 ## symbol stub for: __ZNSt3__16localeC1ERKS0_
1000088c6:	movups	8(%r12), %xmm0
1000088cc:	movups	%xmm0, 24(%r15)
1000088d1:	movups	24(%r12), %xmm0
1000088d7:	movups	%xmm0, 40(%r15)
1000088dc:	movq	48(%r12), %rax
1000088e1:	movups	40(%r12), %xmm0
1000088e7:	movups	%xmm0, 56(%r15)
1000088ec:	testq	%rax, %rax
1000088ef:	je	0x1000088f6
1000088f1:	lock
1000088f2:	incq	8(%rax)
1000088f6:	movq	56(%r12), %rax
1000088fb:	movq	%rax, 72(%r15)
1000088ff:	movl	%ebx, 80(%r15)
100008903:	movb	%r14b, 84(%r15)
100008907:	popq	%rbx
100008908:	popq	%r12
10000890a:	popq	%r14
10000890c:	popq	%r15
10000890e:	popq	%rbp
10000890f:	retq
100008910:	pushq	%rbp
100008911:	movq	%rsp, %rbp
100008914:	pushq	%r14
100008916:	pushq	%rbx
100008917:	movq	%rdi, %rbx
10000891a:	leaq	52319(%rip), %rax
100008921:	addq	$16, %rax
100008925:	movq	%rax, (%rdi)
100008928:	leaq	16(%rdi), %r14
10000892c:	addq	$56, %rdi
100008930:	callq	0x10000e492
100008935:	movq	%r14, %rdi
100008938:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
10000893d:	leaq	52020(%rip), %rax
100008944:	addq	$16, %rax
100008948:	movq	%rax, (%rbx)
10000894b:	movq	8(%rbx), %rdi
10000894f:	testq	%rdi, %rdi
100008952:	je	0x10000895e
100008954:	movq	(%rdi), %rax
100008957:	popq	%rbx
100008958:	popq	%r14
10000895a:	popq	%rbp
10000895b:	jmpq	*8(%rax)
10000895e:	popq	%rbx
10000895f:	popq	%r14
100008961:	popq	%rbp
100008962:	retq
100008963:	nop
100008964:	pushq	%rbp
100008965:	movq	%rsp, %rbp
100008968:	pushq	%r14
10000896a:	pushq	%rbx
10000896b:	movq	%rdi, %rbx
10000896e:	leaq	52235(%rip), %rax
100008975:	addq	$16, %rax
100008979:	movq	%rax, (%rdi)
10000897c:	leaq	16(%rdi), %r14
100008980:	addq	$56, %rdi
100008984:	callq	0x10000e492
100008989:	movq	%r14, %rdi
10000898c:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
100008991:	leaq	51936(%rip), %rax
100008998:	addq	$16, %rax
10000899c:	movq	%rax, (%rbx)
10000899f:	movq	8(%rbx), %rdi
1000089a3:	testq	%rdi, %rdi
1000089a6:	je	0x1000089ae
1000089a8:	movq	(%rdi), %rax
1000089ab:	callq	*8(%rax)
1000089ae:	movq	%rbx, %rdi
1000089b1:	popq	%rbx
1000089b2:	popq	%r14
1000089b4:	popq	%rbp
1000089b5:	jmp	0x10001266c ## symbol stub for: __ZdlPv
1000089ba:	pushq	%rbp
1000089bb:	movq	%rsp, %rbp
1000089be:	pushq	%r15
1000089c0:	pushq	%r14
1000089c2:	pushq	%rbx
1000089c3:	subq	$120, %rsp
1000089c7:	movq	%rsi, %rbx
1000089ca:	movq	%rdi, %r14
1000089cd:	xorps	%xmm0, %xmm0
1000089d0:	leaq	-120(%rbp), %rdx
1000089d4:	movaps	%xmm0, 24(%rdx)
1000089d8:	xorl	%eax, %eax
1000089da:	movb	%al, 40(%rdx)
1000089dd:	movups	%xmm0, 48(%rdx)
1000089e1:	movb	%al, 64(%rdx)
1000089e4:	movb	%al, 72(%rdx)
1000089e7:	movq	%rax, 80(%rdx)
1000089eb:	movaps	%xmm0, -24(%rdx)
1000089ef:	movq	%rax, -8(%rdx)
1000089f3:	movl	44(%rdi), %esi
1000089f6:	incl	%esi
1000089f8:	movq	16(%rbx), %r15
1000089fc:	movq	24(%rbx), %rcx
100008a00:	movq	%rcx, (%rdx)
100008a03:	movq	%rcx, 8(%rdx)
100008a07:	movb	%al, 16(%rdx)
100008a0a:	leaq	-144(%rbp), %rdi
100008a11:	callq	0x100008f80
100008a16:	leaq	16(%r14), %rdi
100008a1a:	leaq	-144(%rbp), %rcx
100008a21:	movq	%r15, 48(%rcx)
100008a25:	movq	%r15, 56(%rcx)
100008a29:	movb	$0, 64(%rcx)
100008a2d:	movups	24(%rcx), %xmm0
100008a31:	movups	%xmm0, 72(%rcx)
100008a35:	movb	40(%rcx), %al
100008a38:	movb	%al, 88(%rcx)
100008a3b:	movq	%r15, 104(%rcx)
100008a3f:	movb	$1, 96(%rcx)
100008a43:	movq	16(%rbx), %rsi
100008a47:	movl	$4031, %r8d
100008a4d:	andl	88(%rbx), %r8d
100008a51:	movq	24(%rbx), %rdx
100008a55:	orl	$64, %r8d
100008a59:	cmpq	8(%rbx), %rsi
100008a5d:	sete	%al
100008a60:	andb	92(%rbx), %al
100008a63:	movzbl	%al, %r9d
100008a67:	callq	0x100008ba0
100008a6c:	cmpb	%al, 84(%r14)
100008a70:	jne	0x100008a89
100008a72:	movl	$4294966303, (%rbx)
100008a78:	movq	$0, 80(%rbx)
100008a80:	movq	-144(%rbp), %rdi
100008a87:	jmp	0x100008b00
100008a89:	movl	$4294966302, (%rbx)
100008a8f:	movq	8(%r14), %rax
100008a93:	movq	%rax, 80(%rbx)
100008a97:	movq	-144(%rbp), %rdi
100008a9e:	movq	-136(%rbp), %rcx
100008aa5:	subq	%rdi, %rcx
100008aa8:	sarq	$3, %rcx
100008aac:	movabsq	$-6148914691236517205, %rax
100008ab6:	imulq	%rcx, %rax
100008aba:	cmpq	$2, %rax
100008abe:	jb	0x100008b00
100008ac0:	movl	80(%r14), %ecx
100008ac4:	movq	32(%rbx), %rdx
100008ac8:	movl	$1, %r8d
100008ace:	movl	$2, %esi
100008ad3:	leaq	(%r8,%r8,2), %r8
100008ad7:	movl	%ecx, %r9d
100008ada:	leaq	(%r9,%r9,2), %r9
100008ade:	movups	(%rdi,%r8,8), %xmm0
100008ae3:	movups	%xmm0, (%rdx,%r9,8)
100008ae8:	movb	16(%rdi,%r8,8), %r8b
100008aed:	movb	%r8b, 16(%rdx,%r9,8)
100008af2:	movl	%esi, %r8d
100008af5:	incl	%ecx
100008af7:	incl	%esi
100008af9:	cmpq	%r8, %rax
100008afc:	ja	0x100008ad3
100008afe:	jmp	0x100008b05
100008b00:	testq	%rdi, %rdi
100008b03:	je	0x100008b11
100008b05:	movq	%rdi, -136(%rbp)
100008b0c:	callq	0x10001266c ## symbol stub for: __ZdlPv
100008b11:	addq	$120, %rsp
100008b15:	popq	%rbx
100008b16:	popq	%r14
100008b18:	popq	%r15
100008b1a:	popq	%rbp
100008b1b:	retq
100008b1c:	jmp	0x100008b1e
100008b1e:	movq	%rax, %rbx
100008b21:	movq	-144(%rbp), %rdi
100008b28:	testq	%rdi, %rdi
100008b2b:	je	0x100008b39
100008b2d:	movq	%rdi, -136(%rbp)
100008b34:	callq	0x10001266c ## symbol stub for: __ZdlPv
100008b39:	movq	%rbx, %rdi
100008b3c:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100008b41:	nop
100008b42:	pushq	%rbp
100008b43:	movq	%rsp, %rbp
100008b46:	pushq	%r15
100008b48:	pushq	%r14
100008b4a:	pushq	%r12
100008b4c:	pushq	%rbx
100008b4d:	movl	%r8d, %r15d
100008b50:	movq	%rdx, %r14
100008b53:	movq	%rdi, %rbx
100008b56:	leaq	24(%rdi), %rdx
100008b5a:	movq	%rcx, 24(%rdi)
100008b5e:	movq	%rcx, 32(%rdi)
100008b62:	xorl	%r12d, %r12d
100008b65:	movb	%r12b, 40(%rdi)
100008b69:	movl	%esi, %esi
100008b6b:	callq	0x100008f80
100008b70:	movq	%r14, 48(%rbx)
100008b74:	movq	%r14, 56(%rbx)
100008b78:	movb	%r12b, 64(%rbx)
100008b7c:	movups	24(%rbx), %xmm0
100008b80:	movups	%xmm0, 72(%rbx)
100008b84:	movb	40(%rbx), %al
100008b87:	movb	%al, 88(%rbx)
100008b8a:	testl	%r15d, %r15d
100008b8d:	jne	0x100008b93
100008b8f:	movq	%r14, 104(%rbx)
100008b93:	movb	$1, 96(%rbx)
100008b97:	popq	%rbx
100008b98:	popq	%r12
100008b9a:	popq	%r14
100008b9c:	popq	%r15
100008b9e:	popq	%rbp
100008b9f:	retq
100008ba0:	pushq	%rbp
100008ba1:	movq	%rsp, %rbp
100008ba4:	pushq	%r15
100008ba6:	pushq	%r14
100008ba8:	pushq	%r13
100008baa:	pushq	%r12
100008bac:	pushq	%rbx
100008bad:	subq	$200, %rsp
100008bb4:	movl	%r8d, -44(%rbp)
100008bb8:	movq	%rsi, -88(%rbp)
100008bbc:	xorps	%xmm0, %xmm0
100008bbf:	movaps	%xmm0, -80(%rbp)
100008bc3:	movq	$0, -64(%rbp)
100008bcb:	movq	40(%rdi), %r12
100008bcf:	testq	%r12, %r12
100008bd2:	je	0x100008e63
100008bd8:	movl	%r9d, %r15d
100008bdb:	movq	%rcx, %rbx
100008bde:	movq	%rdx, %r13
100008be1:	movq	%rdi, %r14
100008be4:	movq	%rdx, -232(%rbp)
100008beb:	movq	%rdx, -224(%rbp)
100008bf2:	movb	$0, -216(%rbp)
100008bf9:	leaq	-208(%rbp), %rsi
100008c00:	movl	$0, (%rsi)
100008c06:	movups	%xmm0, 8(%rsi)
100008c0a:	movups	%xmm0, 24(%rsi)
100008c0e:	movups	%xmm0, 40(%rsi)
100008c12:	movups	%xmm0, 56(%rsi)
100008c16:	movups	%xmm0, 72(%rsi)
100008c1a:	movq	$0, 85(%rsi)
100008c22:	leaq	-80(%rbp), %rdi
100008c26:	callq	0x10000916e
100008c2b:	movq	-152(%rbp), %rdi
100008c32:	testq	%rdi, %rdi
100008c35:	je	0x100008c43
100008c37:	movq	%rdi, -144(%rbp)
100008c3e:	callq	0x10001266c ## symbol stub for: __ZdlPv
100008c43:	movq	-176(%rbp), %rdi
100008c4a:	testq	%rdi, %rdi
100008c4d:	je	0x100008c5b
100008c4f:	movq	%rdi, -168(%rbp)
100008c56:	callq	0x10001266c ## symbol stub for: __ZdlPv
100008c5b:	movq	%rbx, -96(%rbp)
100008c5f:	movq	-72(%rbp), %rdi
100008c63:	movl	$0, -96(%rdi)
100008c6a:	movq	-88(%rbp), %rax
100008c6e:	movq	%rax, -88(%rdi)
100008c72:	movq	%rax, -80(%rdi)
100008c76:	movq	%r13, -72(%rdi)
100008c7a:	addq	$-64, %rdi
100008c7e:	movl	28(%r14), %esi
100008c82:	leaq	-232(%rbp), %rdx
100008c89:	callq	0x100009238
100008c8e:	movq	-72(%rbp), %rdi
100008c92:	addq	$-40, %rdi
100008c96:	movl	32(%r14), %esi
100008c9a:	callq	0x10000927a
100008c9f:	leaq	-80(%rbp), %rax
100008ca3:	movq	8(%rax), %rbx
100008ca7:	movq	%r12, -16(%rbx)
100008cab:	movl	-44(%rbp), %eax
100008cae:	movl	%eax, -8(%rbx)
100008cb1:	movb	%r15b, -4(%rbx)
100008cb5:	movq	%r13, -104(%rbp)
100008cb9:	movl	%r13d, %r12d
100008cbc:	subl	-88(%rbp), %r12d
100008cc0:	movl	$1, %r15d
100008cc6:	leaq	651(%rip), %r14
100008ccd:	testl	$4095, %r15d
100008cd4:	jne	0x100008ce5
100008cd6:	movl	%r15d, %eax
100008cd9:	shrl	$12, %eax
100008cdc:	cmpl	%r12d, %eax
100008cdf:	jge	0x100008ef3
100008ce5:	leaq	-96(%rbx), %r13
100008ce9:	movq	-16(%rbx), %rdi
100008ced:	testq	%rdi, %rdi
100008cf0:	je	0x100008cfb
100008cf2:	movq	(%rdi), %rax
100008cf5:	movq	%r13, %rsi
100008cf8:	callq	*16(%rax)
100008cfb:	movl	(%r13), %eax
100008cff:	movl	$1000, %ecx
100008d04:	addl	%ecx, %eax
100008d06:	cmpl	$9, %eax
100008d09:	ja	0x100008efa
100008d0f:	movslq	(%r14,%rax,4), %rax
100008d13:	addq	%r14, %rax
100008d16:	jmpq	*%rax
100008d18:	movq	-80(%rbx), %rcx
100008d1c:	testb	$32, -44(%rbp)
100008d20:	je	0x100008d28
100008d22:	cmpq	-88(%rbp), %rcx
100008d26:	je	0x100008d3d
100008d28:	btl	$12, -44(%rbp)
100008d2d:	jae	0x100008e8c
100008d33:	cmpq	-104(%rbp), %rcx
100008d37:	je	0x100008e8c
100008d3d:	movq	-72(%rbp), %r13
100008d41:	addq	$-96, %r13
100008d45:	movq	%r13, %rdi
100008d48:	callq	0x1000091fe
100008d4d:	movq	%r13, -72(%rbp)
100008d51:	jmp	0x100008e52
100008d56:	movups	(%r13), %xmm0
100008d5b:	movups	16(%r13), %xmm1
100008d60:	movaps	%xmm1, -192(%rbp)
100008d67:	movaps	%xmm0, -208(%rbp)
100008d6e:	leaq	-176(%rbp), %rdi
100008d75:	xorps	%xmm0, %xmm0
100008d78:	movups	%xmm0, (%rdi)
100008d7b:	movq	$0, 16(%rdi)
100008d83:	movq	-64(%rbx), %rsi
100008d87:	movq	-56(%rbx), %rdx
100008d8b:	movq	%rdx, %rcx
100008d8e:	subq	%rsi, %rcx
100008d91:	sarq	$3, %rcx
100008d95:	movabsq	$-6148914691236517205, %rax
100008d9f:	imulq	%rax, %rcx
100008da3:	callq	0x1000098be
100008da8:	leaq	-152(%rbp), %rdi
100008daf:	xorps	%xmm0, %xmm0
100008db2:	movups	%xmm0, (%rdi)
100008db5:	movq	$0, 16(%rdi)
100008dbd:	movq	-40(%rbx), %rsi
100008dc1:	movq	-32(%rbx), %rdx
100008dc5:	movq	%rdx, %rcx
100008dc8:	subq	%rsi, %rcx
100008dcb:	sarq	$4, %rcx
100008dcf:	callq	0x10000992c
100008dd4:	addq	$-16, %rbx
100008dd8:	movq	(%rbx), %rax
100008ddb:	movq	5(%rbx), %rcx
100008ddf:	leaq	-176(%rbp), %rdx
100008de6:	movq	%rcx, 53(%rdx)
100008dea:	movq	%rax, 48(%rdx)
100008dee:	movq	(%rbx), %rdi
100008df1:	movq	(%rdi), %rax
100008df4:	movl	$1, %esi
100008df9:	movq	%r13, %rdx
100008dfc:	callq	*24(%rax)
100008dff:	movq	-128(%rbp), %rdi
100008e03:	movq	(%rdi), %rax
100008e06:	xorl	%esi, %esi
100008e08:	leaq	-208(%rbp), %rdx
100008e0f:	callq	*24(%rax)
100008e12:	leaq	-80(%rbp), %rdi
100008e16:	leaq	-208(%rbp), %rsi
100008e1d:	callq	0x10000916e
100008e22:	movq	-152(%rbp), %rdi
100008e29:	testq	%rdi, %rdi
100008e2c:	je	0x100008e3a
100008e2e:	movq	%rdi, -144(%rbp)
100008e35:	callq	0x10001266c ## symbol stub for: __ZdlPv
100008e3a:	movq	-176(%rbp), %rdi
100008e41:	testq	%rdi, %rdi
100008e44:	je	0x100008e52
100008e46:	movq	%rdi, -168(%rbp)
100008e4d:	callq	0x10001266c ## symbol stub for: __ZdlPv
100008e52:	movq	-72(%rbp), %rbx
100008e56:	incl	%r15d
100008e59:	cmpq	%rbx, -80(%rbp)
100008e5d:	jne	0x100008ccd
100008e63:	xorl	%ebx, %ebx
100008e65:	leaq	-80(%rbp), %rax
100008e69:	leaq	-208(%rbp), %rdi
100008e70:	movq	%rax, (%rdi)
100008e73:	callq	0x1000099c8
100008e78:	movl	%ebx, %eax
100008e7a:	addq	$200, %rsp
100008e81:	popq	%rbx
100008e82:	popq	%r12
100008e84:	popq	%r13
100008e86:	popq	%r14
100008e88:	popq	%r15
100008e8a:	popq	%rbp
100008e8b:	retq
100008e8c:	movq	-96(%rbp), %rax
100008e90:	movq	(%rax), %rax
100008e93:	movq	-88(%rbp), %rdx
100008e97:	movq	%rdx, (%rax)
100008e9a:	movq	%rcx, 8(%rax)
100008e9e:	movb	$1, 16(%rax)
100008ea2:	movq	-64(%rbx), %rcx
100008ea6:	movq	-56(%rbx), %rdx
100008eaa:	subq	%rcx, %rdx
100008ead:	je	0x100008eec
100008eaf:	sarq	$3, %rdx
100008eb3:	movabsq	$-6148914691236517205, %rsi
100008ebd:	imulq	%rsi, %rdx
100008ec1:	addq	$16, %rcx
100008ec5:	movl	$1, %esi
100008eca:	movl	%esi, %edi
100008ecc:	leaq	(%rdi,%rdi,2), %r8
100008ed0:	movups	-16(%rcx), %xmm0
100008ed4:	movups	%xmm0, (%rax,%r8,8)
100008ed9:	movb	(%rcx), %r9b
100008edc:	movb	%r9b, 16(%rax,%r8,8)
100008ee1:	addq	$24, %rcx
100008ee5:	incl	%esi
100008ee7:	cmpq	%rdi, %rdx
100008eea:	ja	0x100008eca
100008eec:	movb	$1, %bl
100008eee:	jmp	0x100008e65
100008ef3:	callq	0x1000092ac
100008ef8:	jmp	0x100008eff
100008efa:	callq	0x1000092f6
100008eff:	ud2
100008f01:	jmp	0x100008f26
100008f03:	jmp	0x100008f39
100008f05:	jmp	0x100008f39
100008f07:	movq	%rax, %rbx
100008f0a:	movq	-176(%rbp), %rdi
100008f11:	testq	%rdi, %rdi
100008f14:	je	0x100008f3c
100008f16:	movq	%rdi, -168(%rbp)
100008f1d:	callq	0x10001266c ## symbol stub for: __ZdlPv
100008f22:	jmp	0x100008f3c
100008f24:	jmp	0x100008f39
100008f26:	movq	%rax, %rbx
100008f29:	leaq	-208(%rbp), %rdi
100008f30:	callq	0x1000091fe
100008f35:	jmp	0x100008f3c
100008f37:	jmp	0x100008f39
100008f39:	movq	%rax, %rbx
100008f3c:	leaq	-208(%rbp), %rdi
100008f43:	leaq	-80(%rbp), %rax
100008f47:	movq	%rax, (%rdi)
100008f4a:	callq	0x1000099c8
100008f4f:	movq	%rbx, %rdi
100008f52:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100008f57:	nop
100008f58:	sarb	$255, %ch
100008f5b:	jmpq	*-1560281089(%rdx)
	.byte 0xff #bad opcode
	.byte 0xff #bad opcode
100008f63:	jmpq	*-1560281089(%rdx)
	.byte 0xff #bad opcode
	.byte 0xff #bad opcode
	.byte 0xff #bad opcode
100008f6c:	cli
	.byte 0xfe #bad opcode
	.byte 0xff #bad opcode
	.byte 0xff #bad opcode
100008f70:	cli
	.byte 0xfe #bad opcode
	.byte 0xff #bad opcode
100008f73:	jmpq	*%rbp
100008f75:	std
	.byte 0xff #bad opcode
	.byte 0xff #bad opcode
	.byte 0xfe #bad opcode
100008f79:	std
	.byte 0xff #bad opcode
	.byte 0xff #bad opcode
100008f7c:	cli
	.byte 0xfe #bad opcode
	.byte 0xff #bad opcode
100008f7f:	callq	*72(%rbp)
100008f82:	movl	%esp, %ebp
100008f84:	pushq	%r15
100008f86:	pushq	%r14
100008f88:	pushq	%r12
100008f8a:	pushq	%rbx
100008f8b:	movq	%rdx, %r14
100008f8e:	movq	%rsi, %r15
100008f91:	movq	%rdi, %rbx
100008f94:	movq	(%rdi), %rdi
100008f97:	movq	16(%rbx), %rax
100008f9b:	movq	%rax, %rcx
100008f9e:	subq	%rdi, %rcx
100008fa1:	sarq	$3, %rcx
100008fa5:	movabsq	$-6148914691236517205, %r12
100008faf:	imulq	%r12, %rcx
100008fb3:	cmpq	%rsi, %rcx
100008fb6:	jae	0x10000904e
100008fbc:	testq	%rdi, %rdi
100008fbf:	je	0x100008fda
100008fc1:	movq	%rdi, 8(%rbx)
100008fc5:	callq	0x10001266c ## symbol stub for: __ZdlPv
100008fca:	xorps	%xmm0, %xmm0
100008fcd:	movups	%xmm0, (%rbx)
100008fd0:	movq	$0, 16(%rbx)
100008fd8:	xorl	%eax, %eax
100008fda:	movabsq	$768614336404564650, %rsi
100008fe4:	cmpq	%rsi, %r15
100008fe7:	ja	0x1000090e5
100008fed:	sarq	$3, %rax
100008ff1:	imulq	%r12, %rax
100008ff5:	leaq	(%rax,%rax), %rcx
100008ff9:	cmpq	%r15, %rcx
100008ffc:	cmovbeq	%r15, %rcx
100009000:	movabsq	$384307168202282325, %rdx
10000900a:	cmpq	%rdx, %rax
10000900d:	cmovbq	%rcx, %rsi
100009011:	movq	%rbx, %rdi
100009014:	callq	0x1000090ea
100009019:	movq	8(%rbx), %rax
10000901d:	shlq	$3, %r15
100009021:	leaq	(%r15,%r15,2), %rdx
100009025:	leaq	(%rax,%rdx), %rcx
100009029:	xorl	%esi, %esi
10000902b:	movq	16(%r14), %rdi
10000902f:	movq	%rdi, 16(%rax,%rsi)
100009034:	movups	(%r14), %xmm0
100009038:	movups	%xmm0, (%rax,%rsi)
10000903c:	addq	$24, %rsi
100009040:	cmpq	%rsi, %rdx
100009043:	jne	0x10000902b
100009045:	movq	%rcx, 8(%rbx)
100009049:	jmp	0x1000090dc
10000904e:	movq	8(%rbx), %rax
100009052:	movq	%rax, %rcx
100009055:	subq	%rdi, %rcx
100009058:	sarq	$3, %rcx
10000905c:	imulq	%r12, %rcx
100009060:	cmpq	%r15, %rcx
100009063:	movq	%r15, %rdx
100009066:	cmovbq	%rcx, %rdx
10000906a:	testq	%rdx, %rdx
10000906d:	je	0x10000908b
10000906f:	movups	(%r14), %xmm0
100009073:	movb	16(%r14), %sil
100009077:	movq	%rdi, %r8
10000907a:	movups	%xmm0, (%r8)
10000907e:	movb	%sil, 16(%r8)
100009082:	addq	$24, %r8
100009086:	decq	%rdx
100009089:	jne	0x10000907a
10000908b:	movq	%r15, %rdx
10000908e:	subq	%rcx, %rdx
100009091:	jbe	0x1000090d0
100009093:	leaq	(%rdx,%rdx,2), %rdx
100009097:	leaq	(%rax,%rdx,8), %rdx
10000909b:	shlq	$3, %r15
10000909f:	leaq	(%r15,%r15,2), %rsi
1000090a3:	shlq	$3, %rcx
1000090a7:	leaq	(%rcx,%rcx,2), %rcx
1000090ab:	subq	%rcx, %rsi
1000090ae:	xorl	%ecx, %ecx
1000090b0:	movq	16(%r14), %rdi
1000090b4:	movq	%rdi, 16(%rax,%rcx)
1000090b9:	movups	(%r14), %xmm0
1000090bd:	movups	%xmm0, (%rax,%rcx)
1000090c1:	addq	$24, %rcx
1000090c5:	cmpq	%rcx, %rsi
1000090c8:	jne	0x1000090b0
1000090ca:	movq	%rdx, 8(%rbx)
1000090ce:	jmp	0x1000090dc
1000090d0:	leaq	(%r15,%r15,2), %rax
1000090d4:	leaq	(%rdi,%rax,8), %rax
1000090d8:	movq	%rax, 8(%rbx)
1000090dc:	popq	%rbx
1000090dd:	popq	%r12
1000090df:	popq	%r14
1000090e1:	popq	%r15
1000090e3:	popq	%rbp
1000090e4:	retq
1000090e5:	callq	0x100009126
1000090ea:	pushq	%rbp
1000090eb:	movq	%rsp, %rbp
1000090ee:	pushq	%rbx
1000090ef:	pushq	%rax
1000090f0:	movabsq	$768614336404564651, %rax
1000090fa:	cmpq	%rax, %rsi
1000090fd:	jae	0x100009121
1000090ff:	movq	%rdi, %rbx
100009102:	callq	0x100009136
100009107:	movq	%rax, (%rbx)
10000910a:	movq	%rax, 8(%rbx)
10000910e:	leaq	(%rdx,%rdx,2), %rcx
100009112:	leaq	(%rax,%rcx,8), %rax
100009116:	movq	%rax, 16(%rbx)
10000911a:	addq	$8, %rsp
10000911e:	popq	%rbx
10000911f:	popq	%rbp
100009120:	retq
100009121:	callq	0x100009126
100009126:	pushq	%rbp
100009127:	movq	%rsp, %rbp
10000912a:	leaq	43317(%rip), %rdi ## literal pool for: "vector"
100009131:	callq	0x100000bdc
100009136:	pushq	%rbp
100009137:	movq	%rsp, %rbp
10000913a:	pushq	%rbx
10000913b:	pushq	%rax
10000913c:	movabsq	$768614336404564651, %rax
100009146:	cmpq	%rax, %rsi
100009149:	jae	0x100009169
10000914b:	movq	%rsi, %rbx
10000914e:	leaq	(,%rsi,8), %rax
100009156:	leaq	(%rax,%rax,2), %rdi
10000915a:	callq	0x100012678 ## symbol stub for: __Znwm
10000915f:	movq	%rbx, %rdx
100009162:	addq	$8, %rsp
100009166:	popq	%rbx
100009167:	popq	%rbp
100009168:	retq
100009169:	callq	0x100005665
10000916e:	pushq	%rbp
10000916f:	movq	%rsp, %rbp
100009172:	pushq	%rbx
100009173:	pushq	%rax
100009174:	movq	%rdi, %rbx
100009177:	movq	8(%rdi), %rax
10000917b:	cmpq	16(%rdi), %rax
10000917f:	jae	0x1000091ea
100009181:	movups	(%rsi), %xmm0
100009184:	movups	16(%rsi), %xmm1
100009188:	movups	%xmm1, 16(%rax)
10000918c:	movups	%xmm0, (%rax)
10000918f:	xorps	%xmm0, %xmm0
100009192:	movups	%xmm0, 32(%rax)
100009196:	xorl	%ecx, %ecx
100009198:	movq	%rcx, 48(%rax)
10000919c:	movups	32(%rsi), %xmm1
1000091a0:	movups	%xmm1, 32(%rax)
1000091a4:	movq	48(%rsi), %rdx
1000091a8:	movq	%rdx, 48(%rax)
1000091ac:	movq	%rcx, 48(%rsi)
1000091b0:	movups	%xmm0, 32(%rsi)
1000091b4:	movq	%rcx, 72(%rax)
1000091b8:	movups	%xmm0, 56(%rax)
1000091bc:	movups	56(%rsi), %xmm1
1000091c0:	movups	%xmm1, 56(%rax)
1000091c4:	movq	72(%rsi), %rdx
1000091c8:	movq	%rdx, 72(%rax)
1000091cc:	movq	%rcx, 72(%rsi)
1000091d0:	movups	%xmm0, 56(%rsi)
1000091d4:	movq	80(%rsi), %rcx
1000091d8:	movq	85(%rsi), %rdx
1000091dc:	movq	%rdx, 85(%rax)
1000091e0:	movq	%rcx, 80(%rax)
1000091e4:	addq	$96, %rax
1000091e8:	jmp	0x1000091f2
1000091ea:	movq	%rbx, %rdi
1000091ed:	callq	0x100009340
1000091f2:	movq	%rax, 8(%rbx)
1000091f6:	addq	$8, %rsp
1000091fa:	popq	%rbx
1000091fb:	popq	%rbp
1000091fc:	retq
1000091fd:	nop
1000091fe:	pushq	%rbp
1000091ff:	movq	%rsp, %rbp
100009202:	pushq	%rbx
100009203:	pushq	%rax
100009204:	movq	%rdi, %rbx
100009207:	movq	56(%rdi), %rdi
10000920b:	testq	%rdi, %rdi
10000920e:	je	0x100009219
100009210:	movq	%rdi, 64(%rbx)
100009214:	callq	0x10001266c ## symbol stub for: __ZdlPv
100009219:	movq	32(%rbx), %rdi
10000921d:	testq	%rdi, %rdi
100009220:	je	0x100009231
100009222:	movq	%rdi, 40(%rbx)
100009226:	addq	$8, %rsp
10000922a:	popq	%rbx
10000922b:	popq	%rbp
10000922c:	jmp	0x10001266c ## symbol stub for: __ZdlPv
100009231:	addq	$8, %rsp
100009235:	popq	%rbx
100009236:	popq	%rbp
100009237:	retq
100009238:	pushq	%rbp
100009239:	movq	%rsp, %rbp
10000923c:	movq	(%rdi), %rcx
10000923f:	movq	8(%rdi), %rax
100009243:	subq	%rcx, %rax
100009246:	sarq	$3, %rax
10000924a:	movabsq	$-6148914691236517205, %r8
100009254:	imulq	%rax, %r8
100009258:	movq	%rsi, %rax
10000925b:	subq	%r8, %rax
10000925e:	jbe	0x100009269
100009260:	movq	%rax, %rsi
100009263:	popq	%rbp
100009264:	jmp	0x10000960a
100009269:	jae	0x100009277
10000926b:	leaq	(%rsi,%rsi,2), %rax
10000926f:	leaq	(%rcx,%rax,8), %rax
100009273:	movq	%rax, 8(%rdi)
100009277:	popq	%rbp
100009278:	retq
100009279:	nop
10000927a:	pushq	%rbp
10000927b:	movq	%rsp, %rbp
10000927e:	movq	(%rdi), %rcx
100009281:	movq	8(%rdi), %rdx
100009285:	subq	%rcx, %rdx
100009288:	sarq	$4, %rdx
10000928c:	movq	%rsi, %rax
10000928f:	subq	%rdx, %rax
100009292:	jbe	0x10000929d
100009294:	movq	%rax, %rsi
100009297:	popq	%rbp
100009298:	jmp	0x10000977a
10000929d:	jae	0x1000092aa
10000929f:	shlq	$4, %rsi
1000092a3:	addq	%rsi, %rcx
1000092a6:	movq	%rcx, 8(%rdi)
1000092aa:	popq	%rbp
1000092ab:	retq
1000092ac:	pushq	%rbp
1000092ad:	movq	%rsp, %rbp
1000092b0:	pushq	%r14
1000092b2:	pushq	%rbx
1000092b3:	movl	$24, %edi
1000092b8:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
1000092bd:	movq	%rax, %rbx
1000092c0:	movq	%rax, %rdi
1000092c3:	movl	$12, %esi
1000092c8:	callq	0x100012558 ## symbol stub for: __ZNSt3__111regex_errorC1ENS_15regex_constants10error_typeE
1000092cd:	movq	48548(%rip), %rsi ## literal pool symbol address: __ZTINSt3__111regex_errorE
1000092d4:	movq	48469(%rip), %rdx ## literal pool symbol address: __ZNSt3__111regex_errorD1Ev
1000092db:	movq	%rbx, %rdi
1000092de:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
1000092e3:	movq	%rax, %r14
1000092e6:	movq	%rbx, %rdi
1000092e9:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
1000092ee:	movq	%r14, %rdi
1000092f1:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
1000092f6:	pushq	%rbp
1000092f7:	movq	%rsp, %rbp
1000092fa:	pushq	%r14
1000092fc:	pushq	%rbx
1000092fd:	movl	$24, %edi
100009302:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
100009307:	movq	%rax, %rbx
10000930a:	movq	%rax, %rdi
10000930d:	movl	$16, %esi
100009312:	callq	0x100012558 ## symbol stub for: __ZNSt3__111regex_errorC1ENS_15regex_constants10error_typeE
100009317:	movq	48474(%rip), %rsi ## literal pool symbol address: __ZTINSt3__111regex_errorE
10000931e:	movq	48395(%rip), %rdx ## literal pool symbol address: __ZNSt3__111regex_errorD1Ev
100009325:	movq	%rbx, %rdi
100009328:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
10000932d:	movq	%rax, %r14
100009330:	movq	%rbx, %rdi
100009333:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
100009338:	movq	%r14, %rdi
10000933b:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100009340:	pushq	%rbp
100009341:	movq	%rsp, %rbp
100009344:	pushq	%r15
100009346:	pushq	%r14
100009348:	pushq	%rbx
100009349:	subq	$40, %rsp
10000934d:	movq	%rsi, %r14
100009350:	movabsq	$192153584101141162, %rsi
10000935a:	movq	(%rdi), %rcx
10000935d:	movq	8(%rdi), %r15
100009361:	subq	%rcx, %r15
100009364:	sarq	$5, %r15
100009368:	movabsq	$-6148914691236517205, %rdx
100009372:	imulq	%rdx, %r15
100009376:	leaq	1(%r15), %rax
10000937a:	cmpq	%rsi, %rax
10000937d:	ja	0x1000094b7
100009383:	movq	%rdi, %rbx
100009386:	movq	16(%rdi), %rdi
10000938a:	subq	%rcx, %rdi
10000938d:	sarq	$5, %rdi
100009391:	imulq	%rdx, %rdi
100009395:	leaq	(%rdi,%rdi), %rcx
100009399:	cmpq	%rax, %rcx
10000939c:	cmovaq	%rcx, %rax
1000093a0:	movabsq	$96076792050570581, %rcx
1000093aa:	cmpq	%rcx, %rdi
1000093ad:	cmovbq	%rax, %rsi
1000093b1:	movq	%rbx, -32(%rbp)
1000093b5:	testq	%rsi, %rsi
1000093b8:	je	0x1000093c4
1000093ba:	movq	%rbx, %rdi
1000093bd:	callq	0x1000094e0
1000093c2:	jmp	0x1000093c8
1000093c4:	xorl	%eax, %eax
1000093c6:	xorl	%edx, %edx
1000093c8:	movq	%rax, -64(%rbp)
1000093cc:	leaq	(%r15,%r15,2), %rsi
1000093d0:	shlq	$5, %rsi
1000093d4:	leaq	(%rax,%rsi), %rcx
1000093d8:	movq	%rcx, -56(%rbp)
1000093dc:	leaq	(%rdx,%rdx,2), %rdx
1000093e0:	shlq	$5, %rdx
1000093e4:	addq	%rax, %rdx
1000093e7:	movq	%rdx, -40(%rbp)
1000093eb:	movups	(%r14), %xmm0
1000093ef:	movups	16(%r14), %xmm1
1000093f4:	addq	%rsi, %rax
1000093f7:	addq	$96, %rax
1000093fb:	movups	%xmm1, -80(%rax)
1000093ff:	movups	%xmm0, -96(%rax)
100009403:	xorps	%xmm0, %xmm0
100009406:	movups	%xmm0, -64(%rax)
10000940a:	xorl	%edx, %edx
10000940c:	movq	%rdx, -48(%rax)
100009410:	movups	32(%r14), %xmm1
100009415:	movups	%xmm1, -64(%rax)
100009419:	movq	48(%r14), %rsi
10000941d:	movq	%rsi, -48(%rax)
100009421:	movq	%rdx, 48(%r14)
100009425:	movups	%xmm0, 32(%r14)
10000942a:	movq	%rdx, -24(%rax)
10000942e:	movups	%xmm0, -40(%rax)
100009432:	movups	56(%r14), %xmm1
100009437:	movups	%xmm1, -40(%rax)
10000943b:	movq	72(%r14), %rsi
10000943f:	movq	%rsi, -24(%rax)
100009443:	movq	%rdx, 72(%r14)
100009447:	movups	%xmm0, 56(%r14)
10000944c:	movq	80(%r14), %rdx
100009450:	movq	85(%r14), %rsi
100009454:	movq	%rsi, -11(%rax)
100009458:	movq	%rdx, -16(%rax)
10000945c:	movq	%rax, -48(%rbp)
100009460:	movq	(%rbx), %rsi
100009463:	movq	8(%rbx), %rdx
100009467:	movq	%rsi, %r14
10000946a:	subq	%rdx, %r14
10000946d:	addq	%rcx, %r14
100009470:	movq	%rbx, %rdi
100009473:	movq	%r14, %rcx
100009476:	callq	0x100009517
10000947b:	movq	(%rbx), %rax
10000947e:	movq	%r14, (%rbx)
100009481:	leaq	-64(%rbp), %rdi
100009485:	movq	%rax, 8(%rdi)
100009489:	movq	16(%rbx), %rcx
10000948d:	movq	16(%rdi), %r14
100009491:	movups	16(%rdi), %xmm0
100009495:	movq	%rax, 16(%rdi)
100009499:	movups	%xmm0, 8(%rbx)
10000949d:	movq	%rcx, 24(%rdi)
1000094a1:	movq	%rax, (%rdi)
1000094a4:	callq	0x1000095ca
1000094a9:	movq	%r14, %rax
1000094ac:	addq	$40, %rsp
1000094b0:	popq	%rbx
1000094b1:	popq	%r14
1000094b3:	popq	%r15
1000094b5:	popq	%rbp
1000094b6:	retq
1000094b7:	callq	0x1000094d0
1000094bc:	movq	%rax, %rbx
1000094bf:	leaq	-64(%rbp), %rdi
1000094c3:	callq	0x1000095ca
1000094c8:	movq	%rbx, %rdi
1000094cb:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
1000094d0:	pushq	%rbp
1000094d1:	movq	%rsp, %rbp
1000094d4:	leaq	42379(%rip), %rdi ## literal pool for: "vector"
1000094db:	callq	0x100000bdc
1000094e0:	pushq	%rbp
1000094e1:	movq	%rsp, %rbp
1000094e4:	pushq	%rbx
1000094e5:	pushq	%rax
1000094e6:	movabsq	$192153584101141163, %rax
1000094f0:	cmpq	%rax, %rsi
1000094f3:	jae	0x100009512
1000094f5:	movq	%rsi, %rbx
1000094f8:	movq	%rsi, %rax
1000094fb:	shlq	$5, %rax
1000094ff:	leaq	(%rax,%rax,2), %rdi
100009503:	callq	0x100012678 ## symbol stub for: __Znwm
100009508:	movq	%rbx, %rdx
10000950b:	addq	$8, %rsp
10000950f:	popq	%rbx
100009510:	popq	%rbp
100009511:	retq
100009512:	callq	0x100005665
100009517:	cmpq	%rdx, %rsi
10000951a:	je	0x1000095c7
100009520:	pushq	%rbp
100009521:	movq	%rsp, %rbp
100009524:	pushq	%r14
100009526:	pushq	%rbx
100009527:	movq	%rdx, %rbx
10000952a:	movq	%rsi, %r14
10000952d:	xorl	%eax, %eax
10000952f:	xorps	%xmm0, %xmm0
100009532:	xorl	%edx, %edx
100009534:	leaq	(%r14,%rdx), %rsi
100009538:	addq	$96, %rsi
10000953c:	movups	-96(%rsi), %xmm1
100009540:	movups	-80(%rsi), %xmm2
100009544:	movups	%xmm2, 16(%rcx,%rdx)
100009549:	movups	%xmm1, (%rcx,%rdx)
10000954d:	movups	%xmm0, 32(%rcx,%rdx)
100009552:	movq	%rax, 48(%rcx,%rdx)
100009557:	movups	-64(%rsi), %xmm1
10000955b:	movups	%xmm1, 32(%rcx,%rdx)
100009560:	movq	-48(%rsi), %rdi
100009564:	movq	%rdi, 48(%rcx,%rdx)
100009569:	movq	%rax, -48(%rsi)
10000956d:	movups	%xmm0, -64(%rsi)
100009571:	movq	%rax, 72(%rcx,%rdx)
100009576:	movups	%xmm0, 56(%rcx,%rdx)
10000957b:	movups	-40(%rsi), %xmm1
10000957f:	movups	%xmm1, 56(%rcx,%rdx)
100009584:	movq	-24(%rsi), %rdi
100009588:	movq	%rdi, 72(%rcx,%rdx)
10000958d:	movq	%rax, -24(%rsi)
100009591:	movups	%xmm0, -40(%rsi)
100009595:	movq	-16(%rsi), %rdi
100009599:	movq	-11(%rsi), %r8
10000959d:	movq	%r8, 85(%rcx,%rdx)
1000095a2:	movq	%rdi, 80(%rcx,%rdx)
1000095a7:	addq	$96, %rdx
1000095ab:	cmpq	%rbx, %rsi
1000095ae:	jne	0x100009534
1000095b0:	jmp	0x1000095be
1000095b2:	movq	%r14, %rdi
1000095b5:	callq	0x1000091fe
1000095ba:	addq	$96, %r14
1000095be:	cmpq	%rbx, %r14
1000095c1:	jne	0x1000095b2
1000095c3:	popq	%rbx
1000095c4:	popq	%r14
1000095c6:	popq	%rbp
1000095c7:	retq
1000095c8:	addb	%al, (%rax)
1000095ca:	pushq	%rbp
1000095cb:	movq	%rsp, %rbp
1000095ce:	pushq	%r14
1000095d0:	pushq	%rbx
1000095d1:	movq	%rdi, %rbx
1000095d4:	movq	8(%rdi), %r14
1000095d8:	movq	16(%rdi), %rdi
1000095dc:	cmpq	%r14, %rdi
1000095df:	je	0x1000095f4
1000095e1:	addq	$-96, %rdi
1000095e5:	movq	%rdi, 16(%rbx)
1000095e9:	callq	0x1000091fe
1000095ee:	movq	16(%rbx), %rdi
1000095f2:	jmp	0x1000095dc
1000095f4:	movq	(%rbx), %rdi
1000095f7:	testq	%rdi, %rdi
1000095fa:	je	0x100009605
1000095fc:	popq	%rbx
1000095fd:	popq	%r14
1000095ff:	popq	%rbp
100009600:	jmp	0x10001266c ## symbol stub for: __ZdlPv
100009605:	popq	%rbx
100009606:	popq	%r14
100009608:	popq	%rbp
100009609:	retq
10000960a:	pushq	%rbp
10000960b:	movq	%rsp, %rbp
10000960e:	pushq	%r15
100009610:	pushq	%r14
100009612:	pushq	%r12
100009614:	pushq	%rbx
100009615:	movq	%rdx, %r14
100009618:	movq	%rsi, %r15
10000961b:	movq	%rdi, %rbx
10000961e:	movq	8(%rdi), %r12
100009622:	movq	16(%rdi), %rax
100009626:	movq	%rax, %rdx
100009629:	subq	%r12, %rdx
10000962c:	sarq	$3, %rdx
100009630:	movabsq	$-6148914691236517205, %rcx
10000963a:	imulq	%rcx, %rdx
10000963e:	cmpq	%rsi, %rdx
100009641:	jae	0x10000969e
100009643:	movabsq	$768614336404564650, %rsi
10000964d:	movq	(%rbx), %rdi
100009650:	subq	%rdi, %r12
100009653:	sarq	$3, %r12
100009657:	imulq	%rcx, %r12
10000965b:	leaq	(%r12,%r15), %rdx
10000965f:	cmpq	%rsi, %rdx
100009662:	ja	0x100009774
100009668:	subq	%rdi, %rax
10000966b:	sarq	$3, %rax
10000966f:	imulq	%rcx, %rax
100009673:	leaq	(%rax,%rax), %rcx
100009677:	cmpq	%rdx, %rcx
10000967a:	cmovaq	%rcx, %rdx
10000967e:	movabsq	$384307168202282325, %rcx
100009688:	cmpq	%rcx, %rax
10000968b:	cmovbq	%rdx, %rsi
10000968f:	testq	%rsi, %rsi
100009692:	je	0x1000096dc
100009694:	movq	%rbx, %rdi
100009697:	callq	0x100009136
10000969c:	jmp	0x1000096e0
10000969e:	testq	%r15, %r15
1000096a1:	je	0x1000096d3
1000096a3:	leaq	(%r15,%r15,2), %rax
1000096a7:	leaq	(%r12,%rax,8), %rax
1000096ab:	shlq	$3, %r15
1000096af:	leaq	(%r15,%r15,2), %rcx
1000096b3:	xorl	%edx, %edx
1000096b5:	movq	16(%r14), %rsi
1000096b9:	movq	%rsi, 16(%r12,%rdx)
1000096be:	movups	(%r14), %xmm0
1000096c2:	movups	%xmm0, (%r12,%rdx)
1000096c7:	addq	$24, %rdx
1000096cb:	cmpq	%rdx, %rcx
1000096ce:	jne	0x1000096b5
1000096d0:	movq	%rax, %r12
1000096d3:	movq	%r12, 8(%rbx)
1000096d7:	jmp	0x10000976b
1000096dc:	xorl	%eax, %eax
1000096de:	xorl	%edx, %edx
1000096e0:	leaq	(%r12,%r12,2), %rcx
1000096e4:	leaq	(%rax,%rcx,8), %rsi
1000096e8:	shlq	$3, %r15
1000096ec:	leaq	(%r15,%r15,2), %rdi
1000096f0:	leaq	(%rsi,%rdi), %rcx
1000096f4:	xorl	%r8d, %r8d
1000096f7:	movq	16(%r14), %r9
1000096fb:	movq	%r9, 16(%rsi,%r8)
100009700:	movups	(%r14), %xmm0
100009704:	movups	%xmm0, (%rsi,%r8)
100009709:	addq	$24, %r8
10000970d:	cmpq	%r8, %rdi
100009710:	jne	0x1000096f7
100009712:	leaq	(%rdx,%rdx,2), %rdx
100009716:	leaq	(%rax,%rdx,8), %rax
10000971a:	movq	(%rbx), %rdi
10000971d:	movq	8(%rbx), %r8
100009721:	movq	%rdi, %rdx
100009724:	subq	%r8, %rdx
100009727:	leaq	(%rsi,%rdx), %rdx
10000972b:	je	0x10000974e
10000972d:	movq	%rdx, %rsi
100009730:	movq	16(%rdi), %r9
100009734:	movq	%r9, 16(%rsi)
100009738:	movups	(%rdi), %xmm0
10000973b:	movups	%xmm0, (%rsi)
10000973e:	addq	$24, %rdi
100009742:	addq	$24, %rsi
100009746:	cmpq	%r8, %rdi
100009749:	jne	0x100009730
10000974b:	movq	(%rbx), %rdi
10000974e:	movq	%rdx, (%rbx)
100009751:	movq	%rcx, 8(%rbx)
100009755:	movq	%rax, 16(%rbx)
100009759:	testq	%rdi, %rdi
10000975c:	je	0x10000976b
10000975e:	popq	%rbx
10000975f:	popq	%r12
100009761:	popq	%r14
100009763:	popq	%r15
100009765:	popq	%rbp
100009766:	jmp	0x10001266c ## symbol stub for: __ZdlPv
10000976b:	popq	%rbx
10000976c:	popq	%r12
10000976e:	popq	%r14
100009770:	popq	%r15
100009772:	popq	%rbp
100009773:	retq
100009774:	callq	0x100009126
100009779:	nop
10000977a:	pushq	%rbp
10000977b:	movq	%rsp, %rbp
10000977e:	pushq	%r15
100009780:	pushq	%r14
100009782:	pushq	%r12
100009784:	pushq	%rbx
100009785:	movq	%rsi, %r15
100009788:	movq	%rdi, %rbx
10000978b:	movq	8(%rdi), %r14
10000978f:	movq	16(%rdi), %rax
100009793:	movq	%rax, %rcx
100009796:	subq	%r14, %rcx
100009799:	sarq	$4, %rcx
10000979d:	cmpq	%rsi, %rcx
1000097a0:	jae	0x1000097fb
1000097a2:	movq	(%rbx), %rcx
1000097a5:	subq	%rcx, %r14
1000097a8:	sarq	$4, %r14
1000097ac:	leaq	(%r14,%r15), %rdx
1000097b0:	movq	%rdx, %rsi
1000097b3:	shrq	$60, %rsi
1000097b7:	jne	0x10000987b
1000097bd:	movabsq	$1152921504606846975, %rdi
1000097c7:	subq	%rcx, %rax
1000097ca:	movq	%rax, %rsi
1000097cd:	sarq	$3, %rsi
1000097d1:	cmpq	%rdx, %rsi
1000097d4:	cmovbeq	%rdx, %rsi
1000097d8:	movabsq	$9223372036854775792, %rcx
1000097e2:	cmpq	%rcx, %rax
1000097e5:	cmovaeq	%rdi, %rsi
1000097e9:	testq	%rsi, %rsi
1000097ec:	je	0x100009818
1000097ee:	movq	%rbx, %rdi
1000097f1:	callq	0x100009890
1000097f6:	movq	%rdx, %r12
1000097f9:	jmp	0x10000981d
1000097fb:	testq	%r15, %r15
1000097fe:	je	0x100009812
100009800:	shlq	$4, %r15
100009804:	movq	%r14, %rdi
100009807:	movq	%r15, %rsi
10000980a:	callq	0x10001267e ## symbol stub for: ___bzero
10000980f:	addq	%r15, %r14
100009812:	movq	%r14, 8(%rbx)
100009816:	jmp	0x100009872
100009818:	xorl	%eax, %eax
10000981a:	xorl	%r12d, %r12d
10000981d:	shlq	$4, %r14
100009821:	addq	%rax, %r14
100009824:	shlq	$4, %r12
100009828:	addq	%rax, %r12
10000982b:	shlq	$4, %r15
10000982f:	movq	%r14, %rdi
100009832:	movq	%r15, %rsi
100009835:	callq	0x10001267e ## symbol stub for: ___bzero
10000983a:	addq	%r14, %r15
10000983d:	movq	(%rbx), %rsi
100009840:	movq	8(%rbx), %rdx
100009844:	subq	%rsi, %rdx
100009847:	subq	%rdx, %r14
10000984a:	movq	%r14, %rdi
10000984d:	callq	0x10001273e ## symbol stub for: _memcpy
100009852:	movq	(%rbx), %rdi
100009855:	movq	%r14, (%rbx)
100009858:	movq	%r15, 8(%rbx)
10000985c:	movq	%r12, 16(%rbx)
100009860:	testq	%rdi, %rdi
100009863:	je	0x100009872
100009865:	popq	%rbx
100009866:	popq	%r12
100009868:	popq	%r14
10000986a:	popq	%r15
10000986c:	popq	%rbp
10000986d:	jmp	0x10001266c ## symbol stub for: __ZdlPv
100009872:	popq	%rbx
100009873:	popq	%r12
100009875:	popq	%r14
100009877:	popq	%r15
100009879:	popq	%rbp
10000987a:	retq
10000987b:	callq	0x100009880
100009880:	pushq	%rbp
100009881:	movq	%rsp, %rbp
100009884:	leaq	41435(%rip), %rdi ## literal pool for: "vector"
10000988b:	callq	0x100000bdc
100009890:	pushq	%rbp
100009891:	movq	%rsp, %rbp
100009894:	pushq	%rbx
100009895:	pushq	%rax
100009896:	movq	%rsi, %rax
100009899:	shrq	$60, %rax
10000989d:	jne	0x1000098b8
10000989f:	movq	%rsi, %rbx
1000098a2:	movq	%rsi, %rdi
1000098a5:	shlq	$4, %rdi
1000098a9:	callq	0x100012678 ## symbol stub for: __Znwm
1000098ae:	movq	%rbx, %rdx
1000098b1:	addq	$8, %rsp
1000098b5:	popq	%rbx
1000098b6:	popq	%rbp
1000098b7:	retq
1000098b8:	callq	0x100005665
1000098bd:	nop
1000098be:	pushq	%rbp
1000098bf:	movq	%rsp, %rbp
1000098c2:	pushq	%r15
1000098c4:	pushq	%r14
1000098c6:	pushq	%rbx
1000098c7:	pushq	%rax
1000098c8:	testq	%rcx, %rcx
1000098cb:	je	0x100009904
1000098cd:	movq	%rdx, %r14
1000098d0:	movq	%rsi, %r15
1000098d3:	movq	%rdi, %rbx
1000098d6:	movq	%rcx, %rsi
1000098d9:	callq	0x1000090ea
1000098de:	movq	8(%rbx), %rax
1000098e2:	cmpq	%r14, %r15
1000098e5:	je	0x100009900
1000098e7:	movq	16(%r15), %rcx
1000098eb:	movq	%rcx, 16(%rax)
1000098ef:	movups	(%r15), %xmm0
1000098f3:	movups	%xmm0, (%rax)
1000098f6:	addq	$24, %r15
1000098fa:	addq	$24, %rax
1000098fe:	jmp	0x1000098e2
100009900:	movq	%rax, 8(%rbx)
100009904:	addq	$8, %rsp
100009908:	popq	%rbx
100009909:	popq	%r14
10000990b:	popq	%r15
10000990d:	popq	%rbp
10000990e:	retq
10000990f:	movq	%rax, %r14
100009912:	movq	(%rbx), %rdi
100009915:	testq	%rdi, %rdi
100009918:	je	0x100009923
10000991a:	movq	%rdi, 8(%rbx)
10000991e:	callq	0x10001266c ## symbol stub for: __ZdlPv
100009923:	movq	%r14, %rdi
100009926:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000992b:	nop
10000992c:	pushq	%rbp
10000992d:	movq	%rsp, %rbp
100009930:	pushq	%r15
100009932:	pushq	%r14
100009934:	pushq	%rbx
100009935:	pushq	%rax
100009936:	testq	%rcx, %rcx
100009939:	je	0x10000996a
10000993b:	movq	%rdx, %r14
10000993e:	movq	%rsi, %r15
100009941:	movq	%rdi, %rbx
100009944:	movq	%rcx, %rsi
100009947:	callq	0x100009992
10000994c:	movq	8(%rbx), %rax
100009950:	cmpq	%r14, %r15
100009953:	je	0x100009966
100009955:	movups	(%r15), %xmm0
100009959:	movups	%xmm0, (%rax)
10000995c:	addq	$16, %r15
100009960:	addq	$16, %rax
100009964:	jmp	0x100009950
100009966:	movq	%rax, 8(%rbx)
10000996a:	addq	$8, %rsp
10000996e:	popq	%rbx
10000996f:	popq	%r14
100009971:	popq	%r15
100009973:	popq	%rbp
100009974:	retq
100009975:	movq	%rax, %r14
100009978:	movq	(%rbx), %rdi
10000997b:	testq	%rdi, %rdi
10000997e:	je	0x100009989
100009980:	movq	%rdi, 8(%rbx)
100009984:	callq	0x10001266c ## symbol stub for: __ZdlPv
100009989:	movq	%r14, %rdi
10000998c:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100009991:	nop
100009992:	pushq	%rbp
100009993:	movq	%rsp, %rbp
100009996:	pushq	%rbx
100009997:	pushq	%rax
100009998:	movq	%rsi, %rax
10000999b:	shrq	$60, %rax
10000999f:	jne	0x1000099c2
1000099a1:	movq	%rdi, %rbx
1000099a4:	callq	0x100009890
1000099a9:	movq	%rax, (%rbx)
1000099ac:	movq	%rax, 8(%rbx)
1000099b0:	shlq	$4, %rdx
1000099b4:	addq	%rax, %rdx
1000099b7:	movq	%rdx, 16(%rbx)
1000099bb:	addq	$8, %rsp
1000099bf:	popq	%rbx
1000099c0:	popq	%rbp
1000099c1:	retq
1000099c2:	callq	0x100009880
1000099c7:	nop
1000099c8:	pushq	%rbp
1000099c9:	movq	%rsp, %rbp
1000099cc:	pushq	%r15
1000099ce:	pushq	%r14
1000099d0:	pushq	%r12
1000099d2:	pushq	%rbx
1000099d3:	movq	(%rdi), %r15
1000099d6:	movq	(%r15), %r12
1000099d9:	testq	%r12, %r12
1000099dc:	je	0x100009a15
1000099de:	movq	%rdi, %rbx
1000099e1:	movq	8(%r15), %r14
1000099e5:	movq	%r12, %rdi
1000099e8:	cmpq	%r12, %r14
1000099eb:	je	0x100009a04
1000099ed:	addq	$-96, %r14
1000099f1:	movq	%r14, %rdi
1000099f4:	callq	0x1000091fe
1000099f9:	cmpq	%r12, %r14
1000099fc:	jne	0x1000099ed
1000099fe:	movq	(%rbx), %rax
100009a01:	movq	(%rax), %rdi
100009a04:	movq	%r12, 8(%r15)
100009a08:	popq	%rbx
100009a09:	popq	%r12
100009a0b:	popq	%r14
100009a0d:	popq	%r15
100009a0f:	popq	%rbp
100009a10:	jmp	0x10001266c ## symbol stub for: __ZdlPv
100009a15:	popq	%rbx
100009a16:	popq	%r12
100009a18:	popq	%r14
100009a1a:	popq	%r15
100009a1c:	popq	%rbp
100009a1d:	retq
100009a1e:	pushq	%rbp
100009a1f:	movq	%rsp, %rbp
100009a22:	pushq	%r15
100009a24:	pushq	%r14
100009a26:	pushq	%r12
100009a28:	pushq	%rbx
100009a29:	movq	%rsi, %rbx
100009a2c:	cmpq	%rdx, %rsi
100009a2f:	je	0x100009a6b
100009a31:	cmpb	$92, (%rbx)
100009a34:	jne	0x100009a6b
100009a36:	movq	%rdx, %r14
100009a39:	leaq	1(%rbx), %r15
100009a3d:	cmpq	%rdx, %r15
100009a40:	je	0x100009a90
100009a42:	movq	%rdi, %r12
100009a45:	movq	%r15, %rsi
100009a48:	movq	%r14, %rdx
100009a4b:	callq	0x100009d54
100009a50:	cmpq	%r15, %rax
100009a53:	jne	0x100009a68
100009a55:	movq	%r12, %rdi
100009a58:	movq	%r15, %rsi
100009a5b:	movq	%r14, %rdx
100009a5e:	callq	0x100009dcc
100009a63:	cmpq	%r15, %rax
100009a66:	je	0x100009a77
100009a68:	movq	%rax, %rbx
100009a6b:	movq	%rbx, %rax
100009a6e:	popq	%rbx
100009a6f:	popq	%r12
100009a71:	popq	%r14
100009a73:	popq	%r15
100009a75:	popq	%rbp
100009a76:	retq
100009a77:	movq	%r12, %rdi
100009a7a:	movq	%r15, %rsi
100009a7d:	movq	%r14, %rdx
100009a80:	xorl	%ecx, %ecx
100009a82:	callq	0x100009e5e
100009a87:	cmpq	%r15, %rax
100009a8a:	cmovneq	%rax, %rbx
100009a8e:	jmp	0x100009a6b
100009a90:	callq	0x100009d0a
100009a95:	nop
100009a96:	pushq	%rbp
100009a97:	movq	%rsp, %rbp
100009a9a:	pushq	%r15
100009a9c:	pushq	%r14
100009a9e:	pushq	%r13
100009aa0:	pushq	%r12
100009aa2:	pushq	%rbx
100009aa3:	pushq	%rax
100009aa4:	movq	%rsi, %r15
100009aa7:	cmpq	%rdx, %rsi
100009aaa:	je	0x100009b63
100009ab0:	cmpb	$91, (%r15)
100009ab4:	jne	0x100009b63
100009aba:	movq	%rdx, %rbx
100009abd:	leaq	1(%r15), %r13
100009ac1:	cmpq	%rdx, %r13
100009ac4:	je	0x100009b75
100009aca:	movq	%rdi, %r14
100009acd:	xorl	%esi, %esi
100009acf:	cmpb	$94, 1(%r15)
100009ad4:	leaq	2(%r15), %rax
100009ad8:	sete	%sil
100009adc:	cmoveq	%rax, %r13
100009ae0:	callq	0x10000aace
100009ae5:	cmpq	%rbx, %r13
100009ae8:	je	0x100009b75
100009aee:	movq	%rax, %r12
100009af1:	movzwl	24(%r14), %eax
100009af6:	testl	$496, %eax
100009afb:	je	0x100009b14
100009afd:	cmpb	$93, (%r13)
100009b02:	jne	0x100009b14
100009b04:	movq	%r12, %rdi
100009b07:	movl	$93, %esi
100009b0c:	callq	0x10000ab42
100009b11:	incq	%r13
100009b14:	cmpq	%rbx, %r13
100009b17:	je	0x100009b37
100009b19:	movq	%r13, %r15
100009b1c:	movq	%r14, %rdi
100009b1f:	movq	%r13, %rsi
100009b22:	movq	%rbx, %rdx
100009b25:	movq	%r12, %rcx
100009b28:	callq	0x10000bc3a
100009b2d:	movq	%rax, %r13
100009b30:	cmpq	%r15, %rax
100009b33:	jne	0x100009b19
100009b35:	jmp	0x100009b3a
100009b37:	movq	%r13, %r15
100009b3a:	cmpq	%rbx, %r15
100009b3d:	je	0x100009b75
100009b3f:	cmpb	$45, (%r15)
100009b43:	jne	0x100009b55
100009b45:	movq	%r12, %rdi
100009b48:	movl	$45, %esi
100009b4d:	callq	0x10000ab42
100009b52:	incq	%r15
100009b55:	cmpq	%rbx, %r15
100009b58:	je	0x100009b75
100009b5a:	cmpb	$93, (%r15)
100009b5e:	jne	0x100009b75
100009b60:	incq	%r15
100009b63:	movq	%r15, %rax
100009b66:	addq	$8, %rsp
100009b6a:	popq	%rbx
100009b6b:	popq	%r12
100009b6d:	popq	%r13
100009b6f:	popq	%r14
100009b71:	popq	%r15
100009b73:	popq	%rbp
100009b74:	retq
100009b75:	callq	0x10000bbef
100009b7a:	testb	$2, 24(%rdi)
100009b7e:	jne	0x100009bce
100009b80:	pushq	%rbp
100009b81:	movq	%rsp, %rbp
100009b84:	pushq	%rbx
100009b85:	pushq	%rax
100009b86:	movq	%rdi, %rbx
100009b89:	movl	$24, %edi
100009b8e:	callq	0x100012678 ## symbol stub for: __Znwm
100009b93:	movl	28(%rbx), %ecx
100009b96:	incl	%ecx
100009b98:	movl	%ecx, 28(%rbx)
100009b9b:	movq	56(%rbx), %rdx
100009b9f:	movq	8(%rdx), %rsi
100009ba3:	movq	%rsi, 8(%rax)
100009ba7:	leaq	48218(%rip), %rsi
100009bae:	addq	$16, %rsi
100009bb2:	movq	%rsi, (%rax)
100009bb5:	movl	%ecx, 16(%rax)
100009bb8:	movq	%rax, 8(%rdx)
100009bbc:	movq	56(%rbx), %rax
100009bc0:	movq	8(%rax), %rax
100009bc4:	movq	%rax, 56(%rbx)
100009bc8:	addq	$8, %rsp
100009bcc:	popq	%rbx
100009bcd:	popq	%rbp
100009bce:	retq
100009bcf:	nop
100009bd0:	testb	$2, 24(%rdi)
100009bd4:	jne	0x100009c1f
100009bd6:	pushq	%rbp
100009bd7:	movq	%rsp, %rbp
100009bda:	pushq	%r14
100009bdc:	pushq	%rbx
100009bdd:	movl	%esi, %r14d
100009be0:	movq	%rdi, %rbx
100009be3:	movl	$24, %edi
100009be8:	callq	0x100012678 ## symbol stub for: __Znwm
100009bed:	movq	56(%rbx), %rcx
100009bf1:	movq	8(%rcx), %rdx
100009bf5:	movq	%rdx, 8(%rax)
100009bf9:	leaq	48208(%rip), %rdx
100009c00:	addq	$16, %rdx
100009c04:	movq	%rdx, (%rax)
100009c07:	movl	%r14d, 16(%rax)
100009c0b:	movq	%rax, 8(%rcx)
100009c0f:	movq	56(%rbx), %rax
100009c13:	movq	8(%rax), %rax
100009c17:	movq	%rax, 56(%rbx)
100009c1b:	popq	%rbx
100009c1c:	popq	%r14
100009c1e:	popq	%rbp
100009c1f:	retq
100009c20:	pushq	%rbp
100009c21:	movq	%rsp, %rbp
100009c24:	pushq	%r14
100009c26:	pushq	%rbx
100009c27:	movl	$24, %edi
100009c2c:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
100009c31:	movq	%rax, %rbx
100009c34:	movq	%rax, %rdi
100009c37:	movl	$11, %esi
100009c3c:	callq	0x100012558 ## symbol stub for: __ZNSt3__111regex_errorC1ENS_15regex_constants10error_typeE
100009c41:	movq	46128(%rip), %rsi ## literal pool symbol address: __ZTINSt3__111regex_errorE
100009c48:	movq	46049(%rip), %rdx ## literal pool symbol address: __ZNSt3__111regex_errorD1Ev
100009c4f:	movq	%rbx, %rdi
100009c52:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
100009c57:	movq	%rax, %r14
100009c5a:	movq	%rbx, %rdi
100009c5d:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
100009c62:	movq	%r14, %rdi
100009c65:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100009c6a:	pushq	%rbp
100009c6b:	movq	%rsp, %rbp
100009c6e:	pushq	%rbx
100009c6f:	pushq	%rax
100009c70:	movq	%rsi, %rbx
100009c73:	cmpq	%rdx, %rsi
100009c76:	je	0x100009ca8
100009c78:	movb	(%rbx), %al
100009c7a:	movzbl	%al, %ecx
100009c7d:	leal	-36(%rcx), %edx
100009c80:	cmpl	$58, %edx
100009c83:	ja	0x100009c95
100009c85:	movabsq	$540431955418678513, %rsi
100009c8f:	btq	%rdx, %rsi
100009c93:	jb	0x100009ca8
100009c95:	addl	$-123, %ecx
100009c98:	cmpl	$3, %ecx
100009c9b:	jb	0x100009ca8
100009c9d:	movsbl	%al, %esi
100009ca0:	callq	0x10000a2c8
100009ca5:	incq	%rbx
100009ca8:	movq	%rbx, %rax
100009cab:	addq	$8, %rsp
100009caf:	popq	%rbx
100009cb0:	popq	%rbp
100009cb1:	retq
100009cb2:	pushq	%rbp
100009cb3:	movq	%rsp, %rbp
100009cb6:	leaq	47035(%rip), %rax
100009cbd:	addq	$16, %rax
100009cc1:	movq	%rax, (%rdi)
100009cc4:	movq	8(%rdi), %rdi
100009cc8:	testq	%rdi, %rdi
100009ccb:	je	0x100009cd4
100009ccd:	movq	(%rdi), %rax
100009cd0:	popq	%rbp
100009cd1:	jmpq	*8(%rax)
100009cd4:	popq	%rbp
100009cd5:	retq
100009cd6:	pushq	%rbp
100009cd7:	movq	%rsp, %rbp
100009cda:	pushq	%rbx
100009cdb:	pushq	%rax
100009cdc:	movq	%rdi, %rbx
100009cdf:	leaq	46994(%rip), %rax
100009ce6:	addq	$16, %rax
100009cea:	movq	%rax, (%rdi)
100009ced:	movq	8(%rdi), %rdi
100009cf1:	testq	%rdi, %rdi
100009cf4:	je	0x100009cfc
100009cf6:	movq	(%rdi), %rax
100009cf9:	callq	*8(%rax)
100009cfc:	movq	%rbx, %rdi
100009cff:	addq	$8, %rsp
100009d03:	popq	%rbx
100009d04:	popq	%rbp
100009d05:	jmp	0x10001266c ## symbol stub for: __ZdlPv
100009d0a:	pushq	%rbp
100009d0b:	movq	%rsp, %rbp
100009d0e:	pushq	%r14
100009d10:	pushq	%rbx
100009d11:	movl	$24, %edi
100009d16:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
100009d1b:	movq	%rax, %rbx
100009d1e:	movq	%rax, %rdi
100009d21:	movl	$3, %esi
100009d26:	callq	0x100012558 ## symbol stub for: __ZNSt3__111regex_errorC1ENS_15regex_constants10error_typeE
100009d2b:	movq	45894(%rip), %rsi ## literal pool symbol address: __ZTINSt3__111regex_errorE
100009d32:	movq	45815(%rip), %rdx ## literal pool symbol address: __ZNSt3__111regex_errorD1Ev
100009d39:	movq	%rbx, %rdi
100009d3c:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
100009d41:	movq	%rax, %r14
100009d44:	movq	%rbx, %rdi
100009d47:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
100009d4c:	movq	%r14, %rdi
100009d4f:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100009d54:	pushq	%rbp
100009d55:	movq	%rsp, %rbp
100009d58:	pushq	%rbx
100009d59:	pushq	%rax
100009d5a:	movq	%rsi, %rbx
100009d5d:	cmpq	%rdx, %rsi
100009d60:	je	0x100009dbd
100009d62:	movzbl	(%rbx), %esi
100009d65:	cmpl	$48, %esi
100009d68:	jne	0x100009d76
100009d6a:	xorl	%esi, %esi
100009d6c:	callq	0x10000a2c8
100009d71:	incq	%rbx
100009d74:	jmp	0x100009dbd
100009d76:	leal	-49(%rsi), %eax
100009d79:	cmpb	$8, %al
100009d7b:	ja	0x100009dbd
100009d7d:	incq	%rbx
100009d80:	addl	$-48, %esi
100009d83:	cmpq	%rdx, %rbx
100009d86:	je	0x100009db3
100009d88:	movzbl	(%rbx), %eax
100009d8b:	leal	-48(%rax), %ecx
100009d8e:	cmpb	$9, %cl
100009d91:	ja	0x100009daf
100009d93:	cmpl	$429496729, %esi
100009d99:	jae	0x100009dc7
100009d9b:	leal	(%rsi,%rsi,4), %ecx
100009d9e:	incq	%rbx
100009da1:	leal	(%rax,%rcx,2), %esi
100009da4:	addl	$-48, %esi
100009da7:	cmpq	%rdx, %rbx
100009daa:	jne	0x100009d88
100009dac:	movq	%rdx, %rbx
100009daf:	testl	%esi, %esi
100009db1:	je	0x100009dc7
100009db3:	cmpl	28(%rdi), %esi
100009db6:	ja	0x100009dc7
100009db8:	callq	0x10000a3f4
100009dbd:	movq	%rbx, %rax
100009dc0:	addq	$8, %rsp
100009dc4:	popq	%rbx
100009dc5:	popq	%rbp
100009dc6:	retq
100009dc7:	callq	0x10000a3a9
100009dcc:	pushq	%rbp
100009dcd:	movq	%rsp, %rbp
100009dd0:	pushq	%rbx
100009dd1:	pushq	%rax
100009dd2:	movq	%rsi, %rbx
100009dd5:	cmpq	%rdx, %rsi
100009dd8:	je	0x100009e53
100009dda:	movzbl	(%rbx), %eax
100009ddd:	cmpl	$99, %eax
100009de0:	jg	0x100009df8
100009de2:	cmpl	$68, %eax
100009de5:	je	0x100009e0b
100009de7:	cmpl	$83, %eax
100009dea:	je	0x100009e3b
100009dec:	cmpl	$87, %eax
100009def:	jne	0x100009e53
100009df1:	movl	$1, %esi
100009df6:	jmp	0x100009e20
100009df8:	cmpl	$119, %eax
100009dfb:	je	0x100009e1e
100009dfd:	cmpl	$115, %eax
100009e00:	je	0x100009e42
100009e02:	cmpl	$100, %eax
100009e05:	jne	0x100009e53
100009e07:	xorl	%esi, %esi
100009e09:	jmp	0x100009e10
100009e0b:	movl	$1, %esi
100009e10:	callq	0x10000aace
100009e15:	orb	$4, 161(%rax)
100009e1c:	jmp	0x100009e50
100009e1e:	xorl	%esi, %esi
100009e20:	callq	0x10000aace
100009e25:	orb	$5, 161(%rax)
100009e2c:	movq	%rax, %rdi
100009e2f:	movl	$95, %esi
100009e34:	callq	0x10000ab42
100009e39:	jmp	0x100009e50
100009e3b:	movl	$1, %esi
100009e40:	jmp	0x100009e44
100009e42:	xorl	%esi, %esi
100009e44:	callq	0x10000aace
100009e49:	orb	$64, 161(%rax)
100009e50:	incq	%rbx
100009e53:	movq	%rbx, %rax
100009e56:	addq	$8, %rsp
100009e5a:	popq	%rbx
100009e5b:	popq	%rbp
100009e5c:	retq
100009e5d:	nop
100009e5e:	pushq	%rbp
100009e5f:	movq	%rsp, %rbp
100009e62:	pushq	%rbx
100009e63:	pushq	%rax
100009e64:	movq	%rsi, %rbx
100009e67:	cmpq	%rdx, %rsi
100009e6a:	je	0x10000a27a
100009e70:	movb	(%rbx), %al
100009e72:	movzbl	%al, %esi
100009e75:	cmpl	$101, %esi
100009e78:	jle	0x100009eb9
100009e7a:	leal	-110(%rsi), %r8d
100009e7e:	cmpl	$10, %r8d
100009e82:	ja	0x100009f3d
100009e88:	leaq	1037(%rip), %r9
100009e8f:	movslq	(%r9,%r8,4), %r8
100009e93:	addq	%r9, %r8
100009e96:	jmpq	*%r8
100009e99:	testq	%rcx, %rcx
100009e9c:	je	0x10000a213
100009ea2:	testb	$1, (%rcx)
100009ea5:	jne	0x10000a247
100009eab:	movb	$2, (%rcx)
100009eae:	incq	%rcx
100009eb1:	movq	%rcx, %rax
100009eb4:	jmp	0x10000a253
100009eb9:	cmpl	$48, %esi
100009ebc:	je	0x100009f1d
100009ebe:	cmpl	$99, %esi
100009ec1:	jne	0x10000a14d
100009ec7:	leaq	1(%rbx), %rax
100009ecb:	cmpq	%rdx, %rax
100009ece:	je	0x10000a297
100009ed4:	movb	(%rax), %al
100009ed6:	cmpb	$65, %al
100009ed8:	jl	0x10000a297
100009ede:	cmpb	$91, %al
100009ee0:	setb	%dl
100009ee3:	leal	-97(%rax), %esi
100009ee6:	cmpb	$26, %sil
100009eea:	setb	%sil
100009eee:	orb	%dl, %sil
100009ef1:	cmpb	$1, %sil
100009ef5:	jne	0x10000a297
100009efb:	andb	$31, %al
100009efd:	testq	%rcx, %rcx
100009f00:	je	0x10000a1ae
100009f06:	testb	$1, (%rcx)
100009f09:	jne	0x10000a1d6
100009f0f:	movb	$2, (%rcx)
100009f12:	incq	%rcx
100009f15:	movq	%rcx, %rdx
100009f18:	jmp	0x10000a1e2
100009f1d:	testq	%rcx, %rcx
100009f20:	je	0x10000a1a7
100009f26:	testb	$1, (%rcx)
100009f29:	jne	0x10000a1c0
100009f2f:	movb	$2, (%rcx)
100009f32:	incq	%rcx
100009f35:	movq	%rcx, %rax
100009f38:	jmp	0x10000a1cc
100009f3d:	cmpl	$102, %esi
100009f40:	jne	0x10000a156
100009f46:	testq	%rcx, %rcx
100009f49:	je	0x10000a26d
100009f4f:	testb	$1, (%rcx)
100009f52:	jne	0x10000a284
100009f58:	movb	$2, (%rcx)
100009f5b:	incq	%rcx
100009f5e:	movq	%rcx, %rax
100009f61:	jmp	0x10000a290
100009f66:	leaq	1(%rbx), %rax
100009f6a:	cmpq	%rdx, %rax
100009f6d:	je	0x10000a297
100009f73:	movb	(%rax), %al
100009f75:	movl	%eax, %esi
100009f77:	andb	$-8, %sil
100009f7b:	cmpb	$48, %sil
100009f7f:	sete	%sil
100009f83:	movl	%eax, %r8d
100009f86:	andb	$-2, %r8b
100009f8a:	cmpb	$56, %r8b
100009f8e:	sete	%r8b
100009f92:	orb	%sil, %r8b
100009f95:	movw	$65488, %si
100009f99:	jne	0x100009faf
100009f9b:	orb	$32, %al
100009f9d:	leal	-97(%rax), %r8d
100009fa1:	movw	$65449, %si
100009fa5:	cmpb	$6, %r8b
100009fa9:	jae	0x10000a297
100009faf:	addq	$2, %rbx
100009fb3:	cmpq	%rdx, %rbx
100009fb6:	je	0x10000a297
100009fbc:	movb	(%rbx), %r8b
100009fbf:	movl	%r8d, %r9d
100009fc2:	andb	$-8, %r9b
100009fc6:	cmpb	$48, %r9b
100009fca:	sete	%r9b
100009fce:	movl	%r8d, %r10d
100009fd1:	andb	$-2, %r10b
100009fd5:	cmpb	$56, %r10b
100009fd9:	sete	%r10b
100009fdd:	orb	%r9b, %r10b
100009fe0:	movw	$65488, %r9w
100009fe5:	jne	0x100009ffe
100009fe7:	orb	$32, %r8b
100009feb:	leal	-97(%r8), %r10d
100009fef:	movw	$65449, %r9w
100009ff4:	cmpb	$6, %r10b
100009ff8:	jae	0x10000a297
100009ffe:	movzbl	%al, %eax
10000a001:	movswl	%si, %esi
10000a004:	addl	%eax, %esi
10000a006:	movzbl	%r8b, %r8d
10000a00a:	movswl	%r9w, %eax
10000a00e:	addl	%r8d, %eax
10000a011:	movswl	%si, %esi
10000a014:	shll	$8, %esi
10000a017:	shll	$4, %eax
10000a01a:	addl	%esi, %eax
10000a01c:	jmp	0x10000a080
10000a01e:	testq	%rcx, %rcx
10000a021:	je	0x10000a205
10000a027:	testb	$1, (%rcx)
10000a02a:	jne	0x10000a221
10000a030:	movb	$2, (%rcx)
10000a033:	incq	%rcx
10000a036:	movq	%rcx, %rax
10000a039:	jmp	0x10000a22d
10000a03e:	testq	%rcx, %rcx
10000a041:	je	0x10000a20c
10000a047:	testb	$1, (%rcx)
10000a04a:	jne	0x10000a234
10000a050:	movb	$2, (%rcx)
10000a053:	incq	%rcx
10000a056:	movq	%rcx, %rax
10000a059:	jmp	0x10000a240
10000a05e:	testq	%rcx, %rcx
10000a061:	je	0x10000a21a
10000a067:	testb	$1, (%rcx)
10000a06a:	jne	0x10000a25a
10000a070:	movb	$2, (%rcx)
10000a073:	incq	%rcx
10000a076:	movq	%rcx, %rax
10000a079:	jmp	0x10000a266
10000a07e:	xorl	%eax, %eax
10000a080:	leaq	1(%rbx), %rsi
10000a084:	cmpq	%rdx, %rsi
10000a087:	je	0x10000a297
10000a08d:	movb	(%rsi), %sil
10000a090:	movl	%esi, %r8d
10000a093:	andb	$-8, %r8b
10000a097:	cmpb	$48, %r8b
10000a09b:	sete	%r8b
10000a09f:	movl	%esi, %r9d
10000a0a2:	andb	$-2, %r9b
10000a0a6:	cmpb	$56, %r9b
10000a0aa:	sete	%r9b
10000a0ae:	orb	%r8b, %r9b
10000a0b1:	movw	$65488, %r8w
10000a0b6:	jne	0x10000a0cf
10000a0b8:	orb	$32, %sil
10000a0bc:	leal	-97(%rsi), %r9d
10000a0c0:	movw	$65449, %r8w
10000a0c5:	cmpb	$6, %r9b
10000a0c9:	jae	0x10000a297
10000a0cf:	leaq	2(%rbx), %r9
10000a0d3:	cmpq	%rdx, %r9
10000a0d6:	je	0x10000a297
10000a0dc:	movb	(%r9), %dl
10000a0df:	movl	%edx, %r9d
10000a0e2:	andb	$-8, %r9b
10000a0e6:	cmpb	$48, %r9b
10000a0ea:	sete	%r9b
10000a0ee:	movl	%edx, %r10d
10000a0f1:	andb	$-2, %r10b
10000a0f5:	cmpb	$56, %r10b
10000a0f9:	sete	%r10b
10000a0fd:	orb	%r9b, %r10b
10000a100:	movw	$65488, %r9w
10000a105:	jne	0x10000a11d
10000a107:	orb	$32, %dl
10000a10a:	leal	-97(%rdx), %r10d
10000a10e:	movw	$65449, %r9w
10000a113:	cmpb	$6, %r10b
10000a117:	jae	0x10000a297
10000a11d:	movzbl	%sil, %esi
10000a121:	movswl	%r8w, %r8d
10000a125:	addl	%r8d, %eax
10000a128:	addl	%esi, %eax
10000a12a:	movzbl	%dl, %edx
10000a12d:	movswl	%r9w, %esi
10000a131:	addl	%edx, %esi
10000a133:	shll	$4, %eax
10000a136:	addl	%esi, %eax
10000a138:	testq	%rcx, %rcx
10000a13b:	je	0x10000a182
10000a13d:	testb	$1, (%rcx)
10000a140:	jne	0x10000a18c
10000a142:	movb	$2, (%rcx)
10000a145:	incq	%rcx
10000a148:	movq	%rcx, %rdx
10000a14b:	jmp	0x10000a198
10000a14d:	cmpl	$95, %esi
10000a150:	je	0x10000a297
10000a156:	testb	%al, %al
10000a158:	js	0x10000a16d
10000a15a:	movq	8(%rdi), %rdx
10000a15e:	movq	16(%rdx), %rdx
10000a162:	testb	$5, 1(%rdx,%rsi,4)
10000a167:	jne	0x10000a297
10000a16d:	testq	%rcx, %rcx
10000a170:	je	0x10000a1b8
10000a172:	testb	$1, (%rcx)
10000a175:	jne	0x10000a1f1
10000a177:	movb	$2, (%rcx)
10000a17a:	incq	%rcx
10000a17d:	movq	%rcx, %rdx
10000a180:	jmp	0x10000a1fd
10000a182:	movsbl	%al, %esi
10000a185:	callq	0x10000a2c8
10000a18a:	jmp	0x10000a19e
10000a18c:	movq	16(%rcx), %rdx
10000a190:	movq	$1, 8(%rcx)
10000a198:	movb	%al, (%rdx)
10000a19a:	movb	$0, 1(%rdx)
10000a19e:	addq	$3, %rbx
10000a1a2:	jmp	0x10000a27a
10000a1a7:	xorl	%esi, %esi
10000a1a9:	jmp	0x10000a272
10000a1ae:	movzbl	%al, %esi
10000a1b1:	callq	0x10000a2c8
10000a1b6:	jmp	0x10000a1e8
10000a1b8:	movsbl	%al, %esi
10000a1bb:	jmp	0x10000a272
10000a1c0:	movq	16(%rcx), %rax
10000a1c4:	movq	$1, 8(%rcx)
10000a1cc:	movw	$0, (%rax)
10000a1d1:	jmp	0x10000a277
10000a1d6:	movq	16(%rcx), %rdx
10000a1da:	movq	$1, 8(%rcx)
10000a1e2:	movb	%al, (%rdx)
10000a1e4:	movb	$0, 1(%rdx)
10000a1e8:	addq	$2, %rbx
10000a1ec:	jmp	0x10000a27a
10000a1f1:	movq	16(%rcx), %rdx
10000a1f5:	movq	$1, 8(%rcx)
10000a1fd:	movb	%al, (%rdx)
10000a1ff:	movb	$0, 1(%rdx)
10000a203:	jmp	0x10000a277
10000a205:	movl	$11, %esi
10000a20a:	jmp	0x10000a272
10000a20c:	movl	$9, %esi
10000a211:	jmp	0x10000a272
10000a213:	movl	$10, %esi
10000a218:	jmp	0x10000a272
10000a21a:	movl	$13, %esi
10000a21f:	jmp	0x10000a272
10000a221:	movq	16(%rcx), %rax
10000a225:	movq	$1, 8(%rcx)
10000a22d:	movw	$11, (%rax)
10000a232:	jmp	0x10000a277
10000a234:	movq	16(%rcx), %rax
10000a238:	movq	$1, 8(%rcx)
10000a240:	movw	$9, (%rax)
10000a245:	jmp	0x10000a277
10000a247:	movq	16(%rcx), %rax
10000a24b:	movq	$1, 8(%rcx)
10000a253:	movw	$10, (%rax)
10000a258:	jmp	0x10000a277
10000a25a:	movq	16(%rcx), %rax
10000a25e:	movq	$1, 8(%rcx)
10000a266:	movw	$13, (%rax)
10000a26b:	jmp	0x10000a277
10000a26d:	movl	$12, %esi
10000a272:	callq	0x10000a2c8
10000a277:	incq	%rbx
10000a27a:	movq	%rbx, %rax
10000a27d:	addq	$8, %rsp
10000a281:	popq	%rbx
10000a282:	popq	%rbp
10000a283:	retq
10000a284:	movq	16(%rcx), %rax
10000a288:	movq	$1, 8(%rcx)
10000a290:	movw	$12, (%rax)
10000a295:	jmp	0x10000a277
10000a297:	callq	0x100009d0a
10000a29c:	std
10000a29d:	sti
	.byte 0xff #bad opcode
	.byte 0xff #bad opcode
10000a2a0:	movl	$3137339390, %edx
	.byte 0xfe #bad opcode
	.byte 0xff #bad opcode
	.byte 0xff #bad opcode
10000a2a8:	movl	$3271557118, %edx
10000a2ad:	std
	.byte 0xff #bad opcode
	.byte 0xff #bad opcode
10000a2b0:	movl	$2734686206, %edx
10000a2b5:	std
	.byte 0xff #bad opcode
10000a2b7:	decl	%edx
10000a2b9:	cld
	.byte 0xff #bad opcode
10000a2bb:	incl	-1157627907(%rdx)
	.byte 0xfe #bad opcode
	.byte 0xff #bad opcode
10000a2c3:	jmpq	*%rdx
10000a2c5:	std
	.byte 0xff #bad opcode
10000a2c7:	callq	*72(%rbp)
10000a2ca:	movl	%esp, %ebp
10000a2cc:	pushq	%r15
10000a2ce:	pushq	%r14
10000a2d0:	pushq	%rbx
10000a2d1:	pushq	%rax
10000a2d2:	movl	%esi, %r14d
10000a2d5:	movq	%rdi, %rbx
10000a2d8:	movl	24(%rdi), %eax
10000a2db:	testb	$1, %al
10000a2dd:	jne	0x10000a311
10000a2df:	testb	$8, %al
10000a2e1:	jne	0x10000a337
10000a2e3:	movl	$24, %edi
10000a2e8:	callq	0x100012678 ## symbol stub for: __Znwm
10000a2ed:	movq	56(%rbx), %rcx
10000a2f1:	movq	8(%rcx), %rdx
10000a2f5:	movq	%rdx, 8(%rax)
10000a2f9:	leaq	45984(%rip), %rdx
10000a300:	addq	$16, %rdx
10000a304:	movq	%rdx, (%rax)
10000a307:	movb	%r14b, 16(%rax)
10000a30b:	movq	%rax, 8(%rcx)
10000a30f:	jmp	0x10000a37f
10000a311:	movl	$48, %edi
10000a316:	callq	0x100012678 ## symbol stub for: __Znwm
10000a31b:	movq	%rax, %r15
10000a31e:	movq	56(%rbx), %rax
10000a322:	movq	8(%rax), %rcx
10000a326:	movsbl	%r14b, %edx
10000a32a:	movq	%r15, %rdi
10000a32d:	movq	%rbx, %rsi
10000a330:	callq	0x10000a4be
10000a335:	jmp	0x10000a377
10000a337:	movl	$48, %edi
10000a33c:	callq	0x100012678 ## symbol stub for: __Znwm
10000a341:	movq	%rax, %r15
10000a344:	movq	56(%rbx), %rax
10000a348:	movq	8(%rax), %rax
10000a34c:	movq	%rax, 8(%r15)
10000a350:	leaq	45825(%rip), %rax
10000a357:	addq	$16, %rax
10000a35b:	movq	%rax, (%r15)
10000a35e:	leaq	16(%r15), %rdi
10000a362:	movq	%rbx, %rsi
10000a365:	callq	0x100012612 ## symbol stub for: __ZNSt3__16localeC1ERKS0_
10000a36a:	movups	8(%rbx), %xmm0
10000a36e:	movups	%xmm0, 24(%r15)
10000a373:	movb	%r14b, 40(%r15)
10000a377:	movq	56(%rbx), %rax
10000a37b:	movq	%r15, 8(%rax)
10000a37f:	movq	56(%rbx), %rax
10000a383:	movq	8(%rax), %rax
10000a387:	movq	%rax, 56(%rbx)
10000a38b:	addq	$8, %rsp
10000a38f:	popq	%rbx
10000a390:	popq	%r14
10000a392:	popq	%r15
10000a394:	popq	%rbp
10000a395:	retq
10000a396:	movq	%rax, %rbx
10000a399:	movq	%r15, %rdi
10000a39c:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000a3a1:	movq	%rbx, %rdi
10000a3a4:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000a3a9:	pushq	%rbp
10000a3aa:	movq	%rsp, %rbp
10000a3ad:	pushq	%r14
10000a3af:	pushq	%rbx
10000a3b0:	movl	$24, %edi
10000a3b5:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
10000a3ba:	movq	%rax, %rbx
10000a3bd:	movq	%rax, %rdi
10000a3c0:	movl	$4, %esi
10000a3c5:	callq	0x100012558 ## symbol stub for: __ZNSt3__111regex_errorC1ENS_15regex_constants10error_typeE
10000a3ca:	movq	44199(%rip), %rsi ## literal pool symbol address: __ZTINSt3__111regex_errorE
10000a3d1:	movq	44120(%rip), %rdx ## literal pool symbol address: __ZNSt3__111regex_errorD1Ev
10000a3d8:	movq	%rbx, %rdi
10000a3db:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
10000a3e0:	movq	%rax, %r14
10000a3e3:	movq	%rbx, %rdi
10000a3e6:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
10000a3eb:	movq	%r14, %rdi
10000a3ee:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000a3f3:	nop
10000a3f4:	pushq	%rbp
10000a3f5:	movq	%rsp, %rbp
10000a3f8:	pushq	%r15
10000a3fa:	pushq	%r14
10000a3fc:	pushq	%rbx
10000a3fd:	pushq	%rax
10000a3fe:	movl	%esi, %r14d
10000a401:	movq	%rdi, %rbx
10000a404:	movl	24(%rdi), %eax
10000a407:	testb	$1, %al
10000a409:	jne	0x10000a43d
10000a40b:	testb	$8, %al
10000a40d:	jne	0x10000a45f
10000a40f:	movl	$24, %edi
10000a414:	callq	0x100012678 ## symbol stub for: __Znwm
10000a419:	movq	56(%rbx), %rcx
10000a41d:	movq	8(%rcx), %rdx
10000a421:	movq	%rdx, 8(%rax)
10000a425:	leaq	45900(%rip), %rdx
10000a42c:	addq	$16, %rdx
10000a430:	movq	%rdx, (%rax)
10000a433:	movl	%r14d, 16(%rax)
10000a437:	movq	%rax, 8(%rcx)
10000a43b:	jmp	0x10000a4a7
10000a43d:	movl	$48, %edi
10000a442:	callq	0x100012678 ## symbol stub for: __Znwm
10000a447:	movq	%rax, %r15
10000a44a:	movq	56(%rbx), %rax
10000a44e:	movq	8(%rax), %rax
10000a452:	movq	%rax, 8(%r15)
10000a456:	leaq	45707(%rip), %rax
10000a45d:	jmp	0x10000a47f
10000a45f:	movl	$48, %edi
10000a464:	callq	0x100012678 ## symbol stub for: __Znwm
10000a469:	movq	%rax, %r15
10000a46c:	movq	56(%rbx), %rax
10000a470:	movq	8(%rax), %rax
10000a474:	movq	%rax, 8(%r15)
10000a478:	leaq	45745(%rip), %rax
10000a47f:	addq	$16, %rax
10000a483:	movq	%rax, (%r15)
10000a486:	leaq	16(%r15), %rdi
10000a48a:	movq	%rbx, %rsi
10000a48d:	callq	0x100012612 ## symbol stub for: __ZNSt3__16localeC1ERKS0_
10000a492:	movups	8(%rbx), %xmm0
10000a496:	movups	%xmm0, 24(%r15)
10000a49b:	movl	%r14d, 40(%r15)
10000a49f:	movq	56(%rbx), %rax
10000a4a3:	movq	%r15, 8(%rax)
10000a4a7:	movq	56(%rbx), %rax
10000a4ab:	movq	8(%rax), %rax
10000a4af:	movq	%rax, 56(%rbx)
10000a4b3:	addq	$8, %rsp
10000a4b7:	popq	%rbx
10000a4b8:	popq	%r14
10000a4ba:	popq	%r15
10000a4bc:	popq	%rbp
10000a4bd:	retq
10000a4be:	pushq	%rbp
10000a4bf:	movq	%rsp, %rbp
10000a4c2:	pushq	%r15
10000a4c4:	pushq	%r14
10000a4c6:	pushq	%r12
10000a4c8:	pushq	%rbx
10000a4c9:	movl	%edx, %r15d
10000a4cc:	movq	%rsi, %r12
10000a4cf:	movq	%rdi, %rbx
10000a4d2:	movq	%rcx, 8(%rdi)
10000a4d6:	leaq	45363(%rip), %rax
10000a4dd:	addq	$16, %rax
10000a4e1:	movq	%rax, (%rdi)
10000a4e4:	leaq	16(%rdi), %r14
10000a4e8:	movq	%r14, %rdi
10000a4eb:	callq	0x100012612 ## symbol stub for: __ZNSt3__16localeC1ERKS0_
10000a4f0:	movups	8(%r12), %xmm0
10000a4f6:	movups	%xmm0, 24(%rbx)
10000a4fa:	movq	8(%r12), %rdi
10000a4ff:	movq	(%rdi), %rax
10000a502:	movl	%r15d, %esi
10000a505:	callq	*40(%rax)
10000a508:	movb	%al, 40(%rbx)
10000a50b:	popq	%rbx
10000a50c:	popq	%r12
10000a50e:	popq	%r14
10000a510:	popq	%r15
10000a512:	popq	%rbp
10000a513:	retq
10000a514:	movq	%rax, %r15
10000a517:	movq	%r14, %rdi
10000a51a:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
10000a51f:	leaq	44882(%rip), %rax
10000a526:	addq	$16, %rax
10000a52a:	movq	%rax, (%rbx)
10000a52d:	movq	8(%rbx), %rdi
10000a531:	testq	%rdi, %rdi
10000a534:	je	0x10000a53c
10000a536:	movq	(%rdi), %rax
10000a539:	callq	*8(%rax)
10000a53c:	movq	%r15, %rdi
10000a53f:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000a544:	pushq	%rbp
10000a545:	movq	%rsp, %rbp
10000a548:	pushq	%rbx
10000a549:	pushq	%rax
10000a54a:	movq	%rdi, %rbx
10000a54d:	leaq	45244(%rip), %rax
10000a554:	addq	$16, %rax
10000a558:	movq	%rax, (%rdi)
10000a55b:	addq	$16, %rdi
10000a55f:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
10000a564:	leaq	44813(%rip), %rax
10000a56b:	addq	$16, %rax
10000a56f:	movq	%rax, (%rbx)
10000a572:	movq	8(%rbx), %rdi
10000a576:	testq	%rdi, %rdi
10000a579:	je	0x10000a587
10000a57b:	movq	(%rdi), %rax
10000a57e:	addq	$8, %rsp
10000a582:	popq	%rbx
10000a583:	popq	%rbp
10000a584:	jmpq	*8(%rax)
10000a587:	addq	$8, %rsp
10000a58b:	popq	%rbx
10000a58c:	popq	%rbp
10000a58d:	retq
10000a58e:	pushq	%rbp
10000a58f:	movq	%rsp, %rbp
10000a592:	pushq	%rbx
10000a593:	pushq	%rax
10000a594:	movq	%rdi, %rbx
10000a597:	leaq	45170(%rip), %rax
10000a59e:	addq	$16, %rax
10000a5a2:	movq	%rax, (%rdi)
10000a5a5:	addq	$16, %rdi
10000a5a9:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
10000a5ae:	leaq	44739(%rip), %rax
10000a5b5:	addq	$16, %rax
10000a5b9:	movq	%rax, (%rbx)
10000a5bc:	movq	8(%rbx), %rdi
10000a5c0:	testq	%rdi, %rdi
10000a5c3:	je	0x10000a5cb
10000a5c5:	movq	(%rdi), %rax
10000a5c8:	callq	*8(%rax)
10000a5cb:	movq	%rbx, %rdi
10000a5ce:	addq	$8, %rsp
10000a5d2:	popq	%rbx
10000a5d3:	popq	%rbp
10000a5d4:	jmp	0x10001266c ## symbol stub for: __ZdlPv
10000a5d9:	nop
10000a5da:	pushq	%rbp
10000a5db:	movq	%rsp, %rbp
10000a5de:	pushq	%r14
10000a5e0:	pushq	%rbx
10000a5e1:	movq	%rsi, %rbx
10000a5e4:	movq	16(%rsi), %rax
10000a5e8:	cmpq	24(%rsi), %rax
10000a5ec:	je	0x10000a614
10000a5ee:	movq	%rdi, %r14
10000a5f1:	movsbl	(%rax), %esi
10000a5f4:	movq	24(%rdi), %rdi
10000a5f8:	movq	(%rdi), %rax
10000a5fb:	callq	*40(%rax)
10000a5fe:	cmpb	40(%r14), %al
10000a602:	jne	0x10000a614
10000a604:	movl	$4294966301, (%rbx)
10000a60a:	incq	16(%rbx)
10000a60e:	movq	8(%r14), %rax
10000a612:	jmp	0x10000a61c
10000a614:	movl	$4294966303, (%rbx)
10000a61a:	xorl	%eax, %eax
10000a61c:	movq	%rax, 80(%rbx)
10000a620:	popq	%rbx
10000a621:	popq	%r14
10000a623:	popq	%rbp
10000a624:	retq
10000a625:	nop
10000a626:	pushq	%rbp
10000a627:	movq	%rsp, %rbp
10000a62a:	pushq	%rbx
10000a62b:	pushq	%rax
10000a62c:	movq	%rdi, %rbx
10000a62f:	leaq	45090(%rip), %rax
10000a636:	addq	$16, %rax
10000a63a:	movq	%rax, (%rdi)
10000a63d:	addq	$16, %rdi
10000a641:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
10000a646:	leaq	44587(%rip), %rax
10000a64d:	addq	$16, %rax
10000a651:	movq	%rax, (%rbx)
10000a654:	movq	8(%rbx), %rdi
10000a658:	testq	%rdi, %rdi
10000a65b:	je	0x10000a669
10000a65d:	movq	(%rdi), %rax
10000a660:	addq	$8, %rsp
10000a664:	popq	%rbx
10000a665:	popq	%rbp
10000a666:	jmpq	*8(%rax)
10000a669:	addq	$8, %rsp
10000a66d:	popq	%rbx
10000a66e:	popq	%rbp
10000a66f:	retq
10000a670:	pushq	%rbp
10000a671:	movq	%rsp, %rbp
10000a674:	pushq	%rbx
10000a675:	pushq	%rax
10000a676:	movq	%rdi, %rbx
10000a679:	leaq	45016(%rip), %rax
10000a680:	addq	$16, %rax
10000a684:	movq	%rax, (%rdi)
10000a687:	addq	$16, %rdi
10000a68b:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
10000a690:	leaq	44513(%rip), %rax
10000a697:	addq	$16, %rax
10000a69b:	movq	%rax, (%rbx)
10000a69e:	movq	8(%rbx), %rdi
10000a6a2:	testq	%rdi, %rdi
10000a6a5:	je	0x10000a6ad
10000a6a7:	movq	(%rdi), %rax
10000a6aa:	callq	*8(%rax)
10000a6ad:	movq	%rbx, %rdi
10000a6b0:	addq	$8, %rsp
10000a6b4:	popq	%rbx
10000a6b5:	popq	%rbp
10000a6b6:	jmp	0x10001266c ## symbol stub for: __ZdlPv
10000a6bb:	nop
10000a6bc:	pushq	%rbp
10000a6bd:	movq	%rsp, %rbp
10000a6c0:	movq	16(%rsi), %rax
10000a6c4:	cmpq	24(%rsi), %rax
10000a6c8:	je	0x10000a6e4
10000a6ca:	movb	(%rax), %cl
10000a6cc:	cmpb	40(%rdi), %cl
10000a6cf:	jne	0x10000a6e4
10000a6d1:	movl	$4294966301, (%rsi)
10000a6d7:	incq	%rax
10000a6da:	movq	%rax, 16(%rsi)
10000a6de:	movq	8(%rdi), %rax
10000a6e2:	jmp	0x10000a6ec
10000a6e4:	movl	$4294966303, (%rsi)
10000a6ea:	xorl	%eax, %eax
10000a6ec:	movq	%rax, 80(%rsi)
10000a6f0:	popq	%rbp
10000a6f1:	retq
10000a6f2:	pushq	%rbp
10000a6f3:	movq	%rsp, %rbp
10000a6f6:	leaq	44411(%rip), %rax
10000a6fd:	addq	$16, %rax
10000a701:	movq	%rax, (%rdi)
10000a704:	movq	8(%rdi), %rdi
10000a708:	testq	%rdi, %rdi
10000a70b:	je	0x10000a714
10000a70d:	movq	(%rdi), %rax
10000a710:	popq	%rbp
10000a711:	jmpq	*8(%rax)
10000a714:	popq	%rbp
10000a715:	retq
10000a716:	pushq	%rbp
10000a717:	movq	%rsp, %rbp
10000a71a:	pushq	%rbx
10000a71b:	pushq	%rax
10000a71c:	movq	%rdi, %rbx
10000a71f:	leaq	44370(%rip), %rax
10000a726:	addq	$16, %rax
10000a72a:	movq	%rax, (%rdi)
10000a72d:	movq	8(%rdi), %rdi
10000a731:	testq	%rdi, %rdi
10000a734:	je	0x10000a73c
10000a736:	movq	(%rdi), %rax
10000a739:	callq	*8(%rax)
10000a73c:	movq	%rbx, %rdi
10000a73f:	addq	$8, %rsp
10000a743:	popq	%rbx
10000a744:	popq	%rbp
10000a745:	jmp	0x10001266c ## symbol stub for: __ZdlPv
10000a74a:	pushq	%rbp
10000a74b:	movq	%rsp, %rbp
10000a74e:	movq	16(%rsi), %rax
10000a752:	cmpq	24(%rsi), %rax
10000a756:	je	0x10000a772
10000a758:	movb	(%rax), %cl
10000a75a:	cmpb	16(%rdi), %cl
10000a75d:	jne	0x10000a772
10000a75f:	movl	$4294966301, (%rsi)
10000a765:	incq	%rax
10000a768:	movq	%rax, 16(%rsi)
10000a76c:	movq	8(%rdi), %rax
10000a770:	jmp	0x10000a77a
10000a772:	movl	$4294966303, (%rsi)
10000a778:	xorl	%eax, %eax
10000a77a:	movq	%rax, 80(%rsi)
10000a77e:	popq	%rbp
10000a77f:	retq
10000a780:	pushq	%rbp
10000a781:	movq	%rsp, %rbp
10000a784:	pushq	%rbx
10000a785:	pushq	%rax
10000a786:	movq	%rdi, %rbx
10000a789:	leaq	44888(%rip), %rax
10000a790:	addq	$16, %rax
10000a794:	movq	%rax, (%rdi)
10000a797:	addq	$16, %rdi
10000a79b:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
10000a7a0:	leaq	44241(%rip), %rax
10000a7a7:	addq	$16, %rax
10000a7ab:	movq	%rax, (%rbx)
10000a7ae:	movq	8(%rbx), %rdi
10000a7b2:	testq	%rdi, %rdi
10000a7b5:	je	0x10000a7c3
10000a7b7:	movq	(%rdi), %rax
10000a7ba:	addq	$8, %rsp
10000a7be:	popq	%rbx
10000a7bf:	popq	%rbp
10000a7c0:	jmpq	*8(%rax)
10000a7c3:	addq	$8, %rsp
10000a7c7:	popq	%rbx
10000a7c8:	popq	%rbp
10000a7c9:	retq
10000a7ca:	pushq	%rbp
10000a7cb:	movq	%rsp, %rbp
10000a7ce:	pushq	%rbx
10000a7cf:	pushq	%rax
10000a7d0:	movq	%rdi, %rbx
10000a7d3:	leaq	44814(%rip), %rax
10000a7da:	addq	$16, %rax
10000a7de:	movq	%rax, (%rdi)
10000a7e1:	addq	$16, %rdi
10000a7e5:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
10000a7ea:	leaq	44167(%rip), %rax
10000a7f1:	addq	$16, %rax
10000a7f5:	movq	%rax, (%rbx)
10000a7f8:	movq	8(%rbx), %rdi
10000a7fc:	testq	%rdi, %rdi
10000a7ff:	je	0x10000a807
10000a801:	movq	(%rdi), %rax
10000a804:	callq	*8(%rax)
10000a807:	movq	%rbx, %rdi
10000a80a:	addq	$8, %rsp
10000a80e:	popq	%rbx
10000a80f:	popq	%rbp
10000a810:	jmp	0x10001266c ## symbol stub for: __ZdlPv
10000a815:	nop
10000a816:	pushq	%rbp
10000a817:	movq	%rsp, %rbp
10000a81a:	pushq	%r15
10000a81c:	pushq	%r14
10000a81e:	pushq	%r13
10000a820:	pushq	%r12
10000a822:	pushq	%rbx
10000a823:	pushq	%rax
10000a824:	movq	%rsi, %rbx
10000a827:	movl	40(%rdi), %ecx
10000a82a:	decl	%ecx
10000a82c:	movq	32(%rsi), %rax
10000a830:	leaq	(%rcx,%rcx,2), %rcx
10000a834:	cmpb	$1, 16(%rax,%rcx,8)
10000a839:	jne	0x10000a85a
10000a83b:	leaq	(%rax,%rcx,8), %rax
10000a83f:	movq	8(%rax), %r12
10000a843:	movq	%rax, -48(%rbp)
10000a847:	subq	(%rax), %r12
10000a84a:	movq	16(%rbx), %rax
10000a84e:	movq	24(%rbx), %rcx
10000a852:	subq	%rax, %rcx
10000a855:	cmpq	%r12, %rcx
10000a858:	jge	0x10000a875
10000a85a:	movl	$4294966303, (%rbx)
10000a860:	xorl	%eax, %eax
10000a862:	movq	%rax, 80(%rbx)
10000a866:	addq	$8, %rsp
10000a86a:	popq	%rbx
10000a86b:	popq	%r12
10000a86d:	popq	%r13
10000a86f:	popq	%r14
10000a871:	popq	%r15
10000a873:	popq	%rbp
10000a874:	retq
10000a875:	movq	%rdi, %r14
10000a878:	testq	%r12, %r12
10000a87b:	jle	0x10000a8bd
10000a87d:	xorl	%r13d, %r13d
10000a880:	movq	-48(%rbp), %rax
10000a884:	movq	(%rax), %rax
10000a887:	movsbl	(%rax,%r13), %esi
10000a88c:	movq	24(%r14), %rdi
10000a890:	movq	(%rdi), %rax
10000a893:	callq	*40(%rax)
10000a896:	movl	%eax, %r15d
10000a899:	movq	16(%rbx), %rax
10000a89d:	movsbl	(%rax,%r13), %esi
10000a8a2:	movq	24(%r14), %rdi
10000a8a6:	movq	(%rdi), %rax
10000a8a9:	callq	*40(%rax)
10000a8ac:	cmpb	%al, %r15b
10000a8af:	jne	0x10000a85a
10000a8b1:	incq	%r13
10000a8b4:	cmpq	%r13, %r12
10000a8b7:	jne	0x10000a880
10000a8b9:	movq	16(%rbx), %rax
10000a8bd:	movl	$4294966302, (%rbx)
10000a8c3:	addq	%r12, %rax
10000a8c6:	movq	%rax, 16(%rbx)
10000a8ca:	movq	8(%r14), %rax
10000a8ce:	jmp	0x10000a862
10000a8d0:	pushq	%rbp
10000a8d1:	movq	%rsp, %rbp
10000a8d4:	pushq	%rbx
10000a8d5:	pushq	%rax
10000a8d6:	movq	%rdi, %rbx
10000a8d9:	leaq	44624(%rip), %rax
10000a8e0:	addq	$16, %rax
10000a8e4:	movq	%rax, (%rdi)
10000a8e7:	addq	$16, %rdi
10000a8eb:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
10000a8f0:	leaq	43905(%rip), %rax
10000a8f7:	addq	$16, %rax
10000a8fb:	movq	%rax, (%rbx)
10000a8fe:	movq	8(%rbx), %rdi
10000a902:	testq	%rdi, %rdi
10000a905:	je	0x10000a913
10000a907:	movq	(%rdi), %rax
10000a90a:	addq	$8, %rsp
10000a90e:	popq	%rbx
10000a90f:	popq	%rbp
10000a910:	jmpq	*8(%rax)
10000a913:	addq	$8, %rsp
10000a917:	popq	%rbx
10000a918:	popq	%rbp
10000a919:	retq
10000a91a:	pushq	%rbp
10000a91b:	movq	%rsp, %rbp
10000a91e:	pushq	%rbx
10000a91f:	pushq	%rax
10000a920:	movq	%rdi, %rbx
10000a923:	leaq	44550(%rip), %rax
10000a92a:	addq	$16, %rax
10000a92e:	movq	%rax, (%rdi)
10000a931:	addq	$16, %rdi
10000a935:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
10000a93a:	leaq	43831(%rip), %rax
10000a941:	addq	$16, %rax
10000a945:	movq	%rax, (%rbx)
10000a948:	movq	8(%rbx), %rdi
10000a94c:	testq	%rdi, %rdi
10000a94f:	je	0x10000a957
10000a951:	movq	(%rdi), %rax
10000a954:	callq	*8(%rax)
10000a957:	movq	%rbx, %rdi
10000a95a:	addq	$8, %rsp
10000a95e:	popq	%rbx
10000a95f:	popq	%rbp
10000a960:	jmp	0x10001266c ## symbol stub for: __ZdlPv
10000a965:	nop
10000a966:	pushq	%rbp
10000a967:	movq	%rsp, %rbp
10000a96a:	movl	40(%rdi), %ecx
10000a96d:	decl	%ecx
10000a96f:	movq	32(%rsi), %rax
10000a973:	leaq	(%rcx,%rcx,2), %rcx
10000a977:	cmpb	$1, 16(%rax,%rcx,8)
10000a97c:	jne	0x10000a99c
10000a97e:	leaq	(%rax,%rcx,8), %rax
10000a982:	movq	(%rax), %rdx
10000a985:	movq	8(%rax), %rax
10000a989:	subq	%rdx, %rax
10000a98c:	movq	16(%rsi), %rcx
10000a990:	movq	24(%rsi), %r8
10000a994:	subq	%rcx, %r8
10000a997:	cmpq	%rax, %r8
10000a99a:	jge	0x10000a9aa
10000a99c:	movl	$4294966303, (%rsi)
10000a9a2:	xorl	%eax, %eax
10000a9a4:	movq	%rax, 80(%rsi)
10000a9a8:	popq	%rbp
10000a9a9:	retq
10000a9aa:	testq	%rax, %rax
10000a9ad:	jle	0x10000a9c4
10000a9af:	xorl	%r8d, %r8d
10000a9b2:	movb	(%rdx,%r8), %r9b
10000a9b6:	cmpb	(%rcx,%r8), %r9b
10000a9ba:	jne	0x10000a99c
10000a9bc:	incq	%r8
10000a9bf:	cmpq	%r8, %rax
10000a9c2:	jne	0x10000a9b2
10000a9c4:	movl	$4294966302, (%rsi)
10000a9ca:	addq	%rax, %rcx
10000a9cd:	movq	%rcx, 16(%rsi)
10000a9d1:	movq	8(%rdi), %rax
10000a9d5:	jmp	0x10000a9a4
10000a9d7:	nop
10000a9d8:	pushq	%rbp
10000a9d9:	movq	%rsp, %rbp
10000a9dc:	leaq	43669(%rip), %rax
10000a9e3:	addq	$16, %rax
10000a9e7:	movq	%rax, (%rdi)
10000a9ea:	movq	8(%rdi), %rdi
10000a9ee:	testq	%rdi, %rdi
10000a9f1:	je	0x10000a9fa
10000a9f3:	movq	(%rdi), %rax
10000a9f6:	popq	%rbp
10000a9f7:	jmpq	*8(%rax)
10000a9fa:	popq	%rbp
10000a9fb:	retq
10000a9fc:	pushq	%rbp
10000a9fd:	movq	%rsp, %rbp
10000aa00:	pushq	%rbx
10000aa01:	pushq	%rax
10000aa02:	movq	%rdi, %rbx
10000aa05:	leaq	43628(%rip), %rax
10000aa0c:	addq	$16, %rax
10000aa10:	movq	%rax, (%rdi)
10000aa13:	movq	8(%rdi), %rdi
10000aa17:	testq	%rdi, %rdi
10000aa1a:	je	0x10000aa22
10000aa1c:	movq	(%rdi), %rax
10000aa1f:	callq	*8(%rax)
10000aa22:	movq	%rbx, %rdi
10000aa25:	addq	$8, %rsp
10000aa29:	popq	%rbx
10000aa2a:	popq	%rbp
10000aa2b:	jmp	0x10001266c ## symbol stub for: __ZdlPv
10000aa30:	pushq	%rbp
10000aa31:	movq	%rsp, %rbp
10000aa34:	pushq	%r15
10000aa36:	pushq	%r14
10000aa38:	pushq	%r12
10000aa3a:	pushq	%rbx
10000aa3b:	movq	%rsi, %rbx
10000aa3e:	movl	16(%rdi), %ecx
10000aa41:	movq	32(%rsi), %rax
10000aa45:	movq	40(%rsi), %rdx
10000aa49:	subq	%rax, %rdx
10000aa4c:	sarq	$3, %rdx
10000aa50:	movabsq	$-6148914691236517205, %rsi
10000aa5a:	imulq	%rdx, %rsi
10000aa5e:	cmpq	%rcx, %rsi
10000aa61:	jb	0x10000aac8
10000aa63:	decl	%ecx
10000aa65:	leaq	(%rcx,%rcx,2), %rcx
10000aa69:	cmpb	$1, 16(%rax,%rcx,8)
10000aa6e:	jne	0x10000aaa0
10000aa70:	movq	%rdi, %r14
10000aa73:	leaq	(%rax,%rcx,8), %rax
10000aa77:	movq	(%rax), %rdi
10000aa7a:	movq	8(%rax), %r15
10000aa7e:	subq	%rdi, %r15
10000aa81:	movq	16(%rbx), %r12
10000aa85:	movq	24(%rbx), %rax
10000aa89:	subq	%r12, %rax
10000aa8c:	cmpq	%r15, %rax
10000aa8f:	jl	0x10000aaa0
10000aa91:	movq	%r12, %rsi
10000aa94:	movq	%r15, %rdx
10000aa97:	callq	0x100012738 ## symbol stub for: _memcmp
10000aa9c:	testl	%eax, %eax
10000aa9e:	je	0x10000aab5
10000aaa0:	movl	$4294966303, (%rbx)
10000aaa6:	xorl	%eax, %eax
10000aaa8:	movq	%rax, 80(%rbx)
10000aaac:	popq	%rbx
10000aaad:	popq	%r12
10000aaaf:	popq	%r14
10000aab1:	popq	%r15
10000aab3:	popq	%rbp
10000aab4:	retq
10000aab5:	movl	$4294966302, (%rbx)
10000aabb:	addq	%r15, %r12
10000aabe:	movq	%r12, 16(%rbx)
10000aac2:	movq	8(%r14), %rax
10000aac6:	jmp	0x10000aaa8
10000aac8:	callq	0x10000a3a9
10000aacd:	nop
10000aace:	pushq	%rbp
10000aacf:	movq	%rsp, %rbp
10000aad2:	pushq	%r15
10000aad4:	pushq	%r14
10000aad6:	pushq	%rbx
10000aad7:	pushq	%rax
10000aad8:	movl	%esi, %r15d
10000aadb:	movq	%rdi, %r14
10000aade:	movl	$176, %edi
10000aae3:	callq	0x100012678 ## symbol stub for: __Znwm
10000aae8:	movq	%rax, %rbx
10000aaeb:	movq	56(%r14), %rax
10000aaef:	movq	8(%rax), %rdx
10000aaf3:	movl	24(%r14), %r9d
10000aaf7:	movl	%r9d, %r8d
10000aafa:	andl	$1, %r8d
10000aafe:	andl	$8, %r9d
10000ab02:	shrl	$3, %r9d
10000ab06:	movq	%rbx, %rdi
10000ab09:	movq	%r14, %rsi
10000ab0c:	movl	%r15d, %ecx
10000ab0f:	callq	0x10000aba4
10000ab14:	movq	56(%r14), %rax
10000ab18:	movq	%rbx, 8(%rax)
10000ab1c:	movq	%rbx, 56(%r14)
10000ab20:	movq	%rbx, %rax
10000ab23:	addq	$8, %rsp
10000ab27:	popq	%rbx
10000ab28:	popq	%r14
10000ab2a:	popq	%r15
10000ab2c:	popq	%rbp
10000ab2d:	retq
10000ab2e:	movq	%rax, %r14
10000ab31:	movq	%rbx, %rdi
10000ab34:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000ab39:	movq	%r14, %rdi
10000ab3c:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000ab41:	nop
10000ab42:	pushq	%rbp
10000ab43:	movq	%rsp, %rbp
10000ab46:	pushq	%rbx
10000ab47:	pushq	%rax
10000ab48:	movq	%rdi, %rbx
10000ab4b:	movb	%sil, -9(%rbp)
10000ab4f:	cmpb	$1, 169(%rdi)
10000ab56:	jne	0x10000ab75
10000ab58:	movq	24(%rbx), %rdi
10000ab5c:	addq	$40, %rbx
10000ab60:	movq	(%rdi), %rax
10000ab63:	movsbl	%sil, %esi
10000ab67:	callq	*40(%rax)
10000ab6a:	leaq	-11(%rbp), %rsi
10000ab6e:	movb	%al, (%rsi)
10000ab70:	movq	%rbx, %rdi
10000ab73:	jmp	0x10000ab8c
10000ab75:	leaq	40(%rbx), %rdi
10000ab79:	cmpb	$1, 170(%rbx)
10000ab80:	jne	0x10000ab93
10000ab82:	leaq	-10(%rbp), %rax
10000ab86:	movb	%sil, (%rax)
10000ab89:	movq	%rax, %rsi
10000ab8c:	callq	0x10000ba40
10000ab91:	jmp	0x10000ab9c
10000ab93:	leaq	-9(%rbp), %rsi
10000ab97:	callq	0x10000bb18
10000ab9c:	addq	$8, %rsp
10000aba0:	popq	%rbx
10000aba1:	popq	%rbp
10000aba2:	retq
10000aba3:	nop
10000aba4:	pushq	%rbp
10000aba5:	movq	%rsp, %rbp
10000aba8:	pushq	%r15
10000abaa:	pushq	%r14
10000abac:	pushq	%r13
10000abae:	pushq	%r12
10000abb0:	pushq	%rbx
10000abb1:	subq	$56, %rsp
10000abb5:	movl	%r9d, -48(%rbp)
10000abb9:	movl	%r8d, %r15d
10000abbc:	movl	%ecx, %r13d
10000abbf:	movq	%rsi, %r14
10000abc2:	movq	%rdi, %rbx
10000abc5:	movq	%rdx, 8(%rdi)
10000abc9:	leaq	44016(%rip), %rax
10000abd0:	addq	$16, %rax
10000abd4:	movq	%rax, (%rdi)
10000abd7:	leaq	16(%rdi), %r12
10000abdb:	movq	%r12, %rdi
10000abde:	callq	0x100012612 ## symbol stub for: __ZNSt3__16localeC1ERKS0_
10000abe3:	movups	8(%r14), %xmm0
10000abe8:	movups	%xmm0, 24(%rbx)
10000abec:	leaq	40(%rbx), %rax
10000abf0:	movq	%rax, -96(%rbp)
10000abf4:	leaq	88(%rbx), %rax
10000abf8:	movq	%rax, -88(%rbp)
10000abfc:	xorps	%xmm0, %xmm0
10000abff:	movups	%xmm0, 40(%rbx)
10000ac03:	movups	%xmm0, 56(%rbx)
10000ac07:	movups	%xmm0, 72(%rbx)
10000ac0b:	movups	%xmm0, 88(%rbx)
10000ac0f:	movups	%xmm0, 104(%rbx)
10000ac13:	movups	%xmm0, 120(%rbx)
10000ac17:	movups	%xmm0, 136(%rbx)
10000ac1e:	movups	%xmm0, 152(%rbx)
10000ac25:	movb	%r13b, 168(%rbx)
10000ac2c:	movb	%r15b, 169(%rbx)
10000ac33:	movl	-48(%rbp), %eax
10000ac36:	movb	%al, 170(%rbx)
10000ac3c:	leaq	-56(%rbp), %r14
10000ac40:	movq	%r14, %rdi
10000ac43:	movq	%r12, %rsi
10000ac46:	callq	0x100012612 ## symbol stub for: __ZNSt3__16localeC1ERKS0_
10000ac4b:	leaq	-80(%rbp), %rdi
10000ac4f:	movq	%r14, %rsi
10000ac52:	callq	0x100012528 ## symbol stub for: __ZNKSt3__16locale4nameEv
10000ac57:	movb	-80(%rbp), %al
10000ac5a:	movb	$1, %r14b
10000ac5d:	testb	$1, %al
10000ac5f:	jne	0x10000ac6f
10000ac61:	cmpb	$2, %al
10000ac63:	jne	0x10000ac8a
10000ac65:	cmpb	$67, -79(%rbp)
10000ac69:	setne	%r14b
10000ac6d:	jmp	0x10000ac8a
10000ac6f:	cmpq	$1, -72(%rbp)
10000ac74:	jne	0x10000ac81
10000ac76:	movq	-64(%rbp), %rax
10000ac7a:	cmpb	$67, (%rax)
10000ac7d:	setne	%r14b
10000ac81:	movq	-64(%rbp), %rdi
10000ac85:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000ac8a:	leaq	-56(%rbp), %rdi
10000ac8e:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
10000ac93:	movb	%r14b, 171(%rbx)
10000ac9a:	addq	$56, %rsp
10000ac9e:	popq	%rbx
10000ac9f:	popq	%r12
10000aca1:	popq	%r13
10000aca3:	popq	%r14
10000aca5:	popq	%r15
10000aca7:	popq	%rbp
10000aca8:	retq
10000aca9:	movq	-88(%rbp), %r15
10000acad:	movq	-96(%rbp), %r13
10000acb1:	movq	%rax, -48(%rbp)
10000acb5:	leaq	136(%rbx), %r14
10000acbc:	leaq	-56(%rbp), %rdi
10000acc0:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
10000acc5:	leaq	-80(%rbp), %rdi
10000acc9:	movq	%r14, (%rdi)
10000accc:	callq	0x10000582e
10000acd1:	movq	112(%rbx), %rdi
10000acd5:	testq	%rdi, %rdi
10000acd8:	je	0x10000ace3
10000acda:	movq	%rdi, 120(%rbx)
10000acde:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000ace3:	leaq	-80(%rbp), %rdi
10000ace7:	movq	%r15, (%rdi)
10000acea:	callq	0x10000b5dc
10000acef:	movq	64(%rbx), %rdi
10000acf3:	testq	%rdi, %rdi
10000acf6:	je	0x10000ad01
10000acf8:	movq	%rdi, 72(%rbx)
10000acfc:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000ad01:	movq	(%r13), %rdi
10000ad05:	testq	%rdi, %rdi
10000ad08:	je	0x10000ad13
10000ad0a:	movq	%rdi, 48(%rbx)
10000ad0e:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000ad13:	movq	%r12, %rdi
10000ad16:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
10000ad1b:	leaq	42838(%rip), %rax
10000ad22:	addq	$16, %rax
10000ad26:	movq	%rax, (%rbx)
10000ad29:	movq	8(%rbx), %rdi
10000ad2d:	testq	%rdi, %rdi
10000ad30:	je	0x10000ad38
10000ad32:	movq	(%rdi), %rax
10000ad35:	callq	*8(%rax)
10000ad38:	movq	-48(%rbp), %rdi
10000ad3c:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000ad41:	nop
10000ad42:	pushq	%rbp
10000ad43:	movq	%rsp, %rbp
10000ad46:	pushq	%rbx
10000ad47:	pushq	%rax
10000ad48:	movq	%rdi, %rbx
10000ad4b:	leaq	43630(%rip), %rax
10000ad52:	addq	$16, %rax
10000ad56:	movq	%rax, (%rdi)
10000ad59:	leaq	136(%rdi), %rax
10000ad60:	leaq	-16(%rbp), %rdi
10000ad64:	movq	%rax, (%rdi)
10000ad67:	callq	0x10000582e
10000ad6c:	movq	112(%rbx), %rdi
10000ad70:	testq	%rdi, %rdi
10000ad73:	je	0x10000ad7e
10000ad75:	movq	%rdi, 120(%rbx)
10000ad79:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000ad7e:	leaq	88(%rbx), %rax
10000ad82:	leaq	-16(%rbp), %rdi
10000ad86:	movq	%rax, (%rdi)
10000ad89:	callq	0x10000b5dc
10000ad8e:	movq	64(%rbx), %rdi
10000ad92:	testq	%rdi, %rdi
10000ad95:	je	0x10000ada0
10000ad97:	movq	%rdi, 72(%rbx)
10000ad9b:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000ada0:	movq	40(%rbx), %rdi
10000ada4:	testq	%rdi, %rdi
10000ada7:	je	0x10000adb2
10000ada9:	movq	%rdi, 48(%rbx)
10000adad:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000adb2:	leaq	16(%rbx), %rdi
10000adb6:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
10000adbb:	leaq	42678(%rip), %rax
10000adc2:	addq	$16, %rax
10000adc6:	movq	%rax, (%rbx)
10000adc9:	movq	8(%rbx), %rdi
10000adcd:	testq	%rdi, %rdi
10000add0:	je	0x10000add8
10000add2:	movq	(%rdi), %rax
10000add5:	callq	*8(%rax)
10000add8:	addq	$8, %rsp
10000addc:	popq	%rbx
10000addd:	popq	%rbp
10000adde:	retq
10000addf:	nop
10000ade0:	pushq	%rbp
10000ade1:	movq	%rsp, %rbp
10000ade4:	pushq	%rbx
10000ade5:	pushq	%rax
10000ade6:	movq	%rdi, %rbx
10000ade9:	leaq	43472(%rip), %rax
10000adf0:	addq	$16, %rax
10000adf4:	movq	%rax, (%rdi)
10000adf7:	leaq	136(%rdi), %rax
10000adfe:	leaq	-16(%rbp), %rdi
10000ae02:	movq	%rax, (%rdi)
10000ae05:	callq	0x10000582e
10000ae0a:	movq	112(%rbx), %rdi
10000ae0e:	testq	%rdi, %rdi
10000ae11:	je	0x10000ae1c
10000ae13:	movq	%rdi, 120(%rbx)
10000ae17:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000ae1c:	leaq	88(%rbx), %rax
10000ae20:	leaq	-16(%rbp), %rdi
10000ae24:	movq	%rax, (%rdi)
10000ae27:	callq	0x10000b5dc
10000ae2c:	movq	64(%rbx), %rdi
10000ae30:	testq	%rdi, %rdi
10000ae33:	je	0x10000ae3e
10000ae35:	movq	%rdi, 72(%rbx)
10000ae39:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000ae3e:	movq	40(%rbx), %rdi
10000ae42:	testq	%rdi, %rdi
10000ae45:	je	0x10000ae50
10000ae47:	movq	%rdi, 48(%rbx)
10000ae4b:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000ae50:	leaq	16(%rbx), %rdi
10000ae54:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
10000ae59:	leaq	42520(%rip), %rax
10000ae60:	addq	$16, %rax
10000ae64:	movq	%rax, (%rbx)
10000ae67:	movq	8(%rbx), %rdi
10000ae6b:	testq	%rdi, %rdi
10000ae6e:	je	0x10000ae76
10000ae70:	movq	(%rdi), %rax
10000ae73:	callq	*8(%rax)
10000ae76:	movq	%rbx, %rdi
10000ae79:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000ae7e:	addq	$8, %rsp
10000ae82:	popq	%rbx
10000ae83:	popq	%rbp
10000ae84:	retq
10000ae85:	nop
10000ae86:	pushq	%rbp
10000ae87:	movq	%rsp, %rbp
10000ae8a:	pushq	%r15
10000ae8c:	pushq	%r14
10000ae8e:	pushq	%r13
10000ae90:	pushq	%r12
10000ae92:	pushq	%rbx
10000ae93:	subq	$88, %rsp
10000ae97:	movq	%rsi, %r13
10000ae9a:	movq	%rdi, %r14
10000ae9d:	movq	16(%rsi), %rax
10000aea1:	movq	24(%rsi), %rcx
10000aea5:	cmpq	%rcx, %rax
10000aea8:	je	0x10000af35
10000aeae:	movl	$1, %r12d
10000aeb4:	cmpb	$1, 171(%r14)
10000aebc:	jne	0x10000b04b
10000aec2:	leaq	1(%rax), %rdx
10000aec6:	cmpq	%rcx, %rdx
10000aec9:	je	0x10000b04b
10000aecf:	movq	%r13, -56(%rbp)
10000aed3:	movb	(%rax), %cl
10000aed5:	movb	%cl, -42(%rbp)
10000aed8:	movb	1(%rax), %bl
10000aedb:	movb	%bl, -41(%rbp)
10000aede:	cmpb	$1, 169(%r14)
10000aee6:	jne	0x10000af08
10000aee8:	movq	24(%r14), %rdi
10000aeec:	movq	(%rdi), %rax
10000aeef:	movsbl	%cl, %esi
10000aef2:	callq	*40(%rax)
10000aef5:	movb	%al, -42(%rbp)
10000aef8:	movq	24(%r14), %rdi
10000aefc:	movq	(%rdi), %rax
10000aeff:	movsbl	%bl, %esi
10000af02:	callq	*40(%rax)
10000af05:	movb	%al, -41(%rbp)
10000af08:	leaq	16(%r14), %rbx
10000af0c:	leaq	-40(%rbp), %r15
10000af10:	leaq	-96(%rbp), %r13
10000af14:	leaq	-42(%rbp), %rdx
10000af18:	movq	%r13, %rdi
10000af1b:	movq	%rbx, %rsi
10000af1e:	movq	%r15, %rcx
10000af21:	xorl	%r8d, %r8d
10000af24:	callq	0x10000b75a
10000af29:	movb	(%r13), %al
10000af2d:	testb	$1, %al
10000af2f:	jne	0x10000af44
10000af31:	testb	%al, %al
10000af33:	jmp	0x10000af5a
10000af35:	movb	168(%r14), %bl
10000af3c:	xorl	%r12d, %r12d
10000af3f:	jmp	0x10000b5a6
10000af44:	movq	%rbx, %r13
10000af47:	movq	-88(%rbp), %rbx
10000af4b:	movq	-80(%rbp), %rdi
10000af4f:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000af54:	testq	%rbx, %rbx
10000af57:	movq	%r13, %rbx
10000af5a:	movq	-56(%rbp), %r13
10000af5e:	je	0x10000b04b
10000af64:	movq	112(%r14), %rax
10000af68:	movq	120(%r14), %rcx
10000af6c:	subq	%rax, %rcx
10000af6f:	je	0x10000af9d
10000af71:	sarq	%rcx
10000af74:	movb	-42(%rbp), %dl
10000af77:	movb	-41(%rbp), %sil
10000af7b:	cmpq	$1, %rcx
10000af7f:	adcq	$0, %rcx
10000af83:	xorl	%edi, %edi
10000af85:	cmpb	(%rax,%rdi,2), %dl
10000af88:	jne	0x10000af95
10000af8a:	cmpb	1(%rax,%rdi,2), %sil
10000af8f:	je	0x10000b2ee
10000af95:	incq	%rdi
10000af98:	cmpq	%rdi, %rcx
10000af9b:	jne	0x10000af85
10000af9d:	cmpb	$1, 170(%r14)
10000afa5:	jne	0x10000b1db
10000afab:	movq	88(%r14), %rax
10000afaf:	xorl	%r12d, %r12d
10000afb2:	cmpq	96(%r14), %rax
10000afb6:	je	0x10000b1db
10000afbc:	leaq	-96(%rbp), %rdi
10000afc0:	leaq	-42(%rbp), %rdx
10000afc4:	movq	%rbx, -64(%rbp)
10000afc8:	movq	%rbx, %rsi
10000afcb:	movq	%r15, %rcx
10000afce:	callq	0x10000b666
10000afd3:	movq	88(%r14), %rdi
10000afd7:	cmpq	%rdi, 96(%r14)
10000afdb:	je	0x10000b497
10000afe1:	xorl	%ebx, %ebx
10000afe3:	leaq	-96(%rbp), %r13
10000afe7:	movabsq	$-6148914691236517205, %r15
10000aff1:	xorl	%r12d, %r12d
10000aff4:	addq	%rbx, %rdi
10000aff7:	movq	%r13, %rsi
10000affa:	callq	0x10000b6f4
10000afff:	testb	%al, %al
10000b001:	jg	0x10000b01f
10000b003:	movq	88(%r14), %rax
10000b007:	leaq	(%rax,%rbx), %rsi
10000b00b:	addq	$24, %rsi
10000b00f:	movq	%r13, %rdi
10000b012:	callq	0x10000b6f4
10000b017:	testb	%al, %al
10000b019:	jle	0x10000b568
10000b01f:	incq	%r12
10000b022:	movq	88(%r14), %rdi
10000b026:	movq	96(%r14), %rax
10000b02a:	subq	%rdi, %rax
10000b02d:	sarq	$4, %rax
10000b031:	imulq	%r15, %rax
10000b035:	addq	$48, %rbx
10000b039:	cmpq	%rax, %r12
10000b03c:	jb	0x10000aff4
10000b03e:	xorl	%ebx, %ebx
10000b040:	xorl	%r12d, %r12d
10000b043:	xorl	%r15d, %r15d
10000b046:	jmp	0x10000b573
10000b04b:	xorl	%r15d, %r15d
10000b04e:	movl	%r15d, -72(%rbp)
10000b052:	movq	16(%r13), %rax
10000b056:	movb	(%rax), %r15b
10000b059:	movb	%r15b, -42(%rbp)
10000b05d:	cmpb	$1, 169(%r14)
10000b065:	jne	0x10000b07b
10000b067:	movq	24(%r14), %rdi
10000b06b:	movq	(%rdi), %rax
10000b06e:	movsbl	%r15b, %esi
10000b072:	callq	*40(%rax)
10000b075:	movl	%eax, %r15d
10000b078:	movb	%al, -42(%rbp)
10000b07b:	movq	40(%r14), %rax
10000b07f:	movq	48(%r14), %rcx
10000b083:	subq	%rax, %rcx
10000b086:	je	0x10000b0a4
10000b088:	cmpq	$1, %rcx
10000b08c:	adcq	$0, %rcx
10000b090:	xorl	%edx, %edx
10000b092:	cmpb	(%rax,%rdx), %r15b
10000b096:	je	0x10000b485
10000b09c:	incq	%rdx
10000b09f:	cmpq	%rdx, %rcx
10000b0a2:	jne	0x10000b092
10000b0a4:	movl	164(%r14), %eax
10000b0ab:	testl	%eax, %eax
10000b0ad:	movq	%r12, -64(%rbp)
10000b0b1:	jne	0x10000b0bd
10000b0b3:	movq	64(%r14), %rcx
10000b0b7:	cmpq	72(%r14), %rcx
10000b0bb:	je	0x10000b118
10000b0bd:	testb	%r15b, %r15b
10000b0c0:	js	0x10000b0d5
10000b0c2:	movq	24(%r14), %rcx
10000b0c6:	movq	16(%rcx), %rcx
10000b0ca:	movzbl	%r15b, %edx
10000b0ce:	movb	$1, %bl
10000b0d0:	testl	%eax, (%rcx,%rdx,4)
10000b0d3:	jne	0x10000b0e3
10000b0d5:	cmpb	$95, %r15b
10000b0d9:	sete	%cl
10000b0dc:	testb	%al, %al
10000b0de:	sets	%bl
10000b0e1:	andb	%cl, %bl
10000b0e3:	movq	64(%r14), %rdi
10000b0e7:	movq	72(%r14), %r12
10000b0eb:	movq	%r12, %rdx
10000b0ee:	subq	%rdi, %rdx
10000b0f1:	movsbl	%r15b, %esi
10000b0f5:	callq	0x100012732 ## symbol stub for: _memchr
10000b0fa:	testq	%rax, %rax
10000b0fd:	setne	%cl
10000b100:	cmpq	%r12, %rax
10000b103:	setne	%al
10000b106:	testb	%bl, %bl
10000b108:	movq	-64(%rbp), %r12
10000b10c:	jne	0x10000b118
10000b10e:	movb	$1, %bl
10000b110:	andb	%al, %cl
10000b112:	je	0x10000b5a6
10000b118:	movq	88(%r14), %rdi
10000b11c:	movq	96(%r14), %rax
10000b120:	cmpq	%rax, %rdi
10000b123:	je	0x10000b14e
10000b125:	cmpb	$1, 170(%r14)
10000b12d:	jne	0x10000b158
10000b12f:	leaq	16(%r14), %rsi
10000b133:	leaq	-41(%rbp), %rcx
10000b137:	leaq	-96(%rbp), %rdi
10000b13b:	leaq	-42(%rbp), %rdx
10000b13f:	callq	0x10000b666
10000b144:	movq	88(%r14), %rdi
10000b148:	movq	96(%r14), %rax
10000b14c:	jmp	0x10000b164
10000b14e:	movl	-72(%rbp), %eax
10000b151:	movl	%eax, %ebx
10000b153:	jmp	0x10000b31c
10000b158:	movb	$2, -96(%rbp)
10000b15c:	movb	%r15b, -95(%rbp)
10000b160:	movb	$0, -94(%rbp)
10000b164:	cmpq	%rdi, %rax
10000b167:	je	0x10000b2e4
10000b16d:	movq	%r13, -56(%rbp)
10000b171:	xorl	%ebx, %ebx
10000b173:	leaq	-96(%rbp), %r15
10000b177:	movabsq	$-6148914691236517205, %r12
10000b181:	xorl	%r13d, %r13d
10000b184:	addq	%rbx, %rdi
10000b187:	movq	%r15, %rsi
10000b18a:	callq	0x10000b6f4
10000b18f:	testb	%al, %al
10000b191:	jg	0x10000b1af
10000b193:	movq	88(%r14), %rax
10000b197:	leaq	(%rax,%rbx), %rsi
10000b19b:	addq	$24, %rsi
10000b19f:	movq	%r15, %rdi
10000b1a2:	callq	0x10000b6f4
10000b1a7:	testb	%al, %al
10000b1a9:	jle	0x10000b2f5
10000b1af:	incq	%r13
10000b1b2:	movq	88(%r14), %rdi
10000b1b6:	movq	96(%r14), %rax
10000b1ba:	subq	%rdi, %rax
10000b1bd:	sarq	$4, %rax
10000b1c1:	imulq	%r12, %rax
10000b1c5:	addq	$48, %rbx
10000b1c9:	cmpq	%rax, %r13
10000b1cc:	jb	0x10000b184
10000b1ce:	xorl	%ebx, %ebx
10000b1d0:	movl	-72(%rbp), %eax
10000b1d3:	movl	%eax, %r15d
10000b1d6:	jmp	0x10000b2fa
10000b1db:	xorl	%r15d, %r15d
10000b1de:	movq	136(%r14), %rax
10000b1e5:	cmpq	144(%r14), %rax
10000b1ec:	je	0x10000b4c8
10000b1f2:	movl	%r15d, -72(%rbp)
10000b1f6:	leaq	-96(%rbp), %r15
10000b1fa:	leaq	-42(%rbp), %rdx
10000b1fe:	xorl	%r12d, %r12d
10000b201:	movq	%r15, %rdi
10000b204:	movq	%rbx, %rsi
10000b207:	leaq	-40(%rbp), %rcx
10000b20b:	xorl	%r8d, %r8d
10000b20e:	callq	0x10000b95a
10000b213:	movq	136(%r14), %r13
10000b21a:	movq	144(%r14), %rax
10000b221:	movzbl	(%r15), %ecx
10000b225:	subq	%r13, %rax
10000b228:	je	0x10000b48c
10000b22e:	sarq	$3, %rax
10000b232:	movabsq	$-6148914691236517205, %rdi
10000b23c:	imulq	%rax, %rdi
10000b240:	movl	%ecx, %r15d
10000b243:	shrl	%r15d
10000b246:	andb	$1, %cl
10000b249:	movq	%rcx, -104(%rbp)
10000b24d:	leaq	-95(%rbp), %rax
10000b251:	cmovneq	7(%rax), %r15
10000b256:	cmovneq	15(%rax), %rax
10000b25b:	movq	%rax, -120(%rbp)
10000b25f:	xorl	%esi, %esi
10000b261:	cmpq	$1, %rdi
10000b265:	sbbq	%rdi, %rsi
10000b268:	addq	$16, %r13
10000b26c:	movb	$1, %bl
10000b26e:	movl	$1, %r12d
10000b274:	movq	%rdi, -64(%rbp)
10000b278:	movq	%rsi, -112(%rbp)
10000b27c:	movzbl	-16(%r13), %eax
10000b281:	testb	$1, %al
10000b283:	je	0x10000b28b
10000b285:	movq	-8(%r13), %rcx
10000b289:	jmp	0x10000b28f
10000b28b:	movl	%eax, %ecx
10000b28d:	shrl	%ecx
10000b28f:	cmpq	%rcx, %r15
10000b292:	jne	0x10000b2be
10000b294:	testb	$1, %al
10000b296:	je	0x10000b29e
10000b298:	movq	(%r13), %rsi
10000b29c:	jmp	0x10000b2a2
10000b29e:	leaq	-15(%r13), %rsi
10000b2a2:	movq	-120(%rbp), %rdi
10000b2a6:	movq	%r15, %rdx
10000b2a9:	callq	0x100012738 ## symbol stub for: _memcmp
10000b2ae:	testl	%eax, %eax
10000b2b0:	movq	-64(%rbp), %rdi
10000b2b4:	movq	-112(%rbp), %rsi
10000b2b8:	je	0x10000b4a1
10000b2be:	cmpq	%rdi, %r12
10000b2c1:	setb	%bl
10000b2c4:	leaq	(%rsi,%r12), %rax
10000b2c8:	incq	%rax
10000b2cb:	incq	%r12
10000b2ce:	addq	$24, %r13
10000b2d2:	cmpq	$1, %rax
10000b2d6:	jne	0x10000b27c
10000b2d8:	xorl	%r12d, %r12d
10000b2db:	movl	-72(%rbp), %r15d
10000b2df:	jmp	0x10000b4aa
10000b2e4:	xorl	%ebx, %ebx
10000b2e6:	movl	-72(%rbp), %eax
10000b2e9:	movl	%eax, %r15d
10000b2ec:	jmp	0x10000b302
10000b2ee:	movb	$1, %bl
10000b2f0:	jmp	0x10000b560
10000b2f5:	movb	$1, %bl
10000b2f7:	movb	$1, %r15b
10000b2fa:	movq	-56(%rbp), %r13
10000b2fe:	movq	-64(%rbp), %r12
10000b302:	testb	$1, -96(%rbp)
10000b306:	je	0x10000b311
10000b308:	movq	-80(%rbp), %rdi
10000b30c:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000b311:	testb	%bl, %bl
10000b313:	movl	%r15d, %ebx
10000b316:	jne	0x10000b5a6
10000b31c:	movq	136(%r14), %rax
10000b323:	cmpq	144(%r14), %rax
10000b32a:	je	0x10000b44e
10000b330:	movb	%bl, -104(%rbp)
10000b333:	movq	%r13, -56(%rbp)
10000b337:	leaq	16(%r14), %rsi
10000b33b:	leaq	-41(%rbp), %rcx
10000b33f:	leaq	-96(%rbp), %r15
10000b343:	leaq	-42(%rbp), %rdx
10000b347:	movq	%r15, %rdi
10000b34a:	xorl	%r8d, %r8d
10000b34d:	callq	0x10000b95a
10000b352:	movq	136(%r14), %rbx
10000b359:	movq	144(%r14), %rax
10000b360:	movzbl	(%r15), %ecx
10000b364:	subq	%rbx, %rax
10000b367:	je	0x10000b41e
10000b36d:	sarq	$3, %rax
10000b371:	movabsq	$-6148914691236517205, %rdx
10000b37b:	imulq	%rax, %rdx
10000b37f:	movq	%rcx, %rax
10000b382:	movl	%eax, %r15d
10000b385:	shrl	%r15d
10000b388:	andb	$1, %al
10000b38a:	movq	%rax, -128(%rbp)
10000b38e:	leaq	-95(%rbp), %rax
10000b392:	cmovneq	7(%rax), %r15
10000b397:	cmovneq	15(%rax), %rax
10000b39c:	movq	%rax, -120(%rbp)
10000b3a0:	xorl	%esi, %esi
10000b3a2:	cmpq	$1, %rdx
10000b3a6:	sbbq	%rdx, %rsi
10000b3a9:	addq	$16, %rbx
10000b3ad:	movb	$1, %r13b
10000b3b0:	movl	$1, %r12d
10000b3b6:	movq	%rdx, -72(%rbp)
10000b3ba:	movq	%rsi, -112(%rbp)
10000b3be:	movzbl	-16(%rbx), %eax
10000b3c2:	testb	$1, %al
10000b3c4:	je	0x10000b3cc
10000b3c6:	movq	-8(%rbx), %rcx
10000b3ca:	jmp	0x10000b3d0
10000b3cc:	movl	%eax, %ecx
10000b3ce:	shrl	%ecx
10000b3d0:	cmpq	%rcx, %r15
10000b3d3:	jne	0x10000b3fa
10000b3d5:	testb	$1, %al
10000b3d7:	je	0x10000b3de
10000b3d9:	movq	(%rbx), %rsi
10000b3dc:	jmp	0x10000b3e2
10000b3de:	leaq	-15(%rbx), %rsi
10000b3e2:	movq	-120(%rbp), %rdi
10000b3e6:	movq	%r15, %rdx
10000b3e9:	callq	0x100012738 ## symbol stub for: _memcmp
10000b3ee:	testl	%eax, %eax
10000b3f0:	movq	-72(%rbp), %rdx
10000b3f4:	movq	-112(%rbp), %rsi
10000b3f8:	je	0x10000b429
10000b3fa:	cmpq	%rdx, %r12
10000b3fd:	setb	%r13b
10000b401:	leaq	(%rsi,%r12), %rax
10000b405:	incq	%rax
10000b408:	incq	%r12
10000b40b:	addq	$24, %rbx
10000b40f:	cmpq	$1, %rax
10000b413:	jne	0x10000b3be
10000b415:	movq	-64(%rbp), %r12
10000b419:	movb	-104(%rbp), %bl
10000b41c:	jmp	0x10000b42f
10000b41e:	andb	$1, %cl
10000b421:	xorl	%r13d, %r13d
10000b424:	movb	-104(%rbp), %bl
10000b427:	jmp	0x10000b433
10000b429:	movb	$1, %bl
10000b42b:	movq	-64(%rbp), %r12
10000b42f:	movq	-128(%rbp), %rcx
10000b433:	testb	%cl, %cl
10000b435:	je	0x10000b440
10000b437:	movq	-80(%rbp), %rdi
10000b43b:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000b440:	testb	$1, %r13b
10000b444:	movq	-56(%rbp), %r13
10000b448:	jne	0x10000b5a6
10000b44e:	movsbq	-42(%rbp), %rax
10000b453:	testq	%rax, %rax
10000b456:	js	0x10000b5a6
10000b45c:	movl	160(%r14), %ecx
10000b463:	movq	24(%r14), %rdx
10000b467:	movq	16(%rdx), %rdx
10000b46b:	testl	%ecx, (%rdx,%rax,4)
10000b46e:	jne	0x10000b485
10000b470:	cmpb	$95, %al
10000b472:	sete	%al
10000b475:	testb	%cl, %cl
10000b477:	sets	%cl
10000b47a:	andb	%al, %cl
10000b47c:	cmpb	$1, %cl
10000b47f:	jne	0x10000b5a6
10000b485:	movb	$1, %bl
10000b487:	jmp	0x10000b5a6
10000b48c:	andb	$1, %cl
10000b48f:	xorl	%ebx, %ebx
10000b491:	movl	-72(%rbp), %r15d
10000b495:	jmp	0x10000b4ae
10000b497:	xorl	%ebx, %ebx
10000b499:	xorl	%r15d, %r15d
10000b49c:	jmp	0x10000b577
10000b4a1:	movb	$1, %r15b
10000b4a4:	movl	$5, %r12d
10000b4aa:	movq	-104(%rbp), %rcx
10000b4ae:	testb	%cl, %cl
10000b4b0:	movq	-56(%rbp), %r13
10000b4b4:	je	0x10000b4bf
10000b4b6:	movq	-80(%rbp), %rdi
10000b4ba:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000b4bf:	testb	$1, %bl
10000b4c2:	jne	0x10000b592
10000b4c8:	movsbq	-42(%rbp), %rax
10000b4cd:	testq	%rax, %rax
10000b4d0:	js	0x10000b52f
10000b4d2:	movl	160(%r14), %edx
10000b4d9:	movq	24(%r14), %rcx
10000b4dd:	movq	16(%rcx), %rsi
10000b4e1:	movl	(%rsi,%rax,4), %ecx
10000b4e4:	testl	%edx, %ecx
10000b4e6:	jne	0x10000b4f9
10000b4e8:	cmpb	$95, %al
10000b4ea:	setne	%dil
10000b4ee:	testb	%dl, %dl
10000b4f0:	setns	%r8b
10000b4f4:	orb	%dil, %r8b
10000b4f7:	jne	0x10000b514
10000b4f9:	movsbq	-41(%rbp), %rdi
10000b4fe:	testq	%rdi, %rdi
10000b501:	js	0x10000b514
10000b503:	movb	$1, %bl
10000b505:	testl	%edx, (%rsi,%rdi,4)
10000b508:	jne	0x10000b560
10000b50a:	testb	%dl, %dl
10000b50c:	jns	0x10000b514
10000b50e:	cmpb	$95, %dil
10000b512:	je	0x10000b560
10000b514:	movl	164(%r14), %edx
10000b51b:	testl	%edx, %ecx
10000b51d:	jne	0x10000b55d
10000b51f:	cmpb	$95, %al
10000b521:	sete	%al
10000b524:	testb	%dl, %dl
10000b526:	sets	%cl
10000b529:	testb	%cl, %al
10000b52b:	je	0x10000b536
10000b52d:	jmp	0x10000b55d
10000b52f:	movl	164(%r14), %edx
10000b536:	movsbq	-41(%rbp), %rax
10000b53b:	movb	$1, %bl
10000b53d:	testq	%rax, %rax
10000b540:	js	0x10000b560
10000b542:	movq	24(%r14), %rcx
10000b546:	movq	16(%rcx), %rcx
10000b54a:	testl	%edx, (%rcx,%rax,4)
10000b54d:	jne	0x10000b55d
10000b54f:	cmpb	$95, %al
10000b551:	setne	%al
10000b554:	testb	%dl, %dl
10000b556:	setns	%cl
10000b559:	orb	%al, %cl
10000b55b:	jne	0x10000b560
10000b55d:	movl	%r15d, %ebx
10000b560:	movl	$2, %r12d
10000b566:	jmp	0x10000b5a6
10000b568:	movb	$1, %bl
10000b56a:	movl	$5, %r12d
10000b570:	movb	$1, %r15b
10000b573:	movq	-56(%rbp), %r13
10000b577:	testb	$1, -96(%rbp)
10000b57b:	je	0x10000b586
10000b57d:	movq	-80(%rbp), %rdi
10000b581:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000b586:	testb	%bl, %bl
10000b588:	movq	-64(%rbp), %rbx
10000b58c:	je	0x10000b1de
10000b592:	movl	%r12d, %eax
10000b595:	movl	$2, %r12d
10000b59b:	movl	%r15d, %ebx
10000b59e:	testl	%eax, %eax
10000b5a0:	je	0x10000b04e
10000b5a6:	cmpb	168(%r14), %bl
10000b5ad:	jne	0x10000b5b8
10000b5af:	movl	$4294966303, %ecx
10000b5b4:	xorl	%eax, %eax
10000b5b6:	jmp	0x10000b5c5
10000b5b8:	addq	%r12, 16(%r13)
10000b5bc:	movq	8(%r14), %rax
10000b5c0:	movl	$4294966301, %ecx
10000b5c5:	movl	%ecx, (%r13)
10000b5c9:	movq	%rax, 80(%r13)
10000b5cd:	addq	$88, %rsp
10000b5d1:	popq	%rbx
10000b5d2:	popq	%r12
10000b5d4:	popq	%r13
10000b5d6:	popq	%r14
10000b5d8:	popq	%r15
10000b5da:	popq	%rbp
10000b5db:	retq
10000b5dc:	pushq	%rbp
10000b5dd:	movq	%rsp, %rbp
10000b5e0:	pushq	%r15
10000b5e2:	pushq	%r14
10000b5e4:	pushq	%r12
10000b5e6:	pushq	%rbx
10000b5e7:	movq	(%rdi), %r15
10000b5ea:	movq	(%r15), %r12
10000b5ed:	testq	%r12, %r12
10000b5f0:	je	0x10000b629
10000b5f2:	movq	%rdi, %rbx
10000b5f5:	movq	8(%r15), %r14
10000b5f9:	movq	%r12, %rdi
10000b5fc:	cmpq	%r12, %r14
10000b5ff:	je	0x10000b618
10000b601:	addq	$-48, %r14
10000b605:	movq	%r14, %rdi
10000b608:	callq	0x10000b632
10000b60d:	cmpq	%r12, %r14
10000b610:	jne	0x10000b601
10000b612:	movq	(%rbx), %rax
10000b615:	movq	(%rax), %rdi
10000b618:	movq	%r12, 8(%r15)
10000b61c:	popq	%rbx
10000b61d:	popq	%r12
10000b61f:	popq	%r14
10000b621:	popq	%r15
10000b623:	popq	%rbp
10000b624:	jmp	0x10001266c ## symbol stub for: __ZdlPv
10000b629:	popq	%rbx
10000b62a:	popq	%r12
10000b62c:	popq	%r14
10000b62e:	popq	%r15
10000b630:	popq	%rbp
10000b631:	retq
10000b632:	pushq	%rbp
10000b633:	movq	%rsp, %rbp
10000b636:	pushq	%rbx
10000b637:	pushq	%rax
10000b638:	movq	%rdi, %rbx
10000b63b:	testb	$1, 24(%rdi)
10000b63f:	je	0x10000b64a
10000b641:	movq	40(%rbx), %rdi
10000b645:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000b64a:	testb	$1, (%rbx)
10000b64d:	jne	0x10000b656
10000b64f:	addq	$8, %rsp
10000b653:	popq	%rbx
10000b654:	popq	%rbp
10000b655:	retq
10000b656:	movq	16(%rbx), %rdi
10000b65a:	addq	$8, %rsp
10000b65e:	popq	%rbx
10000b65f:	popq	%rbp
10000b660:	jmp	0x10001266c ## symbol stub for: __ZdlPv
10000b665:	nop
10000b666:	pushq	%rbp
10000b667:	movq	%rsp, %rbp
10000b66a:	pushq	%r15
10000b66c:	pushq	%r14
10000b66e:	pushq	%rbx
10000b66f:	subq	$24, %rsp
10000b673:	movq	%rsi, %r14
10000b676:	movq	%rdi, %rbx
10000b679:	movq	%rcx, %rax
10000b67c:	subq	%rdx, %rax
10000b67f:	leaq	-48(%rbp), %r15
10000b683:	movq	%r15, %rdi
10000b686:	movq	%rdx, %rsi
10000b689:	movq	%rcx, %rdx
10000b68c:	movq	%rax, %rcx
10000b68f:	callq	0x10000b8ca
10000b694:	movq	16(%r14), %rsi
10000b698:	movzbl	(%r15), %ecx
10000b69c:	testb	$1, %cl
10000b69f:	je	0x10000b6ab
10000b6a1:	movq	-32(%rbp), %rdx
10000b6a5:	movq	-40(%rbp), %rcx
10000b6a9:	jmp	0x10000b6b1
10000b6ab:	shrl	%ecx
10000b6ad:	leaq	-47(%rbp), %rdx
10000b6b1:	addq	%rdx, %rcx
10000b6b4:	movq	(%rsi), %rax
10000b6b7:	movq	%rbx, %rdi
10000b6ba:	callq	*32(%rax)
10000b6bd:	testb	$1, -48(%rbp)
10000b6c1:	je	0x10000b6cc
10000b6c3:	movq	-32(%rbp), %rdi
10000b6c7:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000b6cc:	movq	%rbx, %rax
10000b6cf:	addq	$24, %rsp
10000b6d3:	popq	%rbx
10000b6d4:	popq	%r14
10000b6d6:	popq	%r15
10000b6d8:	popq	%rbp
10000b6d9:	retq
10000b6da:	movq	%rax, %rbx
10000b6dd:	testb	$1, -48(%rbp)
10000b6e1:	je	0x10000b6ec
10000b6e3:	movq	-32(%rbp), %rdi
10000b6e7:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000b6ec:	movq	%rbx, %rdi
10000b6ef:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000b6f4:	pushq	%rbp
10000b6f5:	movq	%rsp, %rbp
10000b6f8:	pushq	%r14
10000b6fa:	pushq	%rbx
10000b6fb:	movzbl	(%rdi), %ebx
10000b6fe:	testb	$1, %bl
10000b701:	je	0x10000b70d
10000b703:	movq	8(%rdi), %rbx
10000b707:	movq	16(%rdi), %rdi
10000b70b:	jmp	0x10000b712
10000b70d:	incq	%rdi
10000b710:	shrl	%ebx
10000b712:	movzbl	(%rsi), %r14d
10000b716:	testb	$1, %r14b
10000b71a:	je	0x10000b726
10000b71c:	movq	8(%rsi), %r14
10000b720:	movq	16(%rsi), %rsi
10000b724:	jmp	0x10000b72c
10000b726:	incq	%rsi
10000b729:	shrl	%r14d
10000b72c:	cmpq	%r14, %rbx
10000b72f:	movq	%r14, %rdx
10000b732:	cmovbq	%rbx, %rdx
10000b736:	callq	0x100012738 ## symbol stub for: _memcmp
10000b73b:	testl	%eax, %eax
10000b73d:	je	0x10000b745
10000b73f:	movb	$1, %al
10000b741:	jns	0x10000b754
10000b743:	jmp	0x10000b752
10000b745:	cmpq	%r14, %rbx
10000b748:	jne	0x10000b74e
10000b74a:	xorl	%eax, %eax
10000b74c:	jmp	0x10000b754
10000b74e:	movb	$1, %al
10000b750:	jae	0x10000b754
10000b752:	movb	$-1, %al
10000b754:	popq	%rbx
10000b755:	popq	%r14
10000b757:	popq	%rbp
10000b758:	retq
10000b759:	nop
10000b75a:	pushq	%rbp
10000b75b:	movq	%rsp, %rbp
10000b75e:	pushq	%r15
10000b760:	pushq	%r14
10000b762:	pushq	%rbx
10000b763:	subq	$56, %rsp
10000b767:	movq	%rsi, %r14
10000b76a:	movq	%rdi, %rbx
10000b76d:	movq	%rcx, %rax
10000b770:	subq	%rdx, %rax
10000b773:	leaq	-48(%rbp), %r15
10000b777:	movq	%r15, %rdi
10000b77a:	movq	%rdx, %rsi
10000b77d:	movq	%rcx, %rdx
10000b780:	movq	%rax, %rcx
10000b783:	callq	0x10000b8ca
10000b788:	xorps	%xmm0, %xmm0
10000b78b:	movups	%xmm0, (%rbx)
10000b78e:	movq	$0, 16(%rbx)
10000b796:	movb	(%r15), %al
10000b799:	testb	$1, %al
10000b79b:	jne	0x10000b7a7
10000b79d:	testb	%al, %al
10000b79f:	je	0x10000b7de
10000b7a1:	leaq	-47(%rbp), %rsi
10000b7a5:	jmp	0x10000b7b2
10000b7a7:	cmpq	$0, -40(%rbp)
10000b7ac:	je	0x10000b7de
10000b7ae:	movq	-32(%rbp), %rsi
10000b7b2:	leaq	-72(%rbp), %rdi
10000b7b6:	callq	0x1000125ee ## symbol stub for: __ZNSt3__120__get_collation_nameEPKc
10000b7bb:	movq	-56(%rbp), %rax
10000b7bf:	movq	%rax, 16(%rbx)
10000b7c3:	movups	-72(%rbp), %xmm0
10000b7c7:	movups	%xmm0, (%rbx)
10000b7ca:	movzbl	(%rbx), %eax
10000b7cd:	testb	$1, %al
10000b7cf:	je	0x10000b7d7
10000b7d1:	movq	8(%rbx), %rax
10000b7d5:	jmp	0x10000b7d9
10000b7d7:	shrl	%eax
10000b7d9:	testq	%rax, %rax
10000b7dc:	je	0x10000b7fb
10000b7de:	testb	$1, -48(%rbp)
10000b7e2:	je	0x10000b7ed
10000b7e4:	movq	-32(%rbp), %rdi
10000b7e8:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000b7ed:	movq	%rbx, %rax
10000b7f0:	addq	$56, %rsp
10000b7f4:	popq	%rbx
10000b7f5:	popq	%r14
10000b7f7:	popq	%r15
10000b7f9:	popq	%rbp
10000b7fa:	retq
10000b7fb:	movzbl	-48(%rbp), %ecx
10000b7ff:	testb	$1, %cl
10000b802:	jne	0x10000b811
10000b804:	cmpb	$6, %cl
10000b807:	jae	0x10000b7de
10000b809:	leaq	-47(%rbp), %rdx
10000b80d:	shrl	%ecx
10000b80f:	jmp	0x10000b81f
10000b811:	movq	-40(%rbp), %rcx
10000b815:	cmpq	$2, %rcx
10000b819:	ja	0x10000b7de
10000b81b:	movq	-32(%rbp), %rdx
10000b81f:	movq	16(%r14), %rsi
10000b823:	addq	%rdx, %rcx
10000b826:	movq	(%rsi), %rax
10000b829:	leaq	-72(%rbp), %rdi
10000b82d:	callq	*32(%rax)
10000b830:	testb	$1, (%rbx)
10000b833:	je	0x10000b83e
10000b835:	movq	16(%rbx), %rdi
10000b839:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000b83e:	movq	-56(%rbp), %rax
10000b842:	movq	%rax, 16(%rbx)
10000b846:	movups	-72(%rbp), %xmm0
10000b84a:	movups	%xmm0, (%rbx)
10000b84d:	movzbl	(%rbx), %eax
10000b850:	testb	$1, %al
10000b852:	jne	0x10000b868
10000b854:	cmpl	$2, %eax
10000b857:	je	0x10000b878
10000b859:	cmpl	$24, %eax
10000b85c:	je	0x10000b878
10000b85e:	movw	$0, (%rbx)
10000b863:	jmp	0x10000b7de
10000b868:	movq	8(%rbx), %rax
10000b86c:	cmpq	$12, %rax
10000b870:	je	0x10000b878
10000b872:	cmpq	$1, %rax
10000b876:	jne	0x10000b889
10000b878:	leaq	-48(%rbp), %rsi
10000b87c:	movq	%rbx, %rdi
10000b87f:	callq	0x100012582 ## symbol stub for: __ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEaSERKS5_
10000b884:	jmp	0x10000b7de
10000b889:	movq	16(%rbx), %rax
10000b88d:	movb	$0, (%rax)
10000b890:	movq	$0, 8(%rbx)
10000b898:	jmp	0x10000b7de
10000b89d:	jmp	0x10000b8a1
10000b89f:	jmp	0x10000b8a1
10000b8a1:	movq	%rax, %r14
10000b8a4:	testb	$1, (%rbx)
10000b8a7:	je	0x10000b8b2
10000b8a9:	movq	16(%rbx), %rdi
10000b8ad:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000b8b2:	testb	$1, -48(%rbp)
10000b8b6:	je	0x10000b8c1
10000b8b8:	movq	-32(%rbp), %rdi
10000b8bc:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000b8c1:	movq	%r14, %rdi
10000b8c4:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000b8c9:	nop
10000b8ca:	pushq	%rbp
10000b8cb:	movq	%rsp, %rbp
10000b8ce:	pushq	%r15
10000b8d0:	pushq	%r14
10000b8d2:	pushq	%r13
10000b8d4:	pushq	%r12
10000b8d6:	pushq	%rbx
10000b8d7:	pushq	%rax
10000b8d8:	cmpq	$-8, %rcx
10000b8dc:	jae	0x10000b954
10000b8de:	movq	%rcx, %r12
10000b8e1:	movq	%rdx, %rbx
10000b8e4:	movq	%rsi, %r15
10000b8e7:	movq	%rdi, %r14
10000b8ea:	cmpq	$22, %rcx
10000b8ee:	ja	0x10000b8fb
10000b8f0:	addb	%r12b, %r12b
10000b8f3:	movb	%r12b, (%r14)
10000b8f6:	incq	%r14
10000b8f9:	jmp	0x10000b92d
10000b8fb:	movq	%r12, %rax
10000b8fe:	orq	$7, %rax
10000b902:	leaq	1(%rax), %rcx
10000b906:	cmpq	$23, %rax
10000b90a:	movl	$26, %r13d
10000b910:	cmovneq	%rcx, %r13
10000b914:	movq	%r13, %rdi
10000b917:	callq	0x100012678 ## symbol stub for: __Znwm
10000b91c:	movq	%rax, 16(%r14)
10000b920:	incq	%r13
10000b923:	movq	%r13, (%r14)
10000b926:	movq	%r12, 8(%r14)
10000b92a:	movq	%rax, %r14
10000b92d:	subq	%r15, %rbx
10000b930:	je	0x10000b940
10000b932:	movq	%r14, %rdi
10000b935:	movq	%r15, %rsi
10000b938:	movq	%rbx, %rdx
10000b93b:	callq	0x100012744 ## symbol stub for: _memmove
10000b940:	movb	$0, (%r14,%rbx)
10000b945:	addq	$8, %rsp
10000b949:	popq	%rbx
10000b94a:	popq	%r12
10000b94c:	popq	%r13
10000b94e:	popq	%r14
10000b950:	popq	%r15
10000b952:	popq	%rbp
10000b953:	retq
10000b954:	callq	0x100000bcc
10000b959:	nop
10000b95a:	pushq	%rbp
10000b95b:	movq	%rsp, %rbp
10000b95e:	pushq	%r15
10000b960:	pushq	%r14
10000b962:	pushq	%rbx
10000b963:	subq	$24, %rsp
10000b967:	movq	%rsi, %r14
10000b96a:	movq	%rdi, %rbx
10000b96d:	movq	%rcx, %rax
10000b970:	subq	%rdx, %rax
10000b973:	leaq	-48(%rbp), %r15
10000b977:	movq	%r15, %rdi
10000b97a:	movq	%rdx, %rsi
10000b97d:	movq	%rcx, %rdx
10000b980:	movq	%rax, %rcx
10000b983:	callq	0x10000b8ca
10000b988:	movq	16(%r14), %rsi
10000b98c:	movzbl	(%r15), %ecx
10000b990:	testb	$1, %cl
10000b993:	je	0x10000b99f
10000b995:	movq	-32(%rbp), %rdx
10000b999:	movq	-40(%rbp), %rcx
10000b99d:	jmp	0x10000b9a5
10000b99f:	shrl	%ecx
10000b9a1:	leaq	-47(%rbp), %rdx
10000b9a5:	addq	%rdx, %rcx
10000b9a8:	movq	(%rsi), %rax
10000b9ab:	movq	%rbx, %rdi
10000b9ae:	callq	*32(%rax)
10000b9b1:	movzbl	(%rbx), %eax
10000b9b4:	testb	$1, %al
10000b9b6:	je	0x10000b9be
10000b9b8:	movq	8(%rbx), %rcx
10000b9bc:	jmp	0x10000b9c2
10000b9be:	movl	%eax, %ecx
10000b9c0:	shrl	%ecx
10000b9c2:	cmpq	$1, %rcx
10000b9c6:	je	0x10000ba09
10000b9c8:	cmpq	$12, %rcx
10000b9cc:	jne	0x10000b9ef
10000b9ce:	movq	16(%rbx), %rcx
10000b9d2:	leaq	3(%rcx), %rdx
10000b9d6:	leaq	4(%rbx), %rsi
10000b9da:	leaq	1(%rbx), %rdi
10000b9de:	testb	$1, %al
10000b9e0:	cmoveq	%rsi, %rdx
10000b9e4:	cmovneq	%rcx, %rdi
10000b9e8:	movb	(%rdx), %al
10000b9ea:	movb	%al, 11(%rdi)
10000b9ed:	jmp	0x10000ba09
10000b9ef:	testb	$1, %al
10000b9f1:	jne	0x10000b9fa
10000b9f3:	movw	$0, (%rbx)
10000b9f8:	jmp	0x10000ba09
10000b9fa:	movq	16(%rbx), %rax
10000b9fe:	movb	$0, (%rax)
10000ba01:	movq	$0, 8(%rbx)
10000ba09:	testb	$1, -48(%rbp)
10000ba0d:	je	0x10000ba18
10000ba0f:	movq	-32(%rbp), %rdi
10000ba13:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000ba18:	movq	%rbx, %rax
10000ba1b:	addq	$24, %rsp
10000ba1f:	popq	%rbx
10000ba20:	popq	%r14
10000ba22:	popq	%r15
10000ba24:	popq	%rbp
10000ba25:	retq
10000ba26:	movq	%rax, %rbx
10000ba29:	testb	$1, -48(%rbp)
10000ba2d:	je	0x10000ba38
10000ba2f:	movq	-32(%rbp), %rdi
10000ba33:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000ba38:	movq	%rbx, %rdi
10000ba3b:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000ba40:	pushq	%rbp
10000ba41:	movq	%rsp, %rbp
10000ba44:	pushq	%r15
10000ba46:	pushq	%r14
10000ba48:	pushq	%r13
10000ba4a:	pushq	%r12
10000ba4c:	pushq	%rbx
10000ba4d:	pushq	%rax
10000ba4e:	movq	%rsi, %r15
10000ba51:	movq	%rdi, %rbx
10000ba54:	movq	8(%rdi), %r14
10000ba58:	movq	16(%rdi), %rax
10000ba5c:	cmpq	%rax, %r14
10000ba5f:	jae	0x10000ba72
10000ba61:	movb	(%r15), %al
10000ba64:	movb	%al, (%r14)
10000ba67:	incq	%r14
10000ba6a:	movq	%r14, %r15
10000ba6d:	jmp	0x10000baff
10000ba72:	movq	(%rbx), %rdx
10000ba75:	subq	%rdx, %r14
10000ba78:	movq	%r14, %rcx
10000ba7b:	incq	%rcx
10000ba7e:	js	0x10000bb12
10000ba84:	movq	%rdx, -48(%rbp)
10000ba88:	subq	%rdx, %rax
10000ba8b:	leaq	(%rax,%rax), %rdx
10000ba8f:	cmpq	%rcx, %rdx
10000ba92:	cmovaq	%rdx, %rcx
10000ba96:	movabsq	$4611686018427387903, %rdx
10000baa0:	cmpq	%rdx, %rax
10000baa3:	movabsq	$9223372036854775807, %r13
10000baad:	cmovbq	%rcx, %r13
10000bab1:	testq	%r13, %r13
10000bab4:	je	0x10000bac3
10000bab6:	movq	%r13, %rdi
10000bab9:	callq	0x100012678 ## symbol stub for: __Znwm
10000babe:	movq	%rax, %r12
10000bac1:	jmp	0x10000bac6
10000bac3:	xorl	%r12d, %r12d
10000bac6:	addq	%r12, %r13
10000bac9:	movb	(%r15), %al
10000bacc:	leaq	(%r12,%r14), %r15
10000bad0:	incq	%r15
10000bad3:	movb	%al, -1(%r15)
10000bad7:	movq	%r12, %rdi
10000bada:	movq	-48(%rbp), %rsi
10000bade:	movq	%r14, %rdx
10000bae1:	callq	0x10001273e ## symbol stub for: _memcpy
10000bae6:	movq	-48(%rbp), %rdi
10000baea:	movq	%r12, (%rbx)
10000baed:	movq	%r15, 8(%rbx)
10000baf1:	movq	%r13, 16(%rbx)
10000baf5:	testq	%rdi, %rdi
10000baf8:	je	0x10000baff
10000bafa:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000baff:	movq	%r15, 8(%rbx)
10000bb03:	addq	$8, %rsp
10000bb07:	popq	%rbx
10000bb08:	popq	%r12
10000bb0a:	popq	%r13
10000bb0c:	popq	%r14
10000bb0e:	popq	%r15
10000bb10:	popq	%rbp
10000bb11:	retq
10000bb12:	callq	0x100006d02
10000bb17:	nop
10000bb18:	pushq	%rbp
10000bb19:	movq	%rsp, %rbp
10000bb1c:	pushq	%r15
10000bb1e:	pushq	%r14
10000bb20:	pushq	%r13
10000bb22:	pushq	%r12
10000bb24:	pushq	%rbx
10000bb25:	pushq	%rax
10000bb26:	movq	%rsi, %r15
10000bb29:	movq	%rdi, %rbx
10000bb2c:	movq	8(%rdi), %r14
10000bb30:	movq	16(%rdi), %rax
10000bb34:	cmpq	%rax, %r14
10000bb37:	jae	0x10000bb4a
10000bb39:	movb	(%r15), %al
10000bb3c:	movb	%al, (%r14)
10000bb3f:	incq	%r14
10000bb42:	movq	%r14, %r15
10000bb45:	jmp	0x10000bbd7
10000bb4a:	movq	(%rbx), %rdx
10000bb4d:	subq	%rdx, %r14
10000bb50:	movq	%r14, %rcx
10000bb53:	incq	%rcx
10000bb56:	js	0x10000bbea
10000bb5c:	movq	%rdx, -48(%rbp)
10000bb60:	subq	%rdx, %rax
10000bb63:	leaq	(%rax,%rax), %rdx
10000bb67:	cmpq	%rcx, %rdx
10000bb6a:	cmovaq	%rdx, %rcx
10000bb6e:	movabsq	$4611686018427387903, %rdx
10000bb78:	cmpq	%rdx, %rax
10000bb7b:	movabsq	$9223372036854775807, %r13
10000bb85:	cmovbq	%rcx, %r13
10000bb89:	testq	%r13, %r13
10000bb8c:	je	0x10000bb9b
10000bb8e:	movq	%r13, %rdi
10000bb91:	callq	0x100012678 ## symbol stub for: __Znwm
10000bb96:	movq	%rax, %r12
10000bb99:	jmp	0x10000bb9e
10000bb9b:	xorl	%r12d, %r12d
10000bb9e:	addq	%r12, %r13
10000bba1:	movb	(%r15), %al
10000bba4:	leaq	(%r12,%r14), %r15
10000bba8:	incq	%r15
10000bbab:	movb	%al, -1(%r15)
10000bbaf:	movq	%r12, %rdi
10000bbb2:	movq	-48(%rbp), %rsi
10000bbb6:	movq	%r14, %rdx
10000bbb9:	callq	0x10001273e ## symbol stub for: _memcpy
10000bbbe:	movq	-48(%rbp), %rdi
10000bbc2:	movq	%r12, (%rbx)
10000bbc5:	movq	%r15, 8(%rbx)
10000bbc9:	movq	%r13, 16(%rbx)
10000bbcd:	testq	%rdi, %rdi
10000bbd0:	je	0x10000bbd7
10000bbd2:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000bbd7:	movq	%r15, 8(%rbx)
10000bbdb:	addq	$8, %rsp
10000bbdf:	popq	%rbx
10000bbe0:	popq	%r12
10000bbe2:	popq	%r13
10000bbe4:	popq	%r14
10000bbe6:	popq	%r15
10000bbe8:	popq	%rbp
10000bbe9:	retq
10000bbea:	callq	0x100006d02
10000bbef:	pushq	%rbp
10000bbf0:	movq	%rsp, %rbp
10000bbf3:	pushq	%r14
10000bbf5:	pushq	%rbx
10000bbf6:	movl	$24, %edi
10000bbfb:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
10000bc00:	movq	%rax, %rbx
10000bc03:	movq	%rax, %rdi
10000bc06:	movl	$5, %esi
10000bc0b:	callq	0x100012558 ## symbol stub for: __ZNSt3__111regex_errorC1ENS_15regex_constants10error_typeE
10000bc10:	movq	37985(%rip), %rsi ## literal pool symbol address: __ZTINSt3__111regex_errorE
10000bc17:	movq	37906(%rip), %rdx ## literal pool symbol address: __ZNSt3__111regex_errorD1Ev
10000bc1e:	movq	%rbx, %rdi
10000bc21:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
10000bc26:	movq	%rax, %r14
10000bc29:	movq	%rbx, %rdi
10000bc2c:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
10000bc31:	movq	%r14, %rdi
10000bc34:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000bc39:	nop
10000bc3a:	pushq	%rbp
10000bc3b:	movq	%rsp, %rbp
10000bc3e:	pushq	%r15
10000bc40:	pushq	%r14
10000bc42:	pushq	%r13
10000bc44:	pushq	%r12
10000bc46:	pushq	%rbx
10000bc47:	subq	$136, %rsp
10000bc4e:	movq	%rsi, %r14
10000bc51:	cmpq	%rdx, %rsi
10000bc54:	je	0x10000be17
10000bc5a:	movb	(%r14), %sil
10000bc5d:	cmpb	$93, %sil
10000bc61:	je	0x10000be17
10000bc67:	movq	%rdx, %r15
10000bc6a:	movq	%rdi, %r12
10000bc6d:	leaq	1(%r14), %rax
10000bc71:	xorps	%xmm0, %xmm0
10000bc74:	movaps	%xmm0, -80(%rbp)
10000bc78:	movq	$0, -64(%rbp)
10000bc80:	cmpq	%rdx, %rax
10000bc83:	sete	%dl
10000bc86:	cmpb	$91, %sil
10000bc8a:	setne	%sil
10000bc8e:	orb	%dl, %sil
10000bc91:	jne	0x10000bcba
10000bc93:	movzbl	(%rax), %eax
10000bc96:	cmpl	$46, %eax
10000bc99:	je	0x10000bd2e
10000bc9f:	cmpl	$58, %eax
10000bca2:	je	0x10000bd14
10000bca4:	cmpl	$61, %eax
10000bca7:	jne	0x10000bcba
10000bca9:	leaq	2(%r14), %rsi
10000bcad:	movq	%r12, %rdi
10000bcb0:	movq	%r15, %rdx
10000bcb3:	callq	0x10000bff8
10000bcb8:	jmp	0x10000bd23
10000bcba:	movq	%rcx, -48(%rbp)
10000bcbe:	xorl	%ecx, %ecx
10000bcc0:	xorl	%eax, %eax
10000bcc2:	movl	$496, %ebx
10000bcc7:	andl	24(%r12), %ebx
10000bccc:	movl	%eax, %edx
10000bcce:	shrb	%dl
10000bcd0:	testb	$1, %al
10000bcd2:	movzbl	%dl, %edx
10000bcd5:	cmovneq	%rcx, %rdx
10000bcd9:	testq	%rdx, %rdx
10000bcdc:	jne	0x10000bd7d
10000bce2:	testl	$447, %ebx
10000bce8:	jne	0x10000bd57
10000bcea:	movb	(%r14), %cl
10000bced:	cmpb	$92, %cl
10000bcf0:	jne	0x10000bd5a
10000bcf2:	incq	%r14
10000bcf5:	testl	%ebx, %ebx
10000bcf7:	je	0x10000be97
10000bcfd:	leaq	-80(%rbp), %rcx
10000bd01:	movq	%r12, %rdi
10000bd04:	movq	%r14, %rsi
10000bd07:	movq	%r15, %rdx
10000bd0a:	callq	0x10000c3de
10000bd0f:	jmp	0x10000bead
10000bd14:	leaq	2(%r14), %rsi
10000bd18:	movq	%r12, %rdi
10000bd1b:	movq	%r15, %rdx
10000bd1e:	callq	0x10000c1aa
10000bd23:	movq	%rax, %rbx
10000bd26:	xorl	%r15d, %r15d
10000bd29:	jmp	0x10000be03
10000bd2e:	movq	%rcx, -48(%rbp)
10000bd32:	addq	$2, %r14
10000bd36:	leaq	-80(%rbp), %rcx
10000bd3a:	movq	%r12, %rdi
10000bd3d:	movq	%r14, %rsi
10000bd40:	movq	%r15, %rdx
10000bd43:	callq	0x10000c21a
10000bd48:	movq	%rax, %r14
10000bd4b:	movb	-80(%rbp), %al
10000bd4e:	movq	-72(%rbp), %rcx
10000bd52:	jmp	0x10000bcc2
10000bd57:	movb	(%r14), %cl
10000bd5a:	testb	$1, %al
10000bd5c:	jne	0x10000bd68
10000bd5e:	leaq	-79(%rbp), %rax
10000bd62:	movb	$2, -1(%rax)
10000bd66:	jmp	0x10000bd74
10000bd68:	movq	-64(%rbp), %rax
10000bd6c:	movq	$1, -72(%rbp)
10000bd74:	movb	%cl, (%rax)
10000bd76:	movb	$0, 1(%rax)
10000bd7a:	incq	%r14
10000bd7d:	movq	%r14, %r13
10000bd80:	cmpq	%r15, %r13
10000bd83:	je	0x10000bdab
10000bd85:	movb	(%r13), %cl
10000bd89:	cmpb	$93, %cl
10000bd8c:	je	0x10000bdab
10000bd8e:	leaq	1(%r13), %rax
10000bd92:	cmpq	%r15, %rax
10000bd95:	sete	%dl
10000bd98:	cmpb	$45, %cl
10000bd9b:	setne	%cl
10000bd9e:	orb	%dl, %cl
10000bda0:	jne	0x10000bdab
10000bda2:	cmpb	$93, (%rax)
10000bda5:	jne	0x10000be2f
10000bdab:	movzbl	-80(%rbp), %eax
10000bdaf:	testb	$1, %al
10000bdb1:	jne	0x10000bdc6
10000bdb3:	testl	%eax, %eax
10000bdb5:	movq	-48(%rbp), %rdi
10000bdb9:	je	0x10000bdfd
10000bdbb:	cmpl	$2, %eax
10000bdbe:	jne	0x10000bde7
10000bdc0:	leaq	-79(%rbp), %rax
10000bdc4:	jmp	0x10000bddd
10000bdc6:	movq	-72(%rbp), %rax
10000bdca:	testq	%rax, %rax
10000bdcd:	movq	-48(%rbp), %rdi
10000bdd1:	je	0x10000bdfd
10000bdd3:	cmpq	$1, %rax
10000bdd7:	jne	0x10000bded
10000bdd9:	movq	-64(%rbp), %rax
10000bddd:	movsbl	(%rax), %esi
10000bde0:	callq	0x10000ab42
10000bde5:	jmp	0x10000bdfd
10000bde7:	leaq	-79(%rbp), %rax
10000bdeb:	jmp	0x10000bdf1
10000bded:	movq	-64(%rbp), %rax
10000bdf1:	movsbl	(%rax), %esi
10000bdf4:	movsbl	1(%rax), %edx
10000bdf8:	callq	0x10000ca86
10000bdfd:	movb	$1, %r15b
10000be00:	movq	%r13, %r14
10000be03:	testb	$1, -80(%rbp)
10000be07:	je	0x10000be12
10000be09:	movq	-64(%rbp), %rdi
10000be0d:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000be12:	testb	%r15b, %r15b
10000be15:	je	0x10000be1a
10000be17:	movq	%r14, %rbx
10000be1a:	movq	%rbx, %rax
10000be1d:	addq	$136, %rsp
10000be24:	popq	%rbx
10000be25:	popq	%r12
10000be27:	popq	%r13
10000be29:	popq	%r14
10000be2b:	popq	%r15
10000be2d:	popq	%rbp
10000be2e:	retq
10000be2f:	xorps	%xmm0, %xmm0
10000be32:	movaps	%xmm0, -112(%rbp)
10000be36:	movq	$0, -96(%rbp)
10000be3e:	leaq	2(%r13), %r14
10000be42:	cmpq	%r15, %r14
10000be45:	je	0x10000be6d
10000be47:	cmpb	$91, (%rax)
10000be4a:	jne	0x10000be6d
10000be4c:	cmpb	$46, (%r14)
10000be50:	jne	0x10000be6d
10000be52:	addq	$3, %r13
10000be56:	leaq	-112(%rbp), %rcx
10000be5a:	movq	%r12, %rdi
10000be5d:	movq	%r13, %rsi
10000be60:	movq	%r15, %rdx
10000be63:	callq	0x10000c21a
10000be68:	movq	%rax, %r14
10000be6b:	jmp	0x10000bec2
10000be6d:	testl	$447, %ebx
10000be73:	jne	0x10000beb5
10000be75:	movb	(%rax), %al
10000be77:	cmpb	$92, %al
10000be79:	jne	0x10000beb7
10000be7b:	testl	%ebx, %ebx
10000be7d:	je	0x10000bec8
10000be7f:	leaq	-112(%rbp), %rcx
10000be83:	movq	%r12, %rdi
10000be86:	movq	%r14, %rsi
10000be89:	movq	%r15, %rdx
10000be8c:	callq	0x10000c3de
10000be91:	movq	-48(%rbp), %rbx
10000be95:	jmp	0x10000bee1
10000be97:	leaq	-80(%rbp), %rcx
10000be9b:	movq	%r12, %rdi
10000be9e:	movq	%r14, %rsi
10000bea1:	movq	%r15, %rdx
10000bea4:	movq	-48(%rbp), %r8
10000bea8:	callq	0x10000c2c8
10000bead:	movq	%rax, %r13
10000beb0:	jmp	0x10000bd80
10000beb5:	movb	(%rax), %al
10000beb7:	movb	$2, -112(%rbp)
10000bebb:	movb	%al, -111(%rbp)
10000bebe:	movb	$0, -110(%rbp)
10000bec2:	movq	-48(%rbp), %rbx
10000bec6:	jmp	0x10000bee4
10000bec8:	leaq	-112(%rbp), %rcx
10000becc:	movq	%r12, %rdi
10000becf:	movq	%r14, %rsi
10000bed2:	movq	%r15, %rdx
10000bed5:	movq	-48(%rbp), %rbx
10000bed9:	movq	%rbx, %r8
10000bedc:	callq	0x10000c2c8
10000bee1:	movq	%rax, %r14
10000bee4:	movq	-64(%rbp), %rax
10000bee8:	leaq	-176(%rbp), %rsi
10000beef:	movq	%rax, 16(%rsi)
10000bef3:	movaps	-80(%rbp), %xmm0
10000bef7:	movaps	%xmm0, (%rsi)
10000befa:	xorps	%xmm0, %xmm0
10000befd:	movaps	%xmm0, -80(%rbp)
10000bf01:	xorl	%eax, %eax
10000bf03:	movq	%rax, -64(%rbp)
10000bf07:	movb	-112(%rbp), %cl
10000bf0a:	movb	-111(%rbp), %dil
10000bf0e:	movb	-110(%rbp), %r8b
10000bf12:	movq	-109(%rbp), %r9
10000bf16:	movl	-101(%rbp), %r10d
10000bf1a:	movb	-97(%rbp), %r11b
10000bf1e:	leaq	-144(%rbp), %rdx
10000bf25:	movb	%cl, (%rdx)
10000bf27:	movb	%dil, 1(%rdx)
10000bf2b:	movb	%r8b, 2(%rdx)
10000bf2f:	movq	%r9, 3(%rdx)
10000bf33:	movl	%r10d, 11(%rdx)
10000bf37:	movb	%r11b, 15(%rdx)
10000bf3b:	movq	-96(%rbp), %rcx
10000bf3f:	movq	%rcx, 16(%rdx)
10000bf43:	movaps	%xmm0, -112(%rbp)
10000bf47:	movq	%rax, -96(%rbp)
10000bf4b:	movq	%rbx, %rdi
10000bf4e:	callq	0x10000c6dc
10000bf53:	testb	$1, -144(%rbp)
10000bf5a:	je	0x10000bf65
10000bf5c:	movq	-128(%rbp), %rdi
10000bf60:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000bf65:	testb	$1, -176(%rbp)
10000bf6c:	je	0x10000bf7a
10000bf6e:	movq	-160(%rbp), %rdi
10000bf75:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000bf7a:	testb	$1, -112(%rbp)
10000bf7e:	je	0x10000bf89
10000bf80:	movq	-96(%rbp), %rdi
10000bf84:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000bf89:	movb	$1, %r15b
10000bf8c:	jmp	0x10000be03
10000bf91:	jmp	0x10000bf95
10000bf93:	jmp	0x10000bf95
10000bf95:	movq	%rax, %rbx
10000bf98:	jmp	0x10000bfc6
10000bf9a:	jmp	0x10000bfdd
10000bf9c:	movq	%rax, %rbx
10000bf9f:	testb	$1, -144(%rbp)
10000bfa6:	je	0x10000bfb1
10000bfa8:	movq	-128(%rbp), %rdi
10000bfac:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000bfb1:	testb	$1, -176(%rbp)
10000bfb8:	je	0x10000bfc6
10000bfba:	movq	-160(%rbp), %rdi
10000bfc1:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000bfc6:	testb	$1, -112(%rbp)
10000bfca:	je	0x10000bfe0
10000bfcc:	movq	-96(%rbp), %rdi
10000bfd0:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000bfd5:	jmp	0x10000bfe0
10000bfd7:	jmp	0x10000bfdd
10000bfd9:	jmp	0x10000bfdd
10000bfdb:	jmp	0x10000bfdd
10000bfdd:	movq	%rax, %rbx
10000bfe0:	testb	$1, -80(%rbp)
10000bfe4:	je	0x10000bfef
10000bfe6:	movq	-64(%rbp), %rdi
10000bfea:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000bfef:	movq	%rbx, %rdi
10000bff2:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000bff7:	nop
10000bff8:	pushq	%rbp
10000bff9:	movq	%rsp, %rbp
10000bffc:	pushq	%r15
10000bffe:	pushq	%r14
10000c000:	pushq	%r12
10000c002:	pushq	%rbx
10000c003:	subq	$48, %rsp
10000c007:	movq	%rcx, %r14
10000c00a:	movq	%rdx, %rcx
10000c00d:	subq	%rsi, %rcx
10000c010:	cmpq	$2, %rcx
10000c014:	jl	0x10000c166
10000c01a:	movq	%rsi, %rax
10000c01d:	movq	%rdi, %r15
10000c020:	addq	$-2, %rcx
10000c024:	movq	%rsi, %rbx
10000c027:	leaq	1(%rbx), %rsi
10000c02b:	cmpb	$61, (%rbx)
10000c02e:	jne	0x10000c035
10000c030:	cmpb	$93, (%rsi)
10000c033:	je	0x10000c046
10000c035:	testq	%rcx, %rcx
10000c038:	je	0x10000c166
10000c03e:	decq	%rcx
10000c041:	movq	%rsi, %rbx
10000c044:	jmp	0x10000c027
10000c046:	cmpq	%rdx, %rbx
10000c049:	je	0x10000c166
10000c04f:	leaq	-56(%rbp), %r12
10000c053:	movq	%r12, %rdi
10000c056:	movq	%r15, %rsi
10000c059:	movq	%rax, %rdx
10000c05c:	movq	%rbx, %rcx
10000c05f:	xorl	%r8d, %r8d
10000c062:	callq	0x10000cb64
10000c067:	movzbl	(%r12), %ecx
10000c06c:	testb	$1, %cl
10000c06f:	jne	0x10000c082
10000c071:	testq	%rcx, %rcx
10000c074:	je	0x10000c16b
10000c07a:	leaq	-55(%rbp), %rdx
10000c07e:	shrl	%ecx
10000c080:	jmp	0x10000c093
10000c082:	movq	-48(%rbp), %rcx
10000c086:	testq	%rcx, %rcx
10000c089:	je	0x10000c16b
10000c08f:	movq	-40(%rbp), %rdx
10000c093:	addq	%rdx, %rcx
10000c096:	leaq	-80(%rbp), %rdi
10000c09a:	movq	%r15, %rsi
10000c09d:	xorl	%r8d, %r8d
10000c0a0:	callq	0x10000ccd4
10000c0a5:	movzbl	-80(%rbp), %eax
10000c0a9:	testb	$1, %al
10000c0ab:	je	0x10000c0b3
10000c0ad:	movq	-72(%rbp), %rax
10000c0b1:	jmp	0x10000c0b5
10000c0b3:	shrl	%eax
10000c0b5:	testq	%rax, %rax
10000c0b8:	je	0x10000c0cf
10000c0ba:	addq	$136, %r14
10000c0c1:	leaq	-80(%rbp), %rsi
10000c0c5:	movq	%r14, %rdi
10000c0c8:	callq	0x10000cdba
10000c0cd:	jmp	0x10000c134
10000c0cf:	movzbl	-56(%rbp), %eax
10000c0d3:	testb	$1, %al
10000c0d5:	je	0x10000c0dd
10000c0d7:	movq	-48(%rbp), %rcx
10000c0db:	jmp	0x10000c0e1
10000c0dd:	movl	%eax, %ecx
10000c0df:	shrl	%ecx
10000c0e1:	cmpq	$2, %rcx
10000c0e5:	je	0x10000c0fb
10000c0e7:	cmpq	$1, %rcx
10000c0eb:	jne	0x10000c172
10000c0f1:	testb	$1, %al
10000c0f3:	je	0x10000c125
10000c0f5:	movq	-40(%rbp), %rax
10000c0f9:	jmp	0x10000c129
10000c0fb:	leaq	-55(%rbp), %rcx
10000c0ff:	movq	15(%rcx), %rdx
10000c103:	leaq	1(%rdx), %rdi
10000c107:	testb	$1, %al
10000c109:	cmoveq	%rcx, %rdx
10000c10d:	movsbl	(%rdx), %esi
10000c110:	leaq	-54(%rbp), %rax
10000c114:	cmovneq	%rdi, %rax
10000c118:	movsbl	(%rax), %edx
10000c11b:	movq	%r14, %rdi
10000c11e:	callq	0x10000ca86
10000c123:	jmp	0x10000c134
10000c125:	leaq	-55(%rbp), %rax
10000c129:	movsbl	(%rax), %esi
10000c12c:	movq	%r14, %rdi
10000c12f:	callq	0x10000ab42
10000c134:	testb	$1, -80(%rbp)
10000c138:	je	0x10000c143
10000c13a:	movq	-64(%rbp), %rdi
10000c13e:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000c143:	testb	$1, -56(%rbp)
10000c147:	je	0x10000c152
10000c149:	movq	-40(%rbp), %rdi
10000c14d:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000c152:	addq	$2, %rbx
10000c156:	movq	%rbx, %rax
10000c159:	addq	$48, %rsp
10000c15d:	popq	%rbx
10000c15e:	popq	%r12
10000c160:	popq	%r14
10000c162:	popq	%r15
10000c164:	popq	%rbp
10000c165:	retq
10000c166:	callq	0x10000bbef
10000c16b:	callq	0x10000cb19
10000c170:	jmp	0x10000c177
10000c172:	callq	0x10000cb19
10000c177:	ud2
10000c179:	jmp	0x10000c17b
10000c17b:	movq	%rax, %rbx
10000c17e:	jmp	0x10000c192
10000c180:	movq	%rax, %rbx
10000c183:	testb	$1, -80(%rbp)
10000c187:	je	0x10000c192
10000c189:	movq	-64(%rbp), %rdi
10000c18d:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000c192:	testb	$1, -56(%rbp)
10000c196:	je	0x10000c1a1
10000c198:	movq	-40(%rbp), %rdi
10000c19c:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000c1a1:	movq	%rbx, %rdi
10000c1a4:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000c1a9:	nop
10000c1aa:	pushq	%rbp
10000c1ab:	movq	%rsp, %rbp
10000c1ae:	pushq	%r14
10000c1b0:	pushq	%rbx
10000c1b1:	movq	%rdx, %rax
10000c1b4:	subq	%rsi, %rax
10000c1b7:	cmpq	$2, %rax
10000c1bb:	jl	0x10000c20f
10000c1bd:	movq	%rcx, %rbx
10000c1c0:	addq	$-2, %rax
10000c1c4:	movq	%rsi, %r14
10000c1c7:	leaq	1(%r14), %rcx
10000c1cb:	cmpb	$58, (%r14)
10000c1cf:	jne	0x10000c1d6
10000c1d1:	cmpb	$93, (%rcx)
10000c1d4:	je	0x10000c1e3
10000c1d6:	testq	%rax, %rax
10000c1d9:	je	0x10000c20f
10000c1db:	decq	%rax
10000c1de:	movq	%rcx, %r14
10000c1e1:	jmp	0x10000c1c7
10000c1e3:	cmpq	%rdx, %r14
10000c1e6:	je	0x10000c20f
10000c1e8:	movl	24(%rdi), %ecx
10000c1eb:	andl	$1, %ecx
10000c1ee:	movq	%r14, %rdx
10000c1f1:	xorl	%r8d, %r8d
10000c1f4:	callq	0x10000d04c
10000c1f9:	testl	%eax, %eax
10000c1fb:	je	0x10000c214
10000c1fd:	orl	%eax, 160(%rbx)
10000c203:	addq	$2, %r14
10000c207:	movq	%r14, %rax
10000c20a:	popq	%rbx
10000c20b:	popq	%r14
10000c20d:	popq	%rbp
10000c20e:	retq
10000c20f:	callq	0x10000bbef
10000c214:	callq	0x10000d002
10000c219:	nop
10000c21a:	pushq	%rbp
10000c21b:	movq	%rsp, %rbp
10000c21e:	pushq	%r14
10000c220:	pushq	%rbx
10000c221:	subq	$32, %rsp
10000c225:	movq	%rcx, %rbx
10000c228:	movq	%rsi, %rax
10000c22b:	movq	%rdx, %rcx
10000c22e:	subq	%rsi, %rcx
10000c231:	cmpq	$2, %rcx
10000c235:	jl	0x10000c2bd
10000c23b:	movq	%rdi, %rsi
10000c23e:	addq	$-2, %rcx
10000c242:	movq	%rax, %r14
10000c245:	leaq	1(%r14), %rdi
10000c249:	cmpb	$46, (%r14)
10000c24d:	jne	0x10000c254
10000c24f:	cmpb	$93, (%rdi)
10000c252:	je	0x10000c261
10000c254:	testq	%rcx, %rcx
10000c257:	je	0x10000c2bd
10000c259:	decq	%rcx
10000c25c:	movq	%rdi, %r14
10000c25f:	jmp	0x10000c245
10000c261:	cmpq	%rdx, %r14
10000c264:	je	0x10000c2bd
10000c266:	leaq	-40(%rbp), %rdi
10000c26a:	movq	%rax, %rdx
10000c26d:	movq	%r14, %rcx
10000c270:	xorl	%r8d, %r8d
10000c273:	callq	0x10000cb64
10000c278:	testb	$1, (%rbx)
10000c27b:	je	0x10000c286
10000c27d:	movq	16(%rbx), %rdi
10000c281:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000c286:	movq	-24(%rbp), %rax
10000c28a:	movq	%rax, 16(%rbx)
10000c28e:	movups	-40(%rbp), %xmm0
10000c292:	movups	%xmm0, (%rbx)
10000c295:	movzbl	(%rbx), %eax
10000c298:	testb	$1, %al
10000c29a:	je	0x10000c2a2
10000c29c:	movq	8(%rbx), %rax
10000c2a0:	jmp	0x10000c2a4
10000c2a2:	shrl	%eax
10000c2a4:	decq	%rax
10000c2a7:	cmpq	$2, %rax
10000c2ab:	jae	0x10000c2c2
10000c2ad:	addq	$2, %r14
10000c2b1:	movq	%r14, %rax
10000c2b4:	addq	$32, %rsp
10000c2b8:	popq	%rbx
10000c2b9:	popq	%r14
10000c2bb:	popq	%rbp
10000c2bc:	retq
10000c2bd:	callq	0x10000bbef
10000c2c2:	callq	0x10000cb19
10000c2c7:	nop
10000c2c8:	pushq	%rbp
10000c2c9:	movq	%rsp, %rbp
10000c2cc:	pushq	%rbx
10000c2cd:	pushq	%rax
10000c2ce:	cmpq	%rdx, %rsi
10000c2d1:	je	0x10000c3d9
10000c2d7:	movq	%rsi, %rbx
10000c2da:	movzbl	(%rsi), %eax
10000c2dd:	cmpl	$97, %eax
10000c2e0:	jg	0x10000c301
10000c2e2:	cmpl	$82, %eax
10000c2e5:	jg	0x10000c321
10000c2e7:	testl	%eax, %eax
10000c2e9:	je	0x10000c366
10000c2eb:	cmpl	$68, %eax
10000c2ee:	jne	0x10000c39a
10000c2f4:	orb	$4, 165(%r8)
10000c2fc:	jmp	0x10000c3cc
10000c301:	cmpl	$114, %eax
10000c304:	jg	0x10000c345
10000c306:	cmpl	$98, %eax
10000c309:	je	0x10000c376
10000c30b:	cmpl	$100, %eax
10000c30e:	jne	0x10000c39a
10000c314:	orb	$4, 161(%r8)
10000c31c:	jmp	0x10000c3cc
10000c321:	cmpl	$83, %eax
10000c324:	je	0x10000c386
10000c326:	cmpl	$87, %eax
10000c329:	jne	0x10000c39a
10000c32b:	orb	$5, 165(%r8)
10000c333:	movq	%r8, %rdi
10000c336:	movl	$95, %esi
10000c33b:	callq	0x10000d0e6
10000c340:	jmp	0x10000c3cc
10000c345:	cmpl	$115, %eax
10000c348:	je	0x10000c390
10000c34a:	cmpl	$119, %eax
10000c34d:	jne	0x10000c39a
10000c34f:	orb	$5, 161(%r8)
10000c357:	movq	%r8, %rdi
10000c35a:	movl	$95, %esi
10000c35f:	callq	0x10000ab42
10000c364:	jmp	0x10000c3cc
10000c366:	testb	$1, (%rcx)
10000c369:	jne	0x10000c3a8
10000c36b:	movb	$2, (%rcx)
10000c36e:	incq	%rcx
10000c371:	movq	%rcx, %rax
10000c374:	jmp	0x10000c3b4
10000c376:	testb	$1, (%rcx)
10000c379:	jne	0x10000c3bb
10000c37b:	movb	$2, (%rcx)
10000c37e:	incq	%rcx
10000c381:	movq	%rcx, %rax
10000c384:	jmp	0x10000c3c7
10000c386:	orb	$64, 165(%r8)
10000c38e:	jmp	0x10000c3cc
10000c390:	orb	$64, 161(%r8)
10000c398:	jmp	0x10000c3cc
10000c39a:	movq	%rbx, %rsi
10000c39d:	addq	$8, %rsp
10000c3a1:	popq	%rbx
10000c3a2:	popq	%rbp
10000c3a3:	jmp	0x100009e5e
10000c3a8:	movq	16(%rcx), %rax
10000c3ac:	movq	$1, 8(%rcx)
10000c3b4:	movw	$0, (%rax)
10000c3b9:	jmp	0x10000c3cc
10000c3bb:	movq	16(%rcx), %rax
10000c3bf:	movq	$1, 8(%rcx)
10000c3c7:	movw	$8, (%rax)
10000c3cc:	incq	%rbx
10000c3cf:	movq	%rbx, %rax
10000c3d2:	addq	$8, %rsp
10000c3d6:	popq	%rbx
10000c3d7:	popq	%rbp
10000c3d8:	retq
10000c3d9:	callq	0x100009d0a
10000c3de:	pushq	%rbp
10000c3df:	movq	%rsp, %rbp
10000c3e2:	pushq	%r14
10000c3e4:	pushq	%rbx
10000c3e5:	cmpq	%rdx, %rsi
10000c3e8:	je	0x10000c6b2
10000c3ee:	movq	%rsi, %rbx
10000c3f1:	movb	(%rsi), %sil
10000c3f4:	movzbl	%sil, %eax
10000c3f8:	cmpl	$97, %eax
10000c3fb:	jg	0x10000c411
10000c3fd:	cmpl	$91, %eax
10000c400:	jg	0x10000c44c
10000c402:	cmpl	$34, %eax
10000c405:	je	0x10000c47a
10000c407:	cmpl	$47, %eax
10000c40a:	je	0x10000c47a
10000c40c:	jmp	0x10000c4de
10000c411:	leal	-110(%rax), %r8d
10000c415:	cmpl	$8, %r8d
10000c419:	ja	0x10000c48f
10000c41b:	leaq	662(%rip), %r9
10000c422:	movslq	(%r9,%r8,4), %r8
10000c426:	addq	%r9, %r8
10000c429:	jmpq	*%r8
10000c42c:	testq	%rcx, %rcx
10000c42f:	je	0x10000c61a
10000c435:	testb	$1, (%rcx)
10000c438:	jne	0x10000c679
10000c43e:	movb	$2, (%rcx)
10000c441:	incq	%rcx
10000c444:	movq	%rcx, %rax
10000c447:	jmp	0x10000c685
10000c44c:	cmpl	$92, %eax
10000c44f:	je	0x10000c47a
10000c451:	cmpl	$97, %eax
10000c454:	jne	0x10000c4de
10000c45a:	testq	%rcx, %rcx
10000c45d:	je	0x10000c5cd
10000c463:	testb	$1, (%rcx)
10000c466:	jne	0x10000c5de
10000c46c:	movb	$2, (%rcx)
10000c46f:	incq	%rcx
10000c472:	movq	%rcx, %rax
10000c475:	jmp	0x10000c5ea
10000c47a:	testq	%rcx, %rcx
10000c47d:	je	0x10000c4bd
10000c47f:	testb	$1, (%rcx)
10000c482:	jne	0x10000c4c6
10000c484:	movb	$2, (%rcx)
10000c487:	incq	%rcx
10000c48a:	movq	%rcx, %rax
10000c48d:	jmp	0x10000c4d2
10000c48f:	cmpl	$98, %eax
10000c492:	je	0x10000c5b1
10000c498:	cmpl	$102, %eax
10000c49b:	jne	0x10000c4de
10000c49d:	testq	%rcx, %rcx
10000c4a0:	je	0x10000c621
10000c4a6:	testb	$1, (%rcx)
10000c4a9:	jne	0x10000c68c
10000c4af:	movb	$2, (%rcx)
10000c4b2:	incq	%rcx
10000c4b5:	movq	%rcx, %rax
10000c4b8:	jmp	0x10000c698
10000c4bd:	movsbl	%sil, %esi
10000c4c1:	jmp	0x10000c62d
10000c4c6:	movq	16(%rcx), %rax
10000c4ca:	movq	$1, 8(%rcx)
10000c4d2:	movb	%sil, (%rax)
10000c4d5:	movb	$0, 1(%rax)
10000c4d9:	jmp	0x10000c632
10000c4de:	andb	$-8, %sil
10000c4e2:	cmpb	$48, %sil
10000c4e6:	jne	0x10000c6b2
10000c4ec:	addl	$-48, %eax
10000c4ef:	leaq	1(%rbx), %r14
10000c4f3:	cmpq	%rdx, %r14
10000c4f6:	je	0x10000c535
10000c4f8:	movzbl	(%r14), %esi
10000c4fc:	movl	%esi, %r8d
10000c4ff:	andb	$-8, %r8b
10000c503:	cmpb	$48, %r8b
10000c507:	jne	0x10000c535
10000c509:	leal	(%rsi,%rax,8), %eax
10000c50c:	addl	$-48, %eax
10000c50f:	leaq	2(%rbx), %r14
10000c513:	cmpq	%rdx, %r14
10000c516:	je	0x10000c535
10000c518:	movzbl	(%r14), %edx
10000c51c:	movl	%edx, %esi
10000c51e:	andb	$-8, %sil
10000c522:	cmpb	$48, %sil
10000c526:	jne	0x10000c535
10000c528:	addq	$3, %rbx
10000c52c:	leal	(%rdx,%rax,8), %eax
10000c52f:	addl	$-48, %eax
10000c532:	movq	%rbx, %r14
10000c535:	testq	%rcx, %rcx
10000c538:	je	0x10000c5d4
10000c53e:	testb	$1, (%rcx)
10000c541:	jne	0x10000c5f1
10000c547:	movb	$2, (%rcx)
10000c54a:	incq	%rcx
10000c54d:	movq	%rcx, %rdx
10000c550:	jmp	0x10000c5fd
10000c555:	testq	%rcx, %rcx
10000c558:	je	0x10000c605
10000c55e:	testb	$1, (%rcx)
10000c561:	jne	0x10000c640
10000c567:	movb	$2, (%rcx)
10000c56a:	incq	%rcx
10000c56d:	movq	%rcx, %rax
10000c570:	jmp	0x10000c64c
10000c575:	testq	%rcx, %rcx
10000c578:	je	0x10000c60c
10000c57e:	testb	$1, (%rcx)
10000c581:	jne	0x10000c653
10000c587:	movb	$2, (%rcx)
10000c58a:	incq	%rcx
10000c58d:	movq	%rcx, %rax
10000c590:	jmp	0x10000c65f
10000c595:	testq	%rcx, %rcx
10000c598:	je	0x10000c613
10000c59a:	testb	$1, (%rcx)
10000c59d:	jne	0x10000c666
10000c5a3:	movb	$2, (%rcx)
10000c5a6:	incq	%rcx
10000c5a9:	movq	%rcx, %rax
10000c5ac:	jmp	0x10000c672
10000c5b1:	testq	%rcx, %rcx
10000c5b4:	je	0x10000c628
10000c5b6:	testb	$1, (%rcx)
10000c5b9:	jne	0x10000c69f
10000c5bf:	movb	$2, (%rcx)
10000c5c2:	incq	%rcx
10000c5c5:	movq	%rcx, %rax
10000c5c8:	jmp	0x10000c6ab
10000c5cd:	movl	$7, %esi
10000c5d2:	jmp	0x10000c62d
10000c5d4:	movsbl	%al, %esi
10000c5d7:	callq	0x10000a2c8
10000c5dc:	jmp	0x10000c638
10000c5de:	movq	16(%rcx), %rax
10000c5e2:	movq	$1, 8(%rcx)
10000c5ea:	movw	$7, (%rax)
10000c5ef:	jmp	0x10000c632
10000c5f1:	movq	16(%rcx), %rdx
10000c5f5:	movq	$1, 8(%rcx)
10000c5fd:	movb	%al, (%rdx)
10000c5ff:	movb	$0, 1(%rdx)
10000c603:	jmp	0x10000c638
10000c605:	movl	$9, %esi
10000c60a:	jmp	0x10000c62d
10000c60c:	movl	$13, %esi
10000c611:	jmp	0x10000c62d
10000c613:	movl	$11, %esi
10000c618:	jmp	0x10000c62d
10000c61a:	movl	$10, %esi
10000c61f:	jmp	0x10000c62d
10000c621:	movl	$12, %esi
10000c626:	jmp	0x10000c62d
10000c628:	movl	$8, %esi
10000c62d:	callq	0x10000a2c8
10000c632:	incq	%rbx
10000c635:	movq	%rbx, %r14
10000c638:	movq	%r14, %rax
10000c63b:	popq	%rbx
10000c63c:	popq	%r14
10000c63e:	popq	%rbp
10000c63f:	retq
10000c640:	movq	16(%rcx), %rax
10000c644:	movq	$1, 8(%rcx)
10000c64c:	movw	$9, (%rax)
10000c651:	jmp	0x10000c632
10000c653:	movq	16(%rcx), %rax
10000c657:	movq	$1, 8(%rcx)
10000c65f:	movw	$13, (%rax)
10000c664:	jmp	0x10000c632
10000c666:	movq	16(%rcx), %rax
10000c66a:	movq	$1, 8(%rcx)
10000c672:	movw	$11, (%rax)
10000c677:	jmp	0x10000c632
10000c679:	movq	16(%rcx), %rax
10000c67d:	movq	$1, 8(%rcx)
10000c685:	movw	$10, (%rax)
10000c68a:	jmp	0x10000c632
10000c68c:	movq	16(%rcx), %rax
10000c690:	movq	$1, 8(%rcx)
10000c698:	movw	$12, (%rax)
10000c69d:	jmp	0x10000c632
10000c69f:	movq	16(%rcx), %rax
10000c6a3:	movq	$1, 8(%rcx)
10000c6ab:	movw	$8, (%rax)
10000c6b0:	jmp	0x10000c632
10000c6b2:	callq	0x100009d0a
10000c6b7:	nop
10000c6b8:	je	0x10000c6b7
	.byte 0xff #bad opcode
10000c6bb:	jmpq	*(%rsi)
	.byte 0xfe #bad opcode
	.byte 0xff #bad opcode
10000c6bf:	jmpq	*(%rsi)
	.byte 0xfe #bad opcode
	.byte 0xff #bad opcode
10000c6c3:	jmpq	*(%rsi)
	.byte 0xfe #bad opcode
	.byte 0xff #bad opcode
	.byte 0xff #bad opcode
10000c6c8:	movl	$654311422, %ebp
	.byte 0xfe #bad opcode
	.byte 0xff #bad opcode
10000c6cf:	lcalll	*654311422(%rbp)
	.byte 0xfe #bad opcode
	.byte 0xff #bad opcode
	.byte 0xff #bad opcode
	.byte 0xdd #bad opcode
	.byte 0xfe #bad opcode
	.byte 0xff #bad opcode
10000c6db:	callq	*72(%rbp)
10000c6de:	movl	%esp, %ebp
10000c6e0:	pushq	%r15
10000c6e2:	pushq	%r14
10000c6e4:	pushq	%r13
10000c6e6:	pushq	%r12
10000c6e8:	pushq	%rbx
10000c6e9:	subq	$120, %rsp
10000c6ed:	movq	%rdx, %r14
10000c6f0:	movq	%rsi, %r15
10000c6f3:	cmpb	$1, 170(%rdi)
10000c6fa:	movq	%rdi, -48(%rbp)
10000c6fe:	jne	0x10000c75c
10000c700:	leaq	1(%r15), %r12
10000c704:	cmpb	$0, 169(%rdi)
10000c70b:	je	0x10000c771
10000c70d:	xorl	%ebx, %ebx
10000c70f:	movzbl	(%r15), %eax
10000c713:	testb	$1, %al
10000c715:	jne	0x10000c71d
10000c717:	movl	%eax, %ecx
10000c719:	shrl	%ecx
10000c71b:	jmp	0x10000c721
10000c71d:	movq	8(%r15), %rcx
10000c721:	cmpq	%rcx, %rbx
10000c724:	jae	0x10000c7ae
10000c72a:	movq	%r12, %rcx
10000c72d:	testb	$1, %al
10000c72f:	je	0x10000c735
10000c731:	movq	16(%r15), %rcx
10000c735:	movsbl	(%rcx,%rbx), %esi
10000c739:	movq	24(%rdi), %rdi
10000c73d:	movq	(%rdi), %rax
10000c740:	callq	*40(%rax)
10000c743:	testb	$1, (%r15)
10000c747:	movq	%r12, %rcx
10000c74a:	je	0x10000c750
10000c74c:	movq	16(%r15), %rcx
10000c750:	movb	%al, (%rcx,%rbx)
10000c753:	incq	%rbx
10000c756:	movq	-48(%rbp), %rdi
10000c75a:	jmp	0x10000c70f
10000c75c:	movzbl	(%r15), %eax
10000c760:	testb	$1, %al
10000c762:	jne	0x10000c925
10000c768:	movl	%eax, %ecx
10000c76a:	shrl	%ecx
10000c76c:	jmp	0x10000c929
10000c771:	xorl	%eax, %eax
10000c773:	movzbl	(%r15), %ecx
10000c777:	testb	$1, %cl
10000c77a:	jne	0x10000c782
10000c77c:	movl	%ecx, %edx
10000c77e:	shrl	%edx
10000c780:	jmp	0x10000c786
10000c782:	movq	8(%r15), %rdx
10000c786:	cmpq	%rdx, %rax
10000c789:	jae	0x10000c7fd
10000c78b:	movq	%r12, %rdx
10000c78e:	testb	$1, %cl
10000c791:	je	0x10000c797
10000c793:	movq	16(%r15), %rdx
10000c797:	movq	%r12, %rsi
10000c79a:	testb	$1, %cl
10000c79d:	je	0x10000c7a3
10000c79f:	movq	16(%r15), %rsi
10000c7a3:	movb	(%rdx,%rax), %cl
10000c7a6:	movb	%cl, (%rsi,%rax)
10000c7a9:	incq	%rax
10000c7ac:	jmp	0x10000c773
10000c7ae:	leaq	1(%r14), %r13
10000c7b2:	xorl	%ebx, %ebx
10000c7b4:	movzbl	(%r14), %eax
10000c7b8:	testb	$1, %al
10000c7ba:	jne	0x10000c7c2
10000c7bc:	movl	%eax, %ecx
10000c7be:	shrl	%ecx
10000c7c0:	jmp	0x10000c7c6
10000c7c2:	movq	8(%r14), %rcx
10000c7c6:	cmpq	%rcx, %rbx
10000c7c9:	jae	0x10000c83f
10000c7cb:	movq	%r13, %rcx
10000c7ce:	testb	$1, %al
10000c7d0:	je	0x10000c7d6
10000c7d2:	movq	16(%r14), %rcx
10000c7d6:	movsbl	(%rcx,%rbx), %esi
10000c7da:	movq	24(%rdi), %rdi
10000c7de:	movq	(%rdi), %rax
10000c7e1:	callq	*40(%rax)
10000c7e4:	testb	$1, (%r14)
10000c7e8:	movq	%r13, %rcx
10000c7eb:	je	0x10000c7f1
10000c7ed:	movq	16(%r14), %rcx
10000c7f1:	movb	%al, (%rcx,%rbx)
10000c7f4:	incq	%rbx
10000c7f7:	movq	-48(%rbp), %rdi
10000c7fb:	jmp	0x10000c7b4
10000c7fd:	leaq	1(%r14), %rax
10000c801:	xorl	%ecx, %ecx
10000c803:	movzbl	(%r14), %edx
10000c807:	testb	$1, %dl
10000c80a:	jne	0x10000c812
10000c80c:	movl	%edx, %esi
10000c80e:	shrl	%esi
10000c810:	jmp	0x10000c816
10000c812:	movq	8(%r14), %rsi
10000c816:	cmpq	%rsi, %rcx
10000c819:	jae	0x10000c83f
10000c81b:	movq	%rax, %rsi
10000c81e:	testb	$1, %dl
10000c821:	je	0x10000c827
10000c823:	movq	16(%r14), %rsi
10000c827:	movq	%rax, %r8
10000c82a:	testb	$1, %dl
10000c82d:	je	0x10000c833
10000c82f:	movq	16(%r14), %r8
10000c833:	movb	(%rsi,%rcx), %dl
10000c836:	movb	%dl, (%r8,%rcx)
10000c83a:	incq	%rcx
10000c83d:	jmp	0x10000c803
10000c83f:	leaq	16(%rdi), %r13
10000c843:	movzbl	(%r15), %ecx
10000c847:	testb	$1, %cl
10000c84a:	jne	0x10000c850
10000c84c:	shrl	%ecx
10000c84e:	jmp	0x10000c858
10000c850:	movq	8(%r15), %rcx
10000c854:	movq	16(%r15), %r12
10000c858:	addq	%r12, %rcx
10000c85b:	leaq	-112(%rbp), %rdi
10000c85f:	movq	%r13, %rsi
10000c862:	movq	%r12, %rdx
10000c865:	callq	0x10000d2d2
10000c86a:	movzbl	(%r14), %ecx
10000c86e:	testb	$1, %cl
10000c871:	jne	0x10000c87a
10000c873:	incq	%r14
10000c876:	shrl	%ecx
10000c878:	jmp	0x10000c882
10000c87a:	movq	8(%r14), %rcx
10000c87e:	movq	16(%r14), %r14
10000c882:	addq	%r14, %rcx
10000c885:	leaq	-80(%rbp), %rdi
10000c889:	movq	%r13, %rsi
10000c88c:	movq	%r14, %rdx
10000c88f:	callq	0x10000d2d2
10000c894:	movq	-48(%rbp), %rdi
10000c898:	addq	$88, %rdi
10000c89c:	movq	-96(%rbp), %rax
10000c8a0:	leaq	-160(%rbp), %rsi
10000c8a7:	movq	%rax, 16(%rsi)
10000c8ab:	movaps	-112(%rbp), %xmm0
10000c8af:	movaps	%xmm0, (%rsi)
10000c8b2:	xorps	%xmm0, %xmm0
10000c8b5:	movaps	%xmm0, -112(%rbp)
10000c8b9:	xorl	%eax, %eax
10000c8bb:	movq	%rax, -96(%rbp)
10000c8bf:	movaps	-80(%rbp), %xmm1
10000c8c3:	movups	%xmm1, 24(%rsi)
10000c8c7:	movq	-64(%rbp), %rcx
10000c8cb:	movq	%rcx, 40(%rsi)
10000c8cf:	movaps	%xmm0, -80(%rbp)
10000c8d3:	movq	%rax, -64(%rbp)
10000c8d7:	callq	0x10000d148
10000c8dc:	testb	$1, -136(%rbp)
10000c8e3:	je	0x10000c8ee
10000c8e5:	movq	-120(%rbp), %rdi
10000c8e9:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000c8ee:	testb	$1, -160(%rbp)
10000c8f5:	je	0x10000c903
10000c8f7:	movq	-144(%rbp), %rdi
10000c8fe:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000c903:	testb	$1, -80(%rbp)
10000c907:	je	0x10000c912
10000c909:	movq	-64(%rbp), %rdi
10000c90d:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000c912:	testb	$1, -112(%rbp)
10000c916:	je	0x10000ca26
10000c91c:	movq	-96(%rbp), %rdi
10000c920:	jmp	0x10000ca21
10000c925:	movq	8(%r15), %rcx
10000c929:	cmpq	$1, %rcx
10000c92d:	jne	0x10000ca35
10000c933:	movzbl	(%r14), %ecx
10000c937:	testb	$1, %cl
10000c93a:	jne	0x10000c940
10000c93c:	shrl	%ecx
10000c93e:	jmp	0x10000c944
10000c940:	movq	8(%r14), %rcx
10000c944:	cmpq	$1, %rcx
10000c948:	jne	0x10000ca35
10000c94e:	cmpb	$1, 169(%rdi)
10000c955:	jne	0x10000c9bb
10000c957:	testb	$1, %al
10000c959:	jne	0x10000c961
10000c95b:	leaq	1(%r15), %rax
10000c95f:	jmp	0x10000c965
10000c961:	movq	16(%r15), %rax
10000c965:	movsbl	(%rax), %esi
10000c968:	movq	24(%rdi), %rdi
10000c96c:	movq	(%rdi), %rax
10000c96f:	callq	*40(%rax)
10000c972:	testb	$1, (%r15)
10000c976:	jne	0x10000c97e
10000c978:	leaq	1(%r15), %rcx
10000c97c:	jmp	0x10000c982
10000c97e:	movq	16(%r15), %rcx
10000c982:	movb	%al, (%rcx)
10000c984:	testb	$1, (%r14)
10000c988:	movq	-48(%rbp), %rcx
10000c98c:	jne	0x10000c994
10000c98e:	leaq	1(%r14), %rax
10000c992:	jmp	0x10000c998
10000c994:	movq	16(%r14), %rax
10000c998:	movsbl	(%rax), %esi
10000c99b:	movq	24(%rcx), %rdi
10000c99f:	movq	(%rdi), %rax
10000c9a2:	callq	*40(%rax)
10000c9a5:	testb	$1, (%r14)
10000c9a9:	jne	0x10000c9b1
10000c9ab:	leaq	1(%r14), %rcx
10000c9af:	jmp	0x10000c9b5
10000c9b1:	movq	16(%r14), %rcx
10000c9b5:	movb	%al, (%rcx)
10000c9b7:	movq	-48(%rbp), %rdi
10000c9bb:	addq	$88, %rdi
10000c9bf:	movq	16(%r15), %rax
10000c9c3:	leaq	-160(%rbp), %rsi
10000c9ca:	movq	%rax, 16(%rsi)
10000c9ce:	movups	(%r15), %xmm0
10000c9d2:	movaps	%xmm0, (%rsi)
10000c9d5:	xorps	%xmm0, %xmm0
10000c9d8:	movups	%xmm0, (%r15)
10000c9dc:	xorl	%eax, %eax
10000c9de:	movq	%rax, 16(%r15)
10000c9e2:	movq	16(%r14), %rcx
10000c9e6:	movq	%rcx, 40(%rsi)
10000c9ea:	movups	(%r14), %xmm1
10000c9ee:	movups	%xmm1, 24(%rsi)
10000c9f2:	movups	%xmm0, (%r14)
10000c9f6:	movq	%rax, 16(%r14)
10000c9fa:	callq	0x10000d148
10000c9ff:	testb	$1, -136(%rbp)
10000ca06:	je	0x10000ca11
10000ca08:	movq	-120(%rbp), %rdi
10000ca0c:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000ca11:	testb	$1, -160(%rbp)
10000ca18:	je	0x10000ca26
10000ca1a:	movq	-144(%rbp), %rdi
10000ca21:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000ca26:	addq	$120, %rsp
10000ca2a:	popq	%rbx
10000ca2b:	popq	%r12
10000ca2d:	popq	%r13
10000ca2f:	popq	%r14
10000ca31:	popq	%r15
10000ca33:	popq	%rbp
10000ca34:	retq
10000ca35:	callq	0x10000d360
10000ca3a:	movq	%rax, %rbx
10000ca3d:	leaq	-160(%rbp), %rdi
10000ca44:	callq	0x10000b632
10000ca49:	jmp	0x10000ca7d
10000ca4b:	movq	%rax, %rbx
10000ca4e:	leaq	-160(%rbp), %rdi
10000ca55:	callq	0x10000b632
10000ca5a:	testb	$1, -80(%rbp)
10000ca5e:	je	0x10000ca6e
10000ca60:	movq	-64(%rbp), %rdi
10000ca64:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000ca69:	jmp	0x10000ca6e
10000ca6b:	movq	%rax, %rbx
10000ca6e:	testb	$1, -112(%rbp)
10000ca72:	je	0x10000ca7d
10000ca74:	movq	-96(%rbp), %rdi
10000ca78:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000ca7d:	movq	%rbx, %rdi
10000ca80:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000ca85:	nop
10000ca86:	pushq	%rbp
10000ca87:	movq	%rsp, %rbp
10000ca8a:	pushq	%r15
10000ca8c:	pushq	%r14
10000ca8e:	pushq	%r12
10000ca90:	pushq	%rbx
10000ca91:	subq	$16, %rsp
10000ca95:	movl	%edx, %r15d
10000ca98:	movq	%rdi, %r14
10000ca9b:	cmpb	$1, 169(%rdi)
10000caa2:	jne	0x10000cadf
10000caa4:	leaq	112(%r14), %rbx
10000caa8:	movq	24(%r14), %rdi
10000caac:	movq	(%rdi), %rax
10000caaf:	movsbl	%sil, %esi
10000cab3:	callq	*40(%rax)
10000cab6:	movl	%eax, %r12d
10000cab9:	movq	24(%r14), %rdi
10000cabd:	movq	(%rdi), %rax
10000cac0:	movsbl	%r15b, %esi
10000cac4:	callq	*40(%rax)
10000cac7:	movzbl	%al, %eax
10000caca:	shll	$8, %eax
10000cacd:	movzbl	%r12b, %ecx
10000cad1:	orl	%eax, %ecx
10000cad3:	leaq	-38(%rbp), %rsi
10000cad7:	movw	%cx, (%rsi)
10000cada:	movq	%rbx, %rdi
10000cadd:	jmp	0x10000cb07
10000cadf:	leaq	112(%r14), %rdi
10000cae3:	movzbl	%r15b, %ecx
10000cae7:	shll	$8, %ecx
10000caea:	movzbl	%sil, %eax
10000caee:	orl	%ecx, %eax
10000caf0:	cmpb	$1, 170(%r14)
10000caf8:	jne	0x10000cb00
10000cafa:	leaq	-36(%rbp), %rsi
10000cafe:	jmp	0x10000cb04
10000cb00:	leaq	-34(%rbp), %rsi
10000cb04:	movw	%ax, (%rsi)
10000cb07:	callq	0x10000d432
10000cb0c:	addq	$16, %rsp
10000cb10:	popq	%rbx
10000cb11:	popq	%r12
10000cb13:	popq	%r14
10000cb15:	popq	%r15
10000cb17:	popq	%rbp
10000cb18:	retq
10000cb19:	pushq	%rbp
10000cb1a:	movq	%rsp, %rbp
10000cb1d:	pushq	%r14
10000cb1f:	pushq	%rbx
10000cb20:	movl	$24, %edi
10000cb25:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
10000cb2a:	movq	%rax, %rbx
10000cb2d:	movq	%rax, %rdi
10000cb30:	movl	$1, %esi
10000cb35:	callq	0x100012558 ## symbol stub for: __ZNSt3__111regex_errorC1ENS_15regex_constants10error_typeE
10000cb3a:	movq	34103(%rip), %rsi ## literal pool symbol address: __ZTINSt3__111regex_errorE
10000cb41:	movq	34024(%rip), %rdx ## literal pool symbol address: __ZNSt3__111regex_errorD1Ev
10000cb48:	movq	%rbx, %rdi
10000cb4b:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
10000cb50:	movq	%rax, %r14
10000cb53:	movq	%rbx, %rdi
10000cb56:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
10000cb5b:	movq	%r14, %rdi
10000cb5e:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000cb63:	nop
10000cb64:	pushq	%rbp
10000cb65:	movq	%rsp, %rbp
10000cb68:	pushq	%r15
10000cb6a:	pushq	%r14
10000cb6c:	pushq	%rbx
10000cb6d:	subq	$56, %rsp
10000cb71:	movq	%rsi, %r14
10000cb74:	movq	%rdi, %rbx
10000cb77:	movq	%rcx, %rax
10000cb7a:	subq	%rdx, %rax
10000cb7d:	leaq	-48(%rbp), %r15
10000cb81:	movq	%r15, %rdi
10000cb84:	movq	%rdx, %rsi
10000cb87:	movq	%rcx, %rdx
10000cb8a:	movq	%rax, %rcx
10000cb8d:	callq	0x10000b8ca
10000cb92:	xorps	%xmm0, %xmm0
10000cb95:	movups	%xmm0, (%rbx)
10000cb98:	movq	$0, 16(%rbx)
10000cba0:	movb	(%r15), %al
10000cba3:	testb	$1, %al
10000cba5:	jne	0x10000cbb1
10000cba7:	testb	%al, %al
10000cba9:	je	0x10000cbe8
10000cbab:	leaq	-47(%rbp), %rsi
10000cbaf:	jmp	0x10000cbbc
10000cbb1:	cmpq	$0, -40(%rbp)
10000cbb6:	je	0x10000cbe8
10000cbb8:	movq	-32(%rbp), %rsi
10000cbbc:	leaq	-72(%rbp), %rdi
10000cbc0:	callq	0x1000125ee ## symbol stub for: __ZNSt3__120__get_collation_nameEPKc
10000cbc5:	movq	-56(%rbp), %rax
10000cbc9:	movq	%rax, 16(%rbx)
10000cbcd:	movups	-72(%rbp), %xmm0
10000cbd1:	movups	%xmm0, (%rbx)
10000cbd4:	movzbl	(%rbx), %eax
10000cbd7:	testb	$1, %al
10000cbd9:	je	0x10000cbe1
10000cbdb:	movq	8(%rbx), %rax
10000cbdf:	jmp	0x10000cbe3
10000cbe1:	shrl	%eax
10000cbe3:	testq	%rax, %rax
10000cbe6:	je	0x10000cc05
10000cbe8:	testb	$1, -48(%rbp)
10000cbec:	je	0x10000cbf7
10000cbee:	movq	-32(%rbp), %rdi
10000cbf2:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000cbf7:	movq	%rbx, %rax
10000cbfa:	addq	$56, %rsp
10000cbfe:	popq	%rbx
10000cbff:	popq	%r14
10000cc01:	popq	%r15
10000cc03:	popq	%rbp
10000cc04:	retq
10000cc05:	movzbl	-48(%rbp), %ecx
10000cc09:	testb	$1, %cl
10000cc0c:	jne	0x10000cc1b
10000cc0e:	cmpb	$6, %cl
10000cc11:	jae	0x10000cbe8
10000cc13:	leaq	-47(%rbp), %rdx
10000cc17:	shrl	%ecx
10000cc19:	jmp	0x10000cc29
10000cc1b:	movq	-40(%rbp), %rcx
10000cc1f:	cmpq	$2, %rcx
10000cc23:	ja	0x10000cbe8
10000cc25:	movq	-32(%rbp), %rdx
10000cc29:	movq	16(%r14), %rsi
10000cc2d:	addq	%rdx, %rcx
10000cc30:	movq	(%rsi), %rax
10000cc33:	leaq	-72(%rbp), %rdi
10000cc37:	callq	*32(%rax)
10000cc3a:	testb	$1, (%rbx)
10000cc3d:	je	0x10000cc48
10000cc3f:	movq	16(%rbx), %rdi
10000cc43:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000cc48:	movq	-56(%rbp), %rax
10000cc4c:	movq	%rax, 16(%rbx)
10000cc50:	movups	-72(%rbp), %xmm0
10000cc54:	movups	%xmm0, (%rbx)
10000cc57:	movzbl	(%rbx), %eax
10000cc5a:	testb	$1, %al
10000cc5c:	jne	0x10000cc72
10000cc5e:	cmpl	$2, %eax
10000cc61:	je	0x10000cc82
10000cc63:	cmpl	$24, %eax
10000cc66:	je	0x10000cc82
10000cc68:	movw	$0, (%rbx)
10000cc6d:	jmp	0x10000cbe8
10000cc72:	movq	8(%rbx), %rax
10000cc76:	cmpq	$12, %rax
10000cc7a:	je	0x10000cc82
10000cc7c:	cmpq	$1, %rax
10000cc80:	jne	0x10000cc93
10000cc82:	leaq	-48(%rbp), %rsi
10000cc86:	movq	%rbx, %rdi
10000cc89:	callq	0x100012582 ## symbol stub for: __ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEaSERKS5_
10000cc8e:	jmp	0x10000cbe8
10000cc93:	movq	16(%rbx), %rax
10000cc97:	movb	$0, (%rax)
10000cc9a:	movq	$0, 8(%rbx)
10000cca2:	jmp	0x10000cbe8
10000cca7:	jmp	0x10000ccab
10000cca9:	jmp	0x10000ccab
10000ccab:	movq	%rax, %r14
10000ccae:	testb	$1, (%rbx)
10000ccb1:	je	0x10000ccbc
10000ccb3:	movq	16(%rbx), %rdi
10000ccb7:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000ccbc:	testb	$1, -48(%rbp)
10000ccc0:	je	0x10000cccb
10000ccc2:	movq	-32(%rbp), %rdi
10000ccc6:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000cccb:	movq	%r14, %rdi
10000ccce:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000ccd3:	nop
10000ccd4:	pushq	%rbp
10000ccd5:	movq	%rsp, %rbp
10000ccd8:	pushq	%r15
10000ccda:	pushq	%r14
10000ccdc:	pushq	%rbx
10000ccdd:	subq	$24, %rsp
10000cce1:	movq	%rsi, %r14
10000cce4:	movq	%rdi, %rbx
10000cce7:	movq	%rcx, %rax
10000ccea:	subq	%rdx, %rax
10000cced:	leaq	-48(%rbp), %r15
10000ccf1:	movq	%r15, %rdi
10000ccf4:	movq	%rdx, %rsi
10000ccf7:	movq	%rcx, %rdx
10000ccfa:	movq	%rax, %rcx
10000ccfd:	callq	0x10000b8ca
10000cd02:	movq	16(%r14), %rsi
10000cd06:	movzbl	(%r15), %ecx
10000cd0a:	testb	$1, %cl
10000cd0d:	je	0x10000cd19
10000cd0f:	movq	-32(%rbp), %rdx
10000cd13:	movq	-40(%rbp), %rcx
10000cd17:	jmp	0x10000cd1f
10000cd19:	shrl	%ecx
10000cd1b:	leaq	-47(%rbp), %rdx
10000cd1f:	addq	%rdx, %rcx
10000cd22:	movq	(%rsi), %rax
10000cd25:	movq	%rbx, %rdi
10000cd28:	callq	*32(%rax)
10000cd2b:	movzbl	(%rbx), %eax
10000cd2e:	testb	$1, %al
10000cd30:	je	0x10000cd38
10000cd32:	movq	8(%rbx), %rcx
10000cd36:	jmp	0x10000cd3c
10000cd38:	movl	%eax, %ecx
10000cd3a:	shrl	%ecx
10000cd3c:	cmpq	$1, %rcx
10000cd40:	je	0x10000cd83
10000cd42:	cmpq	$12, %rcx
10000cd46:	jne	0x10000cd69
10000cd48:	movq	16(%rbx), %rcx
10000cd4c:	leaq	3(%rcx), %rdx
10000cd50:	leaq	4(%rbx), %rsi
10000cd54:	leaq	1(%rbx), %rdi
10000cd58:	testb	$1, %al
10000cd5a:	cmoveq	%rsi, %rdx
10000cd5e:	cmovneq	%rcx, %rdi
10000cd62:	movb	(%rdx), %al
10000cd64:	movb	%al, 11(%rdi)
10000cd67:	jmp	0x10000cd83
10000cd69:	testb	$1, %al
10000cd6b:	jne	0x10000cd74
10000cd6d:	movw	$0, (%rbx)
10000cd72:	jmp	0x10000cd83
10000cd74:	movq	16(%rbx), %rax
10000cd78:	movb	$0, (%rax)
10000cd7b:	movq	$0, 8(%rbx)
10000cd83:	testb	$1, -48(%rbp)
10000cd87:	je	0x10000cd92
10000cd89:	movq	-32(%rbp), %rdi
10000cd8d:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000cd92:	movq	%rbx, %rax
10000cd95:	addq	$24, %rsp
10000cd99:	popq	%rbx
10000cd9a:	popq	%r14
10000cd9c:	popq	%r15
10000cd9e:	popq	%rbp
10000cd9f:	retq
10000cda0:	movq	%rax, %rbx
10000cda3:	testb	$1, -48(%rbp)
10000cda7:	je	0x10000cdb2
10000cda9:	movq	-32(%rbp), %rdi
10000cdad:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000cdb2:	movq	%rbx, %rdi
10000cdb5:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000cdba:	pushq	%rbp
10000cdbb:	movq	%rsp, %rbp
10000cdbe:	pushq	%r14
10000cdc0:	pushq	%rbx
10000cdc1:	movq	%rdi, %rbx
10000cdc4:	movq	8(%rdi), %r14
10000cdc8:	cmpq	16(%rdi), %r14
10000cdcc:	jae	0x10000cddc
10000cdce:	movq	%rbx, %rdi
10000cdd1:	callq	0x10000cdf0
10000cdd6:	addq	$24, %r14
10000cdda:	jmp	0x10000cde7
10000cddc:	movq	%rbx, %rdi
10000cddf:	callq	0x10000ce3e
10000cde4:	movq	%rax, %r14
10000cde7:	movq	%r14, 8(%rbx)
10000cdeb:	popq	%rbx
10000cdec:	popq	%r14
10000cdee:	popq	%rbp
10000cdef:	retq
10000cdf0:	pushq	%rbp
10000cdf1:	movq	%rsp, %rbp
10000cdf4:	pushq	%r14
10000cdf6:	pushq	%rbx
10000cdf7:	movq	%rdi, %rbx
10000cdfa:	movq	8(%rdi), %r14
10000cdfe:	testb	$1, (%rsi)
10000ce01:	jne	0x10000ce14
10000ce03:	movq	16(%rsi), %rax
10000ce07:	movq	%rax, 16(%r14)
10000ce0b:	movups	(%rsi), %xmm0
10000ce0e:	movups	%xmm0, (%r14)
10000ce12:	jmp	0x10000ce24
10000ce14:	movq	8(%rsi), %rdx
10000ce18:	movq	16(%rsi), %rsi
10000ce1c:	movq	%r14, %rdi
10000ce1f:	callq	0x100006e08
10000ce24:	addq	$24, %r14
10000ce28:	movq	%r14, 8(%rbx)
10000ce2c:	popq	%rbx
10000ce2d:	popq	%r14
10000ce2f:	popq	%rbp
10000ce30:	retq
10000ce31:	movq	%r14, 8(%rbx)
10000ce35:	movq	%rax, %rdi
10000ce38:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000ce3d:	nop
10000ce3e:	pushq	%rbp
10000ce3f:	movq	%rsp, %rbp
10000ce42:	pushq	%r15
10000ce44:	pushq	%r14
10000ce46:	pushq	%r12
10000ce48:	pushq	%rbx
10000ce49:	subq	$48, %rsp
10000ce4d:	movq	%rsi, %r14
10000ce50:	movabsq	$768614336404564650, %rsi
10000ce5a:	movq	(%rdi), %rcx
10000ce5d:	movq	8(%rdi), %r15
10000ce61:	subq	%rcx, %r15
10000ce64:	sarq	$3, %r15
10000ce68:	movabsq	$-6148914691236517205, %rdx
10000ce72:	imulq	%rdx, %r15
10000ce76:	leaq	1(%r15), %rax
10000ce7a:	cmpq	%rsi, %rax
10000ce7d:	ja	0x10000cf72
10000ce83:	movq	%rdi, %rbx
10000ce86:	movq	16(%rdi), %rdi
10000ce8a:	subq	%rcx, %rdi
10000ce8d:	sarq	$3, %rdi
10000ce91:	imulq	%rdx, %rdi
10000ce95:	leaq	(%rdi,%rdi), %rcx
10000ce99:	cmpq	%rax, %rcx
10000ce9c:	cmovaq	%rcx, %rax
10000cea0:	movabsq	$384307168202282325, %rcx
10000ceaa:	cmpq	%rcx, %rdi
10000cead:	cmovbq	%rax, %rsi
10000ceb1:	movq	%rbx, -40(%rbp)
10000ceb5:	testq	%rsi, %rsi
10000ceb8:	je	0x10000cec4
10000ceba:	movq	%rbx, %rdi
10000cebd:	callq	0x100009136
10000cec2:	jmp	0x10000cec8
10000cec4:	xorl	%eax, %eax
10000cec6:	xorl	%edx, %edx
10000cec8:	movq	%rax, -72(%rbp)
10000cecc:	leaq	(%r15,%r15,2), %rcx
10000ced0:	leaq	(%rax,%rcx,8), %r15
10000ced4:	movq	%r15, -56(%rbp)
10000ced8:	movq	%r15, -64(%rbp)
10000cedc:	leaq	(%rdx,%rdx,2), %rcx
10000cee0:	leaq	(%rax,%rcx,8), %r12
10000cee4:	movq	%r12, -48(%rbp)
10000cee8:	testb	$1, (%r14)
10000ceec:	jne	0x10000cf03
10000ceee:	movq	16(%r14), %rax
10000cef2:	movq	%rax, 16(%r15)
10000cef6:	movups	(%r14), %xmm0
10000cefa:	movups	%xmm0, (%r15)
10000cefe:	movq	%r15, %r14
10000cf01:	jmp	0x10000cf1f
10000cf03:	movq	8(%r14), %rdx
10000cf07:	movq	16(%r14), %rsi
10000cf0b:	movq	%r15, %rdi
10000cf0e:	callq	0x100006e08
10000cf13:	movq	-64(%rbp), %r15
10000cf17:	movq	-56(%rbp), %r14
10000cf1b:	movq	-48(%rbp), %r12
10000cf1f:	addq	$24, %r14
10000cf23:	movq	(%rbx), %rsi
10000cf26:	movq	8(%rbx), %rdx
10000cf2a:	subq	%rsi, %rdx
10000cf2d:	subq	%rdx, %r15
10000cf30:	movq	%r15, %rdi
10000cf33:	callq	0x10001273e ## symbol stub for: _memcpy
10000cf38:	movq	(%rbx), %rax
10000cf3b:	movq	%r15, (%rbx)
10000cf3e:	leaq	-72(%rbp), %rdi
10000cf42:	movq	%rax, 8(%rdi)
10000cf46:	movq	%r14, 8(%rbx)
10000cf4a:	movq	%rax, 16(%rdi)
10000cf4e:	movq	16(%rbx), %rcx
10000cf52:	movq	%r12, 16(%rbx)
10000cf56:	movq	%rcx, 24(%rdi)
10000cf5a:	movq	%rax, (%rdi)
10000cf5d:	callq	0x10000cf9c
10000cf62:	movq	%r14, %rax
10000cf65:	addq	$48, %rsp
10000cf69:	popq	%rbx
10000cf6a:	popq	%r12
10000cf6c:	popq	%r14
10000cf6e:	popq	%r15
10000cf70:	popq	%rbp
10000cf71:	retq
10000cf72:	callq	0x10000cf8c
10000cf77:	movq	%rax, %rbx
10000cf7a:	leaq	-72(%rbp), %rdi
10000cf7e:	callq	0x10000cf9c
10000cf83:	movq	%rbx, %rdi
10000cf86:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000cf8b:	nop
10000cf8c:	pushq	%rbp
10000cf8d:	movq	%rsp, %rbp
10000cf90:	leaq	27343(%rip), %rdi ## literal pool for: "vector"
10000cf97:	callq	0x100000bdc
10000cf9c:	pushq	%rbp
10000cf9d:	movq	%rsp, %rbp
10000cfa0:	pushq	%rbx
10000cfa1:	pushq	%rax
10000cfa2:	movq	%rdi, %rbx
10000cfa5:	movq	8(%rdi), %rsi
10000cfa9:	callq	0x10000cfc4
10000cfae:	movq	(%rbx), %rdi
10000cfb1:	addq	$8, %rsp
10000cfb5:	testq	%rdi, %rdi
10000cfb8:	je	0x10000cfc1
10000cfba:	popq	%rbx
10000cfbb:	popq	%rbp
10000cfbc:	jmp	0x10001266c ## symbol stub for: __ZdlPv
10000cfc1:	popq	%rbx
10000cfc2:	popq	%rbp
10000cfc3:	retq
10000cfc4:	movq	16(%rdi), %rax
10000cfc8:	cmpq	%rsi, %rax
10000cfcb:	je	0x10000d001
10000cfcd:	pushq	%rbp
10000cfce:	movq	%rsp, %rbp
10000cfd1:	pushq	%r14
10000cfd3:	pushq	%rbx
10000cfd4:	movq	%rsi, %rbx
10000cfd7:	movq	%rdi, %r14
10000cfda:	leaq	-24(%rax), %rcx
10000cfde:	movq	%rcx, 16(%r14)
10000cfe2:	testb	$1, -24(%rax)
10000cfe6:	je	0x10000cff5
10000cfe8:	movq	-8(%rax), %rdi
10000cfec:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000cff1:	movq	16(%r14), %rcx
10000cff5:	movq	%rcx, %rax
10000cff8:	cmpq	%rbx, %rcx
10000cffb:	jne	0x10000cfda
10000cffd:	popq	%rbx
10000cffe:	popq	%r14
10000d000:	popq	%rbp
10000d001:	retq
10000d002:	pushq	%rbp
10000d003:	movq	%rsp, %rbp
10000d006:	pushq	%r14
10000d008:	pushq	%rbx
10000d009:	movl	$24, %edi
10000d00e:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
10000d013:	movq	%rax, %rbx
10000d016:	movq	%rax, %rdi
10000d019:	movl	$2, %esi
10000d01e:	callq	0x100012558 ## symbol stub for: __ZNSt3__111regex_errorC1ENS_15regex_constants10error_typeE
10000d023:	movq	32846(%rip), %rsi ## literal pool symbol address: __ZTINSt3__111regex_errorE
10000d02a:	movq	32767(%rip), %rdx ## literal pool symbol address: __ZNSt3__111regex_errorD1Ev
10000d031:	movq	%rbx, %rdi
10000d034:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
10000d039:	movq	%rax, %r14
10000d03c:	movq	%rbx, %rdi
10000d03f:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
10000d044:	movq	%r14, %rdi
10000d047:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000d04c:	pushq	%rbp
10000d04d:	movq	%rsp, %rbp
10000d050:	pushq	%r15
10000d052:	pushq	%r14
10000d054:	pushq	%rbx
10000d055:	subq	$24, %rsp
10000d059:	movl	%ecx, %ebx
10000d05b:	movq	%rdi, %r14
10000d05e:	movq	%rdx, %rcx
10000d061:	subq	%rsi, %rcx
10000d064:	leaq	-48(%rbp), %r15
10000d068:	movq	%r15, %rdi
10000d06b:	callq	0x10000b8ca
10000d070:	movq	8(%r14), %rdi
10000d074:	movzbl	(%r15), %edx
10000d078:	leaq	-47(%rbp), %r14
10000d07c:	testb	$1, %dl
10000d07f:	je	0x10000d08b
10000d081:	movq	-32(%rbp), %rsi
10000d085:	movq	-40(%rbp), %rdx
10000d089:	jmp	0x10000d090
10000d08b:	shrl	%edx
10000d08d:	movq	%r14, %rsi
10000d090:	addq	%rsi, %rdx
10000d093:	movq	(%rdi), %rax
10000d096:	callq	*48(%rax)
10000d099:	testb	$1, -48(%rbp)
10000d09d:	je	0x10000d0a3
10000d09f:	movq	-32(%rbp), %r14
10000d0a3:	movzbl	%bl, %esi
10000d0a6:	movq	%r14, %rdi
10000d0a9:	callq	0x1000125c4 ## symbol stub for: __ZNSt3__115__get_classnameEPKcb
10000d0ae:	movl	%eax, %ebx
10000d0b0:	testb	$1, -48(%rbp)
10000d0b4:	je	0x10000d0bf
10000d0b6:	movq	-32(%rbp), %rdi
10000d0ba:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000d0bf:	movl	%ebx, %eax
10000d0c1:	addq	$24, %rsp
10000d0c5:	popq	%rbx
10000d0c6:	popq	%r14
10000d0c8:	popq	%r15
10000d0ca:	popq	%rbp
10000d0cb:	retq
10000d0cc:	movq	%rax, %rbx
10000d0cf:	testb	$1, -48(%rbp)
10000d0d3:	je	0x10000d0de
10000d0d5:	movq	-32(%rbp), %rdi
10000d0d9:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000d0de:	movq	%rbx, %rdi
10000d0e1:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000d0e6:	pushq	%rbp
10000d0e7:	movq	%rsp, %rbp
10000d0ea:	pushq	%rbx
10000d0eb:	pushq	%rax
10000d0ec:	movq	%rdi, %rbx
10000d0ef:	movb	%sil, -9(%rbp)
10000d0f3:	cmpb	$1, 169(%rdi)
10000d0fa:	jne	0x10000d119
10000d0fc:	movq	24(%rbx), %rdi
10000d100:	addq	$64, %rbx
10000d104:	movq	(%rdi), %rax
10000d107:	movsbl	%sil, %esi
10000d10b:	callq	*40(%rax)
10000d10e:	leaq	-11(%rbp), %rsi
10000d112:	movb	%al, (%rsi)
10000d114:	movq	%rbx, %rdi
10000d117:	jmp	0x10000d130
10000d119:	leaq	64(%rbx), %rdi
10000d11d:	cmpb	$1, 170(%rbx)
10000d124:	jne	0x10000d137
10000d126:	leaq	-10(%rbp), %rax
10000d12a:	movb	%sil, (%rax)
10000d12d:	movq	%rax, %rsi
10000d130:	callq	0x10000ba40
10000d135:	jmp	0x10000d140
10000d137:	leaq	-9(%rbp), %rsi
10000d13b:	callq	0x10000bb18
10000d140:	addq	$8, %rsp
10000d144:	popq	%rbx
10000d145:	popq	%rbp
10000d146:	retq
10000d147:	nop
10000d148:	pushq	%rbp
10000d149:	movq	%rsp, %rbp
10000d14c:	pushq	%r15
10000d14e:	pushq	%r14
10000d150:	pushq	%r13
10000d152:	pushq	%r12
10000d154:	pushq	%rbx
10000d155:	subq	$40, %rsp
10000d159:	movq	%rsi, %r14
10000d15c:	movq	%rdi, %rbx
10000d15f:	movq	8(%rdi), %r12
10000d163:	movq	16(%rdi), %rax
10000d167:	cmpq	%rax, %r12
10000d16a:	jae	0x10000d1b1
10000d16c:	movq	16(%r14), %rax
10000d170:	movq	%rax, 16(%r12)
10000d175:	movups	(%r14), %xmm0
10000d179:	movups	%xmm0, (%r12)
10000d17e:	xorps	%xmm0, %xmm0
10000d181:	movups	%xmm0, (%r14)
10000d185:	xorl	%eax, %eax
10000d187:	movq	%rax, 16(%r14)
10000d18b:	movq	40(%r14), %rcx
10000d18f:	movq	%rcx, 40(%r12)
10000d194:	movups	24(%r14), %xmm1
10000d199:	movups	%xmm1, 24(%r12)
10000d19f:	movups	%xmm0, 24(%r14)
10000d1a4:	movq	%rax, 40(%r14)
10000d1a8:	addq	$48, %r12
10000d1ac:	jmp	0x10000d2ba
10000d1b1:	movabsq	$384307168202282325, %rsi
10000d1bb:	movq	(%rbx), %rdx
10000d1be:	subq	%rdx, %r12
10000d1c1:	sarq	$4, %r12
10000d1c5:	movabsq	$-6148914691236517205, %rdi
10000d1cf:	imulq	%rdi, %r12
10000d1d3:	leaq	1(%r12), %rcx
10000d1d8:	cmpq	%rsi, %rcx
10000d1db:	ja	0x10000d2cd
10000d1e1:	subq	%rdx, %rax
10000d1e4:	sarq	$4, %rax
10000d1e8:	imulq	%rdi, %rax
10000d1ec:	leaq	(%rax,%rax), %rdx
10000d1f0:	cmpq	%rcx, %rdx
10000d1f3:	cmovaq	%rdx, %rcx
10000d1f7:	movabsq	$192153584101141162, %rdx
10000d201:	cmpq	%rdx, %rax
10000d204:	cmovbq	%rcx, %rsi
10000d208:	movq	%rbx, -48(%rbp)
10000d20c:	testq	%rsi, %rsi
10000d20f:	je	0x10000d21b
10000d211:	movq	%rbx, %rdi
10000d214:	callq	0x10000d3ba
10000d219:	jmp	0x10000d21f
10000d21b:	xorl	%eax, %eax
10000d21d:	xorl	%edx, %edx
10000d21f:	leaq	(%r12,%r12,2), %rcx
10000d223:	shlq	$4, %rcx
10000d227:	leaq	(%rax,%rcx), %r15
10000d22b:	leaq	(%rdx,%rdx,2), %r13
10000d22f:	shlq	$4, %r13
10000d233:	addq	%rax, %r13
10000d236:	movq	16(%r14), %rdx
10000d23a:	leaq	(%rax,%rcx), %r12
10000d23e:	addq	$48, %r12
10000d242:	movq	%rdx, -32(%r12)
10000d247:	movups	(%r14), %xmm0
10000d24b:	movups	%xmm0, -48(%r12)
10000d251:	xorps	%xmm0, %xmm0
10000d254:	movups	%xmm0, (%r14)
10000d258:	xorl	%eax, %eax
10000d25a:	movq	%rax, 16(%r14)
10000d25e:	movq	40(%r14), %rcx
10000d262:	movq	%rcx, -8(%r12)
10000d267:	movups	24(%r14), %xmm1
10000d26c:	movups	%xmm1, -24(%r12)
10000d272:	movups	%xmm0, 24(%r14)
10000d277:	movq	%rax, 40(%r14)
10000d27b:	movq	(%rbx), %rsi
10000d27e:	movq	8(%rbx), %rdx
10000d282:	subq	%rsi, %rdx
10000d285:	subq	%rdx, %r15
10000d288:	movq	%r15, %rdi
10000d28b:	callq	0x10001273e ## symbol stub for: _memcpy
10000d290:	movq	(%rbx), %rax
10000d293:	movq	%r15, (%rbx)
10000d296:	leaq	-80(%rbp), %rdi
10000d29a:	movq	%rax, 8(%rdi)
10000d29e:	movq	%r12, 8(%rbx)
10000d2a2:	movq	%rax, 16(%rdi)
10000d2a6:	movq	16(%rbx), %rcx
10000d2aa:	movq	%r13, 16(%rbx)
10000d2ae:	movq	%rcx, 24(%rdi)
10000d2b2:	movq	%rax, (%rdi)
10000d2b5:	callq	0x10000d3f2
10000d2ba:	movq	%r12, 8(%rbx)
10000d2be:	addq	$40, %rsp
10000d2c2:	popq	%rbx
10000d2c3:	popq	%r12
10000d2c5:	popq	%r13
10000d2c7:	popq	%r14
10000d2c9:	popq	%r15
10000d2cb:	popq	%rbp
10000d2cc:	retq
10000d2cd:	callq	0x10000d3aa
10000d2d2:	pushq	%rbp
10000d2d3:	movq	%rsp, %rbp
10000d2d6:	pushq	%r15
10000d2d8:	pushq	%r14
10000d2da:	pushq	%rbx
10000d2db:	subq	$24, %rsp
10000d2df:	movq	%rsi, %r14
10000d2e2:	movq	%rdi, %rbx
10000d2e5:	movq	%rcx, %rax
10000d2e8:	subq	%rdx, %rax
10000d2eb:	leaq	-48(%rbp), %r15
10000d2ef:	movq	%r15, %rdi
10000d2f2:	movq	%rdx, %rsi
10000d2f5:	movq	%rcx, %rdx
10000d2f8:	movq	%rax, %rcx
10000d2fb:	callq	0x10000b8ca
10000d300:	movq	16(%r14), %rsi
10000d304:	movzbl	(%r15), %ecx
10000d308:	testb	$1, %cl
10000d30b:	je	0x10000d317
10000d30d:	movq	-32(%rbp), %rdx
10000d311:	movq	-40(%rbp), %rcx
10000d315:	jmp	0x10000d31d
10000d317:	shrl	%ecx
10000d319:	leaq	-47(%rbp), %rdx
10000d31d:	addq	%rdx, %rcx
10000d320:	movq	(%rsi), %rax
10000d323:	movq	%rbx, %rdi
10000d326:	callq	*32(%rax)
10000d329:	testb	$1, -48(%rbp)
10000d32d:	je	0x10000d338
10000d32f:	movq	-32(%rbp), %rdi
10000d333:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000d338:	movq	%rbx, %rax
10000d33b:	addq	$24, %rsp
10000d33f:	popq	%rbx
10000d340:	popq	%r14
10000d342:	popq	%r15
10000d344:	popq	%rbp
10000d345:	retq
10000d346:	movq	%rax, %rbx
10000d349:	testb	$1, -48(%rbp)
10000d34d:	je	0x10000d358
10000d34f:	movq	-32(%rbp), %rdi
10000d353:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000d358:	movq	%rbx, %rdi
10000d35b:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000d360:	pushq	%rbp
10000d361:	movq	%rsp, %rbp
10000d364:	pushq	%r14
10000d366:	pushq	%rbx
10000d367:	movl	$24, %edi
10000d36c:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
10000d371:	movq	%rax, %rbx
10000d374:	movq	%rax, %rdi
10000d377:	movl	$9, %esi
10000d37c:	callq	0x100012558 ## symbol stub for: __ZNSt3__111regex_errorC1ENS_15regex_constants10error_typeE
10000d381:	movq	31984(%rip), %rsi ## literal pool symbol address: __ZTINSt3__111regex_errorE
10000d388:	movq	31905(%rip), %rdx ## literal pool symbol address: __ZNSt3__111regex_errorD1Ev
10000d38f:	movq	%rbx, %rdi
10000d392:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
10000d397:	movq	%rax, %r14
10000d39a:	movq	%rbx, %rdi
10000d39d:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
10000d3a2:	movq	%r14, %rdi
10000d3a5:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000d3aa:	pushq	%rbp
10000d3ab:	movq	%rsp, %rbp
10000d3ae:	leaq	26289(%rip), %rdi ## literal pool for: "vector"
10000d3b5:	callq	0x100000bdc
10000d3ba:	pushq	%rbp
10000d3bb:	movq	%rsp, %rbp
10000d3be:	pushq	%rbx
10000d3bf:	pushq	%rax
10000d3c0:	movabsq	$384307168202282326, %rax
10000d3ca:	cmpq	%rax, %rsi
10000d3cd:	jae	0x10000d3ec
10000d3cf:	movq	%rsi, %rbx
10000d3d2:	movq	%rsi, %rax
10000d3d5:	shlq	$4, %rax
10000d3d9:	leaq	(%rax,%rax,2), %rdi
10000d3dd:	callq	0x100012678 ## symbol stub for: __Znwm
10000d3e2:	movq	%rbx, %rdx
10000d3e5:	addq	$8, %rsp
10000d3e9:	popq	%rbx
10000d3ea:	popq	%rbp
10000d3eb:	retq
10000d3ec:	callq	0x100005665
10000d3f1:	nop
10000d3f2:	pushq	%rbp
10000d3f3:	movq	%rsp, %rbp
10000d3f6:	pushq	%r14
10000d3f8:	pushq	%rbx
10000d3f9:	movq	%rdi, %rbx
10000d3fc:	movq	8(%rdi), %r14
10000d400:	movq	16(%rdi), %rdi
10000d404:	cmpq	%r14, %rdi
10000d407:	je	0x10000d41c
10000d409:	addq	$-48, %rdi
10000d40d:	movq	%rdi, 16(%rbx)
10000d411:	callq	0x10000b632
10000d416:	movq	16(%rbx), %rdi
10000d41a:	jmp	0x10000d404
10000d41c:	movq	(%rbx), %rdi
10000d41f:	testq	%rdi, %rdi
10000d422:	je	0x10000d42d
10000d424:	popq	%rbx
10000d425:	popq	%r14
10000d427:	popq	%rbp
10000d428:	jmp	0x10001266c ## symbol stub for: __ZdlPv
10000d42d:	popq	%rbx
10000d42e:	popq	%r14
10000d430:	popq	%rbp
10000d431:	retq
10000d432:	pushq	%rbp
10000d433:	movq	%rsp, %rbp
10000d436:	pushq	%r15
10000d438:	pushq	%r14
10000d43a:	pushq	%r13
10000d43c:	pushq	%r12
10000d43e:	pushq	%rbx
10000d43f:	pushq	%rax
10000d440:	movq	%rsi, %r14
10000d443:	movq	%rdi, %rbx
10000d446:	movq	8(%rdi), %r12
10000d44a:	movq	16(%rdi), %rax
10000d44e:	cmpq	%rax, %r12
10000d451:	jae	0x10000d465
10000d453:	movzwl	(%r14), %eax
10000d457:	movw	%ax, (%r12)
10000d45c:	addq	$2, %r12
10000d460:	jmp	0x10000d4f4
10000d465:	movq	(%rbx), %rcx
10000d468:	subq	%rcx, %r12
10000d46b:	sarq	%r12
10000d46e:	cmpq	$-2, %r12
10000d472:	jle	0x10000d507
10000d478:	leaq	1(%r12), %rdx
10000d47d:	subq	%rcx, %rax
10000d480:	cmpq	%rdx, %rax
10000d483:	cmovaq	%rax, %rdx
10000d487:	movabsq	$9223372036854775806, %rcx
10000d491:	leaq	1(%rcx), %rsi
10000d495:	cmpq	%rcx, %rax
10000d498:	cmovbq	%rdx, %rsi
10000d49c:	testq	%rsi, %rsi
10000d49f:	je	0x10000d4ab
10000d4a1:	movq	%rbx, %rdi
10000d4a4:	callq	0x10000d51c
10000d4a9:	jmp	0x10000d4af
10000d4ab:	xorl	%eax, %eax
10000d4ad:	xorl	%edx, %edx
10000d4af:	leaq	(%rax,%r12,2), %r15
10000d4b3:	leaq	(%rax,%rdx,2), %r13
10000d4b7:	movzwl	(%r14), %ecx
10000d4bb:	movw	%cx, (%r15)
10000d4bf:	leaq	(%rax,%r12,2), %r12
10000d4c3:	addq	$2, %r12
10000d4c7:	movq	(%rbx), %rsi
10000d4ca:	movq	8(%rbx), %rdx
10000d4ce:	subq	%rsi, %rdx
10000d4d1:	subq	%rdx, %r15
10000d4d4:	movq	%r15, %rdi
10000d4d7:	callq	0x10001273e ## symbol stub for: _memcpy
10000d4dc:	movq	(%rbx), %rdi
10000d4df:	movq	%r15, (%rbx)
10000d4e2:	movq	%r12, 8(%rbx)
10000d4e6:	movq	%r13, 16(%rbx)
10000d4ea:	testq	%rdi, %rdi
10000d4ed:	je	0x10000d4f4
10000d4ef:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000d4f4:	movq	%r12, 8(%rbx)
10000d4f8:	addq	$8, %rsp
10000d4fc:	popq	%rbx
10000d4fd:	popq	%r12
10000d4ff:	popq	%r13
10000d501:	popq	%r14
10000d503:	popq	%r15
10000d505:	popq	%rbp
10000d506:	retq
10000d507:	callq	0x10000d50c
10000d50c:	pushq	%rbp
10000d50d:	movq	%rsp, %rbp
10000d510:	leaq	25935(%rip), %rdi ## literal pool for: "vector"
10000d517:	callq	0x100000bdc
10000d51c:	pushq	%rbp
10000d51d:	movq	%rsp, %rbp
10000d520:	pushq	%rbx
10000d521:	pushq	%rax
10000d522:	testq	%rsi, %rsi
10000d525:	js	0x10000d53d
10000d527:	movq	%rsi, %rbx
10000d52a:	leaq	(%rsi,%rsi), %rdi
10000d52e:	callq	0x100012678 ## symbol stub for: __Znwm
10000d533:	movq	%rbx, %rdx
10000d536:	addq	$8, %rsp
10000d53a:	popq	%rbx
10000d53b:	popq	%rbp
10000d53c:	retq
10000d53d:	callq	0x100005665
10000d542:	pushq	%rbp
10000d543:	movq	%rsp, %rbp
10000d546:	leaq	32555(%rip), %rax
10000d54d:	addq	$16, %rax
10000d551:	movq	%rax, (%rdi)
10000d554:	movq	8(%rdi), %rdi
10000d558:	testq	%rdi, %rdi
10000d55b:	je	0x10000d564
10000d55d:	movq	(%rdi), %rax
10000d560:	popq	%rbp
10000d561:	jmpq	*8(%rax)
10000d564:	popq	%rbp
10000d565:	retq
10000d566:	pushq	%rbp
10000d567:	movq	%rsp, %rbp
10000d56a:	pushq	%rbx
10000d56b:	pushq	%rax
10000d56c:	movq	%rdi, %rbx
10000d56f:	leaq	32514(%rip), %rax
10000d576:	addq	$16, %rax
10000d57a:	movq	%rax, (%rdi)
10000d57d:	movq	8(%rdi), %rdi
10000d581:	testq	%rdi, %rdi
10000d584:	je	0x10000d58c
10000d586:	movq	(%rdi), %rax
10000d589:	callq	*8(%rax)
10000d58c:	movq	%rbx, %rdi
10000d58f:	addq	$8, %rsp
10000d593:	popq	%rbx
10000d594:	popq	%rbp
10000d595:	jmp	0x10001266c ## symbol stub for: __ZdlPv
10000d59a:	pushq	%rbp
10000d59b:	movq	%rsp, %rbp
10000d59e:	movl	$4294966302, (%rsi)
10000d5a4:	movl	16(%rdi), %eax
10000d5a7:	decl	%eax
10000d5a9:	movq	16(%rsi), %rcx
10000d5ad:	movq	32(%rsi), %rdx
10000d5b1:	leaq	(%rax,%rax,2), %rax
10000d5b5:	movq	%rcx, (%rdx,%rax,8)
10000d5b9:	movq	8(%rdi), %rax
10000d5bd:	movq	%rax, 80(%rsi)
10000d5c1:	popq	%rbp
10000d5c2:	retq
10000d5c3:	nop
10000d5c4:	pushq	%rbp
10000d5c5:	movq	%rsp, %rbp
10000d5c8:	leaq	32425(%rip), %rax
10000d5cf:	addq	$16, %rax
10000d5d3:	movq	%rax, (%rdi)
10000d5d6:	movq	8(%rdi), %rdi
10000d5da:	testq	%rdi, %rdi
10000d5dd:	je	0x10000d5e6
10000d5df:	movq	(%rdi), %rax
10000d5e2:	popq	%rbp
10000d5e3:	jmpq	*8(%rax)
10000d5e6:	popq	%rbp
10000d5e7:	retq
10000d5e8:	pushq	%rbp
10000d5e9:	movq	%rsp, %rbp
10000d5ec:	pushq	%rbx
10000d5ed:	pushq	%rax
10000d5ee:	movq	%rdi, %rbx
10000d5f1:	leaq	32384(%rip), %rax
10000d5f8:	addq	$16, %rax
10000d5fc:	movq	%rax, (%rdi)
10000d5ff:	movq	8(%rdi), %rdi
10000d603:	testq	%rdi, %rdi
10000d606:	je	0x10000d60e
10000d608:	movq	(%rdi), %rax
10000d60b:	callq	*8(%rax)
10000d60e:	movq	%rbx, %rdi
10000d611:	addq	$8, %rsp
10000d615:	popq	%rbx
10000d616:	popq	%rbp
10000d617:	jmp	0x10001266c ## symbol stub for: __ZdlPv
10000d61c:	pushq	%rbp
10000d61d:	movq	%rsp, %rbp
10000d620:	movl	$4294966302, (%rsi)
10000d626:	movl	16(%rdi), %eax
10000d629:	decl	%eax
10000d62b:	movq	16(%rsi), %rcx
10000d62f:	movq	32(%rsi), %rdx
10000d633:	leaq	(%rax,%rax,2), %rax
10000d637:	movq	%rcx, 8(%rdx,%rax,8)
10000d63c:	movb	$1, 16(%rdx,%rax,8)
10000d641:	movq	8(%rdi), %rax
10000d645:	movq	%rax, 80(%rsi)
10000d649:	popq	%rbp
10000d64a:	retq
10000d64b:	nop
10000d64c:	pushq	%rbp
10000d64d:	movq	%rsp, %rbp
10000d650:	pushq	%r15
10000d652:	pushq	%r14
10000d654:	pushq	%r13
10000d656:	pushq	%r12
10000d658:	pushq	%rbx
10000d659:	subq	$40, %rsp
10000d65d:	movq	%r9, -72(%rbp)
10000d661:	movq	%r8, -64(%rbp)
10000d665:	movq	%rcx, %r14
10000d668:	movq	%rdx, -56(%rbp)
10000d66c:	movq	%rsi, -48(%rbp)
10000d670:	movq	%rdi, %rbx
10000d673:	movl	$16, %edi
10000d678:	callq	0x100012678 ## symbol stub for: __Znwm
10000d67d:	movq	%rax, %r12
10000d680:	movq	56(%rbx), %rax
10000d684:	movq	8(%rax), %r13
10000d688:	movq	%r13, 8(%r12)
10000d68d:	leaq	32108(%rip), %rcx
10000d694:	addq	$16, %rcx
10000d698:	movq	%rcx, (%r12)
10000d69c:	movq	$0, 8(%rax)
10000d6a4:	movl	$56, %edi
10000d6a9:	callq	0x100012678 ## symbol stub for: __Znwm
10000d6ae:	movq	%rax, %r15
10000d6b1:	movb	16(%rbp), %al
10000d6b4:	movl	32(%rbx), %r13d
10000d6b8:	movq	8(%r14), %rcx
10000d6bc:	movq	%rcx, 8(%r15)
10000d6c0:	movq	%r12, 16(%r15)
10000d6c4:	leaq	33229(%rip), %rcx
10000d6cb:	addq	$16, %rcx
10000d6cf:	movq	%rcx, (%r15)
10000d6d2:	movq	-48(%rbp), %rcx
10000d6d6:	movq	%rcx, 24(%r15)
10000d6da:	movq	-56(%rbp), %rcx
10000d6de:	movq	%rcx, 32(%r15)
10000d6e2:	movl	%r13d, 40(%r15)
10000d6e6:	movq	-64(%rbp), %rcx
10000d6ea:	movl	%ecx, 44(%r15)
10000d6ee:	movq	-72(%rbp), %rcx
10000d6f2:	movl	%ecx, 48(%r15)
10000d6f6:	movb	%al, 52(%r15)
10000d6fa:	movq	$0, 8(%r14)
10000d702:	movl	$16, %edi
10000d707:	callq	0x100012678 ## symbol stub for: __Znwm
10000d70c:	movq	%r15, 8(%rax)
10000d710:	leaq	33297(%rip), %rcx
10000d717:	addq	$16, %rcx
10000d71b:	movq	%rcx, (%rax)
10000d71e:	movq	56(%rbx), %rcx
10000d722:	movq	%rax, 8(%rcx)
10000d726:	movq	16(%r15), %rax
10000d72a:	movq	%rax, 56(%rbx)
10000d72e:	movq	%r15, 8(%r14)
10000d732:	incl	%r13d
10000d735:	movl	%r13d, 32(%rbx)
10000d739:	addq	$40, %rsp
10000d73d:	popq	%rbx
10000d73e:	popq	%r12
10000d740:	popq	%r13
10000d742:	popq	%r14
10000d744:	popq	%r15
10000d746:	popq	%rbp
10000d747:	retq
10000d748:	movq	%rax, %rbx
10000d74b:	movq	%r15, %rdi
10000d74e:	callq	0x10000d8e8
10000d753:	jmp	0x10000d77e
10000d755:	movq	%rax, %rbx
10000d758:	leaq	32025(%rip), %rax
10000d75f:	addq	$16, %rax
10000d763:	movq	%rax, (%r12)
10000d767:	testq	%r13, %r13
10000d76a:	je	0x10000d776
10000d76c:	movq	(%r13), %rax
10000d770:	movq	%r13, %rdi
10000d773:	callq	*8(%rax)
10000d776:	movq	%r12, %rdi
10000d779:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000d77e:	movq	%rbx, %rdi
10000d781:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000d786:	pushq	%rbp
10000d787:	movq	%rsp, %rbp
10000d78a:	cmpq	%rdx, %rsi
10000d78d:	je	0x10000d7f9
10000d78f:	movzbl	(%rsi), %eax
10000d792:	movl	%eax, %edi
10000d794:	andb	$-8, %dil
10000d798:	cmpb	$48, %dil
10000d79c:	setne	%dil
10000d7a0:	movl	%eax, %r8d
10000d7a3:	andb	$-2, %r8b
10000d7a7:	cmpb	$56, %r8b
10000d7ab:	setne	%r8b
10000d7af:	testb	%r8b, %dil
10000d7b2:	jne	0x10000d7f9
10000d7b4:	addl	$-48, %eax
10000d7b7:	movl	%eax, (%rcx)
10000d7b9:	incq	%rsi
10000d7bc:	cmpq	%rdx, %rsi
10000d7bf:	je	0x10000d7f9
10000d7c1:	movzbl	(%rsi), %edi
10000d7c4:	movl	%edi, %r8d
10000d7c7:	andb	$-8, %r8b
10000d7cb:	cmpb	$48, %r8b
10000d7cf:	setne	%r8b
10000d7d3:	movl	%edi, %r9d
10000d7d6:	andb	$-2, %r9b
10000d7da:	cmpb	$56, %r9b
10000d7de:	setne	%r9b
10000d7e2:	testb	%r9b, %r8b
10000d7e5:	jne	0x10000d7f9
10000d7e7:	cmpl	$214748364, %eax
10000d7ec:	jge	0x10000d7fe
10000d7ee:	leal	(%rax,%rax,4), %eax
10000d7f1:	leal	(%rdi,%rax,2), %eax
10000d7f4:	addl	$-48, %eax
10000d7f7:	jmp	0x10000d7b7
10000d7f9:	movq	%rsi, %rax
10000d7fc:	popq	%rbp
10000d7fd:	retq
10000d7fe:	callq	0x10000d803
10000d803:	pushq	%rbp
10000d804:	movq	%rsp, %rbp
10000d807:	pushq	%r14
10000d809:	pushq	%rbx
10000d80a:	movl	$24, %edi
10000d80f:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
10000d814:	movq	%rax, %rbx
10000d817:	movq	%rax, %rdi
10000d81a:	movl	$8, %esi
10000d81f:	callq	0x100012558 ## symbol stub for: __ZNSt3__111regex_errorC1ENS_15regex_constants10error_typeE
10000d824:	movq	30797(%rip), %rsi ## literal pool symbol address: __ZTINSt3__111regex_errorE
10000d82b:	movq	30718(%rip), %rdx ## literal pool symbol address: __ZNSt3__111regex_errorD1Ev
10000d832:	movq	%rbx, %rdi
10000d835:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
10000d83a:	movq	%rax, %r14
10000d83d:	movq	%rbx, %rdi
10000d840:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
10000d845:	movq	%r14, %rdi
10000d848:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000d84d:	pushq	%rbp
10000d84e:	movq	%rsp, %rbp
10000d851:	pushq	%r14
10000d853:	pushq	%rbx
10000d854:	movl	$24, %edi
10000d859:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
10000d85e:	movq	%rax, %rbx
10000d861:	movq	%rax, %rdi
10000d864:	movl	$7, %esi
10000d869:	callq	0x100012558 ## symbol stub for: __ZNSt3__111regex_errorC1ENS_15regex_constants10error_typeE
10000d86e:	movq	30723(%rip), %rsi ## literal pool symbol address: __ZTINSt3__111regex_errorE
10000d875:	movq	30644(%rip), %rdx ## literal pool symbol address: __ZNSt3__111regex_errorD1Ev
10000d87c:	movq	%rbx, %rdi
10000d87f:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
10000d884:	movq	%rax, %r14
10000d887:	movq	%rbx, %rdi
10000d88a:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
10000d88f:	movq	%r14, %rdi
10000d892:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000d897:	nop
10000d898:	pushq	%rbp
10000d899:	movq	%rsp, %rbp
10000d89c:	pushq	%rbx
10000d89d:	pushq	%rax
10000d89e:	movq	%rdi, %rbx
10000d8a1:	leaq	32848(%rip), %rax
10000d8a8:	addq	$16, %rax
10000d8ac:	movq	%rax, (%rdi)
10000d8af:	movq	16(%rdi), %rdi
10000d8b3:	testq	%rdi, %rdi
10000d8b6:	je	0x10000d8be
10000d8b8:	movq	(%rdi), %rax
10000d8bb:	callq	*8(%rax)
10000d8be:	leaq	31667(%rip), %rax
10000d8c5:	addq	$16, %rax
10000d8c9:	movq	%rax, (%rbx)
10000d8cc:	movq	8(%rbx), %rdi
10000d8d0:	testq	%rdi, %rdi
10000d8d3:	je	0x10000d8e1
10000d8d5:	movq	(%rdi), %rax
10000d8d8:	addq	$8, %rsp
10000d8dc:	popq	%rbx
10000d8dd:	popq	%rbp
10000d8de:	jmpq	*8(%rax)
10000d8e1:	addq	$8, %rsp
10000d8e5:	popq	%rbx
10000d8e6:	popq	%rbp
10000d8e7:	retq
10000d8e8:	pushq	%rbp
10000d8e9:	movq	%rsp, %rbp
10000d8ec:	pushq	%rbx
10000d8ed:	pushq	%rax
10000d8ee:	movq	%rdi, %rbx
10000d8f1:	leaq	32768(%rip), %rax
10000d8f8:	addq	$16, %rax
10000d8fc:	movq	%rax, (%rdi)
10000d8ff:	movq	16(%rdi), %rdi
10000d903:	testq	%rdi, %rdi
10000d906:	je	0x10000d90e
10000d908:	movq	(%rdi), %rax
10000d90b:	callq	*8(%rax)
10000d90e:	leaq	31587(%rip), %rax
10000d915:	addq	$16, %rax
10000d919:	movq	%rax, (%rbx)
10000d91c:	movq	8(%rbx), %rdi
10000d920:	testq	%rdi, %rdi
10000d923:	je	0x10000d92b
10000d925:	movq	(%rdi), %rax
10000d928:	callq	*8(%rax)
10000d92b:	movq	%rbx, %rdi
10000d92e:	addq	$8, %rsp
10000d932:	popq	%rbx
10000d933:	popq	%rbp
10000d934:	jmp	0x10001266c ## symbol stub for: __ZdlPv
10000d939:	nop
10000d93a:	pushq	%rbp
10000d93b:	movq	%rsp, %rbp
10000d93e:	movl	40(%rdi), %eax
10000d941:	shlq	$4, %rax
10000d945:	addq	56(%rsi), %rax
10000d949:	cmpl	$4294966305, (%rsi)
10000d94f:	jne	0x10000d9a8
10000d951:	movq	(%rax), %rcx
10000d954:	incq	%rcx
10000d957:	movq	%rcx, (%rax)
10000d95a:	movq	24(%rdi), %r8
10000d95e:	movq	32(%rdi), %r9
10000d962:	cmpq	%r9, %rcx
10000d965:	setb	%dl
10000d968:	setae	%r10b
10000d96c:	cmpq	%r8, %rcx
10000d96f:	setb	%r11b
10000d973:	orb	%r10b, %r11b
10000d976:	jne	0x10000d98d
10000d978:	cmpq	%r9, %rcx
10000d97b:	setb	%r9b
10000d97f:	movq	8(%rax), %rax
10000d983:	cmpq	16(%rsi), %rax
10000d987:	setne	%dl
10000d98a:	andb	%r9b, %dl
10000d98d:	cmpq	%r8, %rcx
10000d990:	setb	%al
10000d993:	movl	%edx, %ecx
10000d995:	xorb	$1, %cl
10000d998:	orb	%al, %cl
10000d99a:	je	0x10000d9d1
10000d99c:	movl	$4294966302, (%rsi)
10000d9a2:	testb	%dl, %dl
10000d9a4:	jne	0x10000d9c3
10000d9a6:	jmp	0x10000d9df
10000d9a8:	movq	$0, (%rax)
10000d9af:	cmpq	$0, 32(%rdi)
10000d9b4:	je	0x10000d9d9
10000d9b6:	cmpq	$0, 24(%rdi)
10000d9bb:	je	0x10000d9d1
10000d9bd:	movl	$4294966302, (%rsi)
10000d9c3:	movq	8(%rdi), %rax
10000d9c7:	movq	%rax, 80(%rsi)
10000d9cb:	popq	%rbp
10000d9cc:	jmp	0x10000dab8
10000d9d1:	movl	$4294966304, (%rsi)
10000d9d7:	jmp	0x10000d9e7
10000d9d9:	movl	$4294966302, (%rsi)
10000d9df:	movq	16(%rdi), %rax
10000d9e3:	movq	%rax, 80(%rsi)
10000d9e7:	popq	%rbp
10000d9e8:	retq
10000d9e9:	nop
10000d9ea:	pushq	%rbp
10000d9eb:	movq	%rsp, %rbp
10000d9ee:	movl	$4294966302, (%rdx)
10000d9f4:	cmpb	%sil, 52(%rdi)
10000d9f8:	jne	0x10000da04
10000d9fa:	movq	16(%rdi), %rax
10000d9fe:	movq	%rax, 80(%rdx)
10000da02:	popq	%rbp
10000da03:	retq
10000da04:	movq	8(%rdi), %rax
10000da08:	movq	%rax, 80(%rdx)
10000da0c:	movq	%rdx, %rsi
10000da0f:	popq	%rbp
10000da10:	jmp	0x10000dab8
10000da15:	nop
10000da16:	pushq	%rbp
10000da17:	movq	%rsp, %rbp
10000da1a:	pushq	%rbx
10000da1b:	pushq	%rax
10000da1c:	movq	%rdi, %rbx
10000da1f:	leaq	32466(%rip), %rax
10000da26:	addq	$16, %rax
10000da2a:	movq	%rax, (%rdi)
10000da2d:	movq	16(%rdi), %rdi
10000da31:	testq	%rdi, %rdi
10000da34:	je	0x10000da3c
10000da36:	movq	(%rdi), %rax
10000da39:	callq	*8(%rax)
10000da3c:	leaq	31285(%rip), %rax
10000da43:	addq	$16, %rax
10000da47:	movq	%rax, (%rbx)
10000da4a:	movq	8(%rbx), %rdi
10000da4e:	testq	%rdi, %rdi
10000da51:	je	0x10000da5f
10000da53:	movq	(%rdi), %rax
10000da56:	addq	$8, %rsp
10000da5a:	popq	%rbx
10000da5b:	popq	%rbp
10000da5c:	jmpq	*8(%rax)
10000da5f:	addq	$8, %rsp
10000da63:	popq	%rbx
10000da64:	popq	%rbp
10000da65:	retq
10000da66:	pushq	%rbp
10000da67:	movq	%rsp, %rbp
10000da6a:	pushq	%rbx
10000da6b:	pushq	%rax
10000da6c:	movq	%rdi, %rbx
10000da6f:	leaq	32386(%rip), %rax
10000da76:	addq	$16, %rax
10000da7a:	movq	%rax, (%rdi)
10000da7d:	movq	16(%rdi), %rdi
10000da81:	testq	%rdi, %rdi
10000da84:	je	0x10000da8c
10000da86:	movq	(%rdi), %rax
10000da89:	callq	*8(%rax)
10000da8c:	leaq	31205(%rip), %rax
10000da93:	addq	$16, %rax
10000da97:	movq	%rax, (%rbx)
10000da9a:	movq	8(%rbx), %rdi
10000da9e:	testq	%rdi, %rdi
10000daa1:	je	0x10000daa9
10000daa3:	movq	(%rdi), %rax
10000daa6:	callq	*8(%rax)
10000daa9:	movq	%rbx, %rdi
10000daac:	addq	$8, %rsp
10000dab0:	popq	%rbx
10000dab1:	popq	%rbp
10000dab2:	jmp	0x10001266c ## symbol stub for: __ZdlPv
10000dab7:	nop
10000dab8:	pushq	%rbp
10000dab9:	movq	%rsp, %rbp
10000dabc:	movl	40(%rdi), %eax
10000dabf:	movq	16(%rsi), %rcx
10000dac3:	movq	56(%rsi), %rdx
10000dac7:	shlq	$4, %rax
10000dacb:	movq	%rcx, 8(%rdx,%rax)
10000dad0:	movl	44(%rdi), %edx
10000dad3:	movl	48(%rdi), %eax
10000dad6:	cmpl	%eax, %edx
10000dad8:	je	0x10000db09
10000dada:	decl	%eax
10000dadc:	decl	%edx
10000dade:	movq	24(%rsi), %rcx
10000dae2:	movq	32(%rsi), %rsi
10000dae6:	subq	%rdx, %rax
10000dae9:	leaq	(%rdx,%rdx,2), %rdx
10000daed:	leaq	(%rsi,%rdx,8), %rdx
10000daf1:	addq	$16, %rdx
10000daf5:	movq	%rcx, -16(%rdx)
10000daf9:	movq	%rcx, -8(%rdx)
10000dafd:	movb	$0, (%rdx)
10000db00:	addq	$24, %rdx
10000db04:	decq	%rax
10000db07:	jne	0x10000daf5
10000db09:	popq	%rbp
10000db0a:	retq
10000db0b:	nop
10000db0c:	pushq	%rbp
10000db0d:	movq	%rsp, %rbp
10000db10:	popq	%rbp
10000db11:	retq
10000db12:	pushq	%rbp
10000db13:	movq	%rsp, %rbp
10000db16:	popq	%rbp
10000db17:	jmp	0x10001266c ## symbol stub for: __ZdlPv
10000db1c:	pushq	%rbp
10000db1d:	movq	%rsp, %rbp
10000db20:	movl	$4294966305, (%rsi)
10000db26:	movq	8(%rdi), %rax
10000db2a:	movq	%rax, 80(%rsi)
10000db2e:	popq	%rbp
10000db2f:	retq
10000db30:	pushq	%rbp
10000db31:	movq	%rsp, %rbp
10000db34:	pushq	%rbx
10000db35:	pushq	%rax
10000db36:	movq	%rdi, %rbx
10000db39:	leaq	32184(%rip), %rax
10000db40:	addq	$16, %rax
10000db44:	movq	%rax, (%rdi)
10000db47:	movq	16(%rdi), %rdi
10000db4b:	testq	%rdi, %rdi
10000db4e:	je	0x10000db56
10000db50:	movq	(%rdi), %rax
10000db53:	callq	*8(%rax)
10000db56:	leaq	31003(%rip), %rax
10000db5d:	addq	$16, %rax
10000db61:	movq	%rax, (%rbx)
10000db64:	movq	8(%rbx), %rdi
10000db68:	testq	%rdi, %rdi
10000db6b:	je	0x10000db79
10000db6d:	movq	(%rdi), %rax
10000db70:	addq	$8, %rsp
10000db74:	popq	%rbx
10000db75:	popq	%rbp
10000db76:	jmpq	*8(%rax)
10000db79:	addq	$8, %rsp
10000db7d:	popq	%rbx
10000db7e:	popq	%rbp
10000db7f:	retq
10000db80:	pushq	%rbp
10000db81:	movq	%rsp, %rbp
10000db84:	pushq	%rbx
10000db85:	pushq	%rax
10000db86:	movq	%rdi, %rbx
10000db89:	leaq	32104(%rip), %rax
10000db90:	addq	$16, %rax
10000db94:	movq	%rax, (%rdi)
10000db97:	movq	16(%rdi), %rdi
10000db9b:	testq	%rdi, %rdi
10000db9e:	je	0x10000dba6
10000dba0:	movq	(%rdi), %rax
10000dba3:	callq	*8(%rax)
10000dba6:	leaq	30923(%rip), %rax
10000dbad:	addq	$16, %rax
10000dbb1:	movq	%rax, (%rbx)
10000dbb4:	movq	8(%rbx), %rdi
10000dbb8:	testq	%rdi, %rdi
10000dbbb:	je	0x10000dbc3
10000dbbd:	movq	(%rdi), %rax
10000dbc0:	callq	*8(%rax)
10000dbc3:	movq	%rbx, %rdi
10000dbc6:	addq	$8, %rsp
10000dbca:	popq	%rbx
10000dbcb:	popq	%rbp
10000dbcc:	jmp	0x10001266c ## symbol stub for: __ZdlPv
10000dbd1:	nop
10000dbd2:	pushq	%rbp
10000dbd3:	movq	%rsp, %rbp
10000dbd6:	movl	$4294966304, (%rsi)
10000dbdc:	popq	%rbp
10000dbdd:	retq
10000dbde:	pushq	%rbp
10000dbdf:	movq	%rsp, %rbp
10000dbe2:	movl	$4294966302, (%rdx)
10000dbe8:	movl	%esi, %eax
10000dbea:	movq	8(%rdi,%rax,8), %rax
10000dbef:	movq	%rax, 80(%rdx)
10000dbf3:	popq	%rbp
10000dbf4:	retq
10000dbf5:	nop
10000dbf6:	pushq	%rbp
10000dbf7:	movq	%rsp, %rbp
10000dbfa:	popq	%rbp
10000dbfb:	retq
10000dbfc:	pushq	%rbp
10000dbfd:	movq	%rsp, %rbp
10000dc00:	popq	%rbp
10000dc01:	jmp	0x10001266c ## symbol stub for: __ZdlPv
10000dc06:	pushq	%rbp
10000dc07:	movq	%rsp, %rbp
10000dc0a:	movl	$4294966302, (%rsi)
10000dc10:	movq	8(%rdi), %rax
10000dc14:	movq	%rax, 80(%rsi)
10000dc18:	popq	%rbp
10000dc19:	retq
10000dc1a:	pushq	%rbp
10000dc1b:	movq	%rsp, %rbp
10000dc1e:	pushq	%r15
10000dc20:	pushq	%r14
10000dc22:	pushq	%rbx
10000dc23:	pushq	%rax
10000dc24:	movq	%rdx, %rbx
10000dc27:	movq	%rsi, %rax
10000dc2a:	movq	%rdi, %r14
10000dc2d:	movq	%rax, %r15
10000dc30:	movq	%r14, %rdi
10000dc33:	movq	%rax, %rsi
10000dc36:	movq	%rbx, %rdx
10000dc39:	callq	0x10000dc9c
10000dc3e:	cmpq	%r15, %rax
10000dc41:	jne	0x10000dc2d
10000dc43:	movq	%r15, %rax
10000dc46:	addq	$8, %rsp
10000dc4a:	popq	%rbx
10000dc4b:	popq	%r14
10000dc4d:	popq	%r15
10000dc4f:	popq	%rbp
10000dc50:	retq
10000dc51:	pushq	%rbp
10000dc52:	movq	%rsp, %rbp
10000dc55:	pushq	%r14
10000dc57:	pushq	%rbx
10000dc58:	movl	$24, %edi
10000dc5d:	callq	0x100012684 ## symbol stub for: ___cxa_allocate_exception
10000dc62:	movq	%rax, %rbx
10000dc65:	movq	%rax, %rdi
10000dc68:	movl	$15, %esi
10000dc6d:	callq	0x100012558 ## symbol stub for: __ZNSt3__111regex_errorC1ENS_15regex_constants10error_typeE
10000dc72:	movq	29695(%rip), %rsi ## literal pool symbol address: __ZTINSt3__111regex_errorE
10000dc79:	movq	29616(%rip), %rdx ## literal pool symbol address: __ZNSt3__111regex_errorD1Ev
10000dc80:	movq	%rbx, %rdi
10000dc83:	callq	0x1000126a8 ## symbol stub for: ___cxa_throw
10000dc88:	movq	%rax, %r14
10000dc8b:	movq	%rbx, %rdi
10000dc8e:	callq	0x10001269c ## symbol stub for: ___cxa_free_exception
10000dc93:	movq	%r14, %rdi
10000dc96:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000dc9b:	nop
10000dc9c:	pushq	%rbp
10000dc9d:	movq	%rsp, %rbp
10000dca0:	pushq	%r15
10000dca2:	pushq	%r14
10000dca4:	pushq	%r13
10000dca6:	pushq	%r12
10000dca8:	pushq	%rbx
10000dca9:	pushq	%rax
10000dcaa:	movq	%rsi, %r13
10000dcad:	cmpq	%rdx, %rsi
10000dcb0:	je	0x10000dcf9
10000dcb2:	movq	%rdx, %rbx
10000dcb5:	movq	%rdi, %r14
10000dcb8:	movq	56(%rdi), %r15
10000dcbc:	movl	28(%rdi), %r12d
10000dcc0:	movq	%r13, %rsi
10000dcc3:	callq	0x10000dd0c
10000dcc8:	cmpq	%r13, %rax
10000dccb:	je	0x10000dcf9
10000dccd:	incl	%r12d
10000dcd0:	movl	28(%r14), %r9d
10000dcd4:	incl	%r9d
10000dcd7:	movq	%r14, %rdi
10000dcda:	movq	%rax, %rsi
10000dcdd:	movq	%rbx, %rdx
10000dce0:	movq	%r15, %rcx
10000dce3:	movl	%r12d, %r8d
10000dce6:	addq	$8, %rsp
10000dcea:	popq	%rbx
10000dceb:	popq	%r12
10000dced:	popq	%r13
10000dcef:	popq	%r14
10000dcf1:	popq	%r15
10000dcf3:	popq	%rbp
10000dcf4:	jmp	0x10000ddb8
10000dcf9:	movq	%r13, %rax
10000dcfc:	addq	$8, %rsp
10000dd00:	popq	%rbx
10000dd01:	popq	%r12
10000dd03:	popq	%r13
10000dd05:	popq	%r14
10000dd07:	popq	%r15
10000dd09:	popq	%rbp
10000dd0a:	retq
10000dd0b:	nop
10000dd0c:	pushq	%rbp
10000dd0d:	movq	%rsp, %rbp
10000dd10:	pushq	%r15
10000dd12:	pushq	%r14
10000dd14:	pushq	%r12
10000dd16:	pushq	%rbx
10000dd17:	movq	%rdx, %r15
10000dd1a:	movq	%rsi, %r12
10000dd1d:	movq	%rdi, %r14
10000dd20:	callq	0x10000df64
10000dd25:	movq	%rax, %rbx
10000dd28:	cmpq	%r12, %rax
10000dd2b:	setne	%al
10000dd2e:	cmpq	%r15, %rbx
10000dd31:	sete	%cl
10000dd34:	orb	%al, %cl
10000dd36:	jne	0x10000dda7
10000dd38:	leaq	1(%rbx), %rax
10000dd3c:	cmpq	%r15, %rax
10000dd3f:	je	0x10000dda7
10000dd41:	cmpb	$92, (%rbx)
10000dd44:	jne	0x10000dda7
10000dd46:	movb	(%rax), %al
10000dd48:	cmpb	$40, %al
10000dd4a:	jne	0x10000dd95
10000dd4c:	addq	$2, %rbx
10000dd50:	movq	%r14, %rdi
10000dd53:	callq	0x100009b7a
10000dd58:	movl	28(%r14), %r12d
10000dd5c:	movq	%r14, %rdi
10000dd5f:	movq	%rbx, %rsi
10000dd62:	movq	%r15, %rdx
10000dd65:	callq	0x10000dc1a
10000dd6a:	cmpq	%r15, %rax
10000dd6d:	je	0x10000ddb3
10000dd6f:	movq	%rax, %rbx
10000dd72:	incq	%rax
10000dd75:	cmpq	%r15, %rax
10000dd78:	je	0x10000ddb3
10000dd7a:	cmpb	$92, (%rbx)
10000dd7d:	jne	0x10000ddb3
10000dd7f:	cmpb	$41, (%rax)
10000dd82:	jne	0x10000ddb3
10000dd84:	addq	$2, %rbx
10000dd88:	movq	%r14, %rdi
10000dd8b:	movl	%r12d, %esi
10000dd8e:	callq	0x100009bd0
10000dd93:	jmp	0x10000dda7
10000dd95:	movsbl	%al, %esi
10000dd98:	movq	%r14, %rdi
10000dd9b:	callq	0x10000e12e
10000dda0:	movzbl	%al, %eax
10000dda3:	leaq	(%rbx,%rax,2), %rbx
10000dda7:	movq	%rbx, %rax
10000ddaa:	popq	%rbx
10000ddab:	popq	%r12
10000ddad:	popq	%r14
10000ddaf:	popq	%r15
10000ddb1:	popq	%rbp
10000ddb2:	retq
10000ddb3:	callq	0x100008594
10000ddb8:	pushq	%rbp
10000ddb9:	movq	%rsp, %rbp
10000ddbc:	pushq	%r15
10000ddbe:	pushq	%r14
10000ddc0:	pushq	%r13
10000ddc2:	pushq	%r12
10000ddc4:	pushq	%rbx
10000ddc5:	subq	$40, %rsp
10000ddc9:	movq	%rsi, %r13
10000ddcc:	cmpq	%rdx, %rsi
10000ddcf:	je	0x10000df47
10000ddd5:	movl	%r9d, %r15d
10000ddd8:	movl	%r8d, %r12d
10000dddb:	movq	%rdi, %r14
10000ddde:	movb	(%r13), %sil
10000dde2:	cmpb	$42, %sil
10000dde6:	jne	0x10000de0e
10000dde8:	movl	%r12d, %r8d
10000ddeb:	movl	%r15d, %r9d
10000ddee:	movl	$1, (%rsp)
10000ddf5:	movq	%r14, %rdi
10000ddf8:	xorl	%esi, %esi
10000ddfa:	movq	$-1, %rdx
10000de01:	callq	0x10000d64c
10000de06:	incq	%r13
10000de09:	jmp	0x10000df47
10000de0e:	movq	%rdx, %rbx
10000de11:	leaq	1(%r13), %rax
10000de15:	cmpq	%rdx, %rax
10000de18:	sete	%dl
10000de1b:	cmpb	$92, %sil
10000de1f:	setne	%sil
10000de23:	orb	%dl, %sil
10000de26:	jne	0x10000df47
10000de2c:	cmpb	$123, (%rax)
10000de2f:	jne	0x10000df47
10000de35:	movq	%rcx, -64(%rbp)
10000de39:	addq	$2, %r13
10000de3d:	leaq	-48(%rbp), %rcx
10000de41:	movl	$0, (%rcx)
10000de47:	movq	%r14, %rdi
10000de4a:	movq	%r13, %rsi
10000de4d:	movq	%rbx, %rdx
10000de50:	callq	0x10000d786
10000de55:	cmpq	%r13, %rax
10000de58:	je	0x10000df5e
10000de5e:	cmpq	%rbx, %rax
10000de61:	movq	-64(%rbp), %rcx
10000de65:	je	0x10000df59
10000de6b:	movb	(%rax), %dl
10000de6d:	leaq	1(%rax), %rsi
10000de71:	cmpb	$44, %dl
10000de74:	jne	0x10000deed
10000de76:	leaq	-52(%rbp), %rcx
10000de7a:	movl	$4294967295, (%rcx)
10000de80:	movq	%r14, %rdi
10000de83:	movq	%rbx, %rdx
10000de86:	callq	0x10000d786
10000de8b:	cmpq	%rbx, %rax
10000de8e:	je	0x10000df59
10000de94:	movq	%rax, %r13
10000de97:	incq	%rax
10000de9a:	cmpq	%rbx, %rax
10000de9d:	je	0x10000df59
10000dea3:	cmpb	$92, (%r13)
10000dea8:	jne	0x10000df59
10000deae:	xorl	%ebx, %ebx
10000deb0:	cmpb	$125, 1(%r13)
10000deb5:	sete	%al
10000deb8:	jne	0x10000df59
10000debe:	movslq	-52(%rbp), %rdx
10000dec2:	movslq	-48(%rbp), %rsi
10000dec6:	cmpq	$-1, %rdx
10000deca:	movq	-64(%rbp), %rcx
10000dece:	movb	%al, -41(%rbp)
10000ded1:	je	0x10000df21
10000ded3:	cmpl	%esi, %edx
10000ded5:	jl	0x10000df5e
10000dedb:	movl	%r12d, %r8d
10000dede:	movl	%r15d, %r9d
10000dee1:	movl	$1, (%rsp)
10000dee8:	movq	%r14, %rdi
10000deeb:	jmp	0x10000df38
10000deed:	cmpq	%rbx, %rsi
10000def0:	je	0x10000df59
10000def2:	cmpb	$92, %dl
10000def5:	jne	0x10000df59
10000def7:	cmpb	$125, (%rsi)
10000defa:	jne	0x10000df59
10000defc:	addq	$2, %rax
10000df00:	movq	%rax, %r13
10000df03:	movslq	-48(%rbp), %rdx
10000df07:	movl	%r12d, %r8d
10000df0a:	movl	%r15d, %r9d
10000df0d:	movl	$1, (%rsp)
10000df14:	movq	%r14, %rdi
10000df17:	movq	%rdx, %rsi
10000df1a:	callq	0x10000d64c
10000df1f:	jmp	0x10000df47
10000df21:	movl	%r12d, %r8d
10000df24:	movl	%r15d, %r9d
10000df27:	movl	$1, (%rsp)
10000df2e:	movq	%r14, %rdi
10000df31:	movq	$-1, %rdx
10000df38:	callq	0x10000d64c
10000df3d:	movb	-41(%rbp), %al
10000df40:	movb	%al, %bl
10000df42:	leaq	(%r13,%rbx,2), %r13
10000df47:	movq	%r13, %rax
10000df4a:	addq	$40, %rsp
10000df4e:	popq	%rbx
10000df4f:	popq	%r12
10000df51:	popq	%r13
10000df53:	popq	%r14
10000df55:	popq	%r15
10000df57:	popq	%rbp
10000df58:	retq
10000df59:	callq	0x10000d84d
10000df5e:	callq	0x10000d803
10000df63:	nop
10000df64:	pushq	%rbp
10000df65:	movq	%rsp, %rbp
10000df68:	pushq	%r15
10000df6a:	pushq	%r14
10000df6c:	pushq	%r12
10000df6e:	pushq	%rbx
10000df6f:	movq	%rdx, %r15
10000df72:	movq	%rsi, %r12
10000df75:	movq	%rdi, %rbx
10000df78:	cmpq	%rdx, %rsi
10000df7b:	je	0x10000e011
10000df81:	leaq	1(%r12), %r14
10000df86:	cmpq	%r15, %r14
10000df89:	sete	%cl
10000df8c:	movb	(%r12), %al
10000df90:	cmpb	$36, %al
10000df92:	sete	%dl
10000df95:	testb	%dl, %cl
10000df97:	jne	0x10000dfbc
10000df99:	movzbl	%al, %ecx
10000df9c:	addl	$-46, %ecx
10000df9f:	cmpl	$46, %ecx
10000dfa2:	ja	0x10000e03d
10000dfa8:	movabsq	$105553116266497, %rdx
10000dfb2:	btq	%rcx, %rdx
10000dfb6:	jae	0x10000e03d
10000dfbc:	movq	%rbx, %rdi
10000dfbf:	movq	%r12, %rsi
10000dfc2:	movq	%r15, %rdx
10000dfc5:	callq	0x10000e054
10000dfca:	movq	%rax, %r14
10000dfcd:	cmpq	%r12, %rax
10000dfd0:	jne	0x10000e048
10000dfd2:	cmpb	$46, (%r14)
10000dfd6:	jne	0x10000e027
10000dfd8:	movl	$16, %edi
10000dfdd:	callq	0x100012678 ## symbol stub for: __Znwm
10000dfe2:	movq	56(%rbx), %rcx
10000dfe6:	movq	8(%rcx), %rdx
10000dfea:	movq	%rdx, 8(%rax)
10000dfee:	leaq	31243(%rip), %rdx
10000dff5:	addq	$16, %rdx
10000dff9:	movq	%rdx, (%rax)
10000dffc:	movq	%rax, 8(%rcx)
10000e000:	movq	56(%rbx), %rax
10000e004:	movq	8(%rax), %rax
10000e008:	movq	%rax, 56(%rbx)
10000e00c:	incq	%r14
10000e00f:	jmp	0x10000e048
10000e011:	movq	%rbx, %rdi
10000e014:	movq	%r12, %rsi
10000e017:	movq	%r15, %rdx
10000e01a:	callq	0x10000e054
10000e01f:	movq	%rax, %r14
10000e022:	cmpq	%r12, %rax
10000e025:	jne	0x10000e048
10000e027:	movq	%rbx, %rdi
10000e02a:	movq	%r12, %rsi
10000e02d:	movq	%r15, %rdx
10000e030:	popq	%rbx
10000e031:	popq	%r12
10000e033:	popq	%r14
10000e035:	popq	%r15
10000e037:	popq	%rbp
10000e038:	jmp	0x100009a96
10000e03d:	movsbl	%al, %esi
10000e040:	movq	%rbx, %rdi
10000e043:	callq	0x10000a2c8
10000e048:	movq	%r14, %rax
10000e04b:	popq	%rbx
10000e04c:	popq	%r12
10000e04e:	popq	%r14
10000e050:	popq	%r15
10000e052:	popq	%rbp
10000e053:	retq
10000e054:	pushq	%rbp
10000e055:	movq	%rsp, %rbp
10000e058:	pushq	%rbx
10000e059:	pushq	%rax
10000e05a:	movq	%rsi, %rbx
10000e05d:	cmpq	%rdx, %rsi
10000e060:	je	0x10000e097
10000e062:	leaq	1(%rbx), %rax
10000e066:	cmpq	%rdx, %rax
10000e069:	je	0x10000e097
10000e06b:	cmpb	$92, (%rbx)
10000e06e:	jne	0x10000e097
10000e070:	movzbl	(%rax), %eax
10000e073:	leal	-36(%rax), %ecx
10000e076:	cmpl	$58, %ecx
10000e079:	ja	0x10000e097
10000e07b:	movabsq	$396316767208604737, %rdx
10000e085:	btq	%rcx, %rdx
10000e089:	jae	0x10000e097
10000e08b:	movsbl	%al, %esi
10000e08e:	callq	0x10000a2c8
10000e093:	addq	$2, %rbx
10000e097:	movq	%rbx, %rax
10000e09a:	addq	$8, %rsp
10000e09e:	popq	%rbx
10000e09f:	popq	%rbp
10000e0a0:	retq
10000e0a1:	nop
10000e0a2:	pushq	%rbp
10000e0a3:	movq	%rsp, %rbp
10000e0a6:	leaq	29643(%rip), %rax
10000e0ad:	addq	$16, %rax
10000e0b1:	movq	%rax, (%rdi)
10000e0b4:	movq	8(%rdi), %rdi
10000e0b8:	testq	%rdi, %rdi
10000e0bb:	je	0x10000e0c4
10000e0bd:	movq	(%rdi), %rax
10000e0c0:	popq	%rbp
10000e0c1:	jmpq	*8(%rax)
10000e0c4:	popq	%rbp
10000e0c5:	retq
10000e0c6:	pushq	%rbp
10000e0c7:	movq	%rsp, %rbp
10000e0ca:	pushq	%rbx
10000e0cb:	pushq	%rax
10000e0cc:	movq	%rdi, %rbx
10000e0cf:	leaq	29602(%rip), %rax
10000e0d6:	addq	$16, %rax
10000e0da:	movq	%rax, (%rdi)
10000e0dd:	movq	8(%rdi), %rdi
10000e0e1:	testq	%rdi, %rdi
10000e0e4:	je	0x10000e0ec
10000e0e6:	movq	(%rdi), %rax
10000e0e9:	callq	*8(%rax)
10000e0ec:	movq	%rbx, %rdi
10000e0ef:	addq	$8, %rsp
10000e0f3:	popq	%rbx
10000e0f4:	popq	%rbp
10000e0f5:	jmp	0x10001266c ## symbol stub for: __ZdlPv
10000e0fa:	pushq	%rbp
10000e0fb:	movq	%rsp, %rbp
10000e0fe:	movq	16(%rsi), %rax
10000e102:	cmpq	24(%rsi), %rax
10000e106:	je	0x10000e120
10000e108:	cmpb	$0, (%rax)
10000e10b:	je	0x10000e120
10000e10d:	movl	$4294966301, (%rsi)
10000e113:	incq	%rax
10000e116:	movq	%rax, 16(%rsi)
10000e11a:	movq	8(%rdi), %rax
10000e11e:	jmp	0x10000e128
10000e120:	movl	$4294966303, (%rsi)
10000e126:	xorl	%eax, %eax
10000e128:	movq	%rax, 80(%rsi)
10000e12c:	popq	%rbp
10000e12d:	retq
10000e12e:	pushq	%rbp
10000e12f:	movq	%rsp, %rbp
10000e132:	movl	%esi, %eax
10000e134:	andb	$-8, %al
10000e136:	cmpb	$48, %al
10000e138:	setne	%al
10000e13b:	movl	%esi, %ecx
10000e13d:	andb	$-2, %cl
10000e140:	cmpb	$56, %cl
10000e143:	setne	%cl
10000e146:	testb	%cl, %al
10000e148:	jne	0x10000e167
10000e14a:	movzbl	%sil, %esi
10000e14e:	leal	-49(%rsi), %eax
10000e151:	cmpl	$8, %eax
10000e154:	ja	0x10000e167
10000e156:	addl	$-48, %esi
10000e159:	cmpl	28(%rdi), %esi
10000e15c:	ja	0x10000e16b
10000e15e:	callq	0x10000a3f4
10000e163:	movb	$1, %al
10000e165:	jmp	0x10000e169
10000e167:	xorl	%eax, %eax
10000e169:	popq	%rbp
10000e16a:	retq
10000e16b:	callq	0x10000a3a9
10000e170:	pushq	%rbp
10000e171:	movq	%rsp, %rbp
10000e174:	pushq	%r15
10000e176:	pushq	%r14
10000e178:	pushq	%rbx
10000e179:	pushq	%rax
10000e17a:	movq	%rdx, %rbx
10000e17d:	movq	%rsi, %r15
10000e180:	movq	%rdi, %r14
10000e183:	callq	0x10000e1b6
10000e188:	cmpq	%r15, %rax
10000e18b:	je	0x10000e1b1
10000e18d:	movq	%rax, %r15
10000e190:	movq	%r14, %rdi
10000e193:	movq	%rax, %rsi
10000e196:	movq	%rbx, %rdx
10000e199:	callq	0x10000e1b6
10000e19e:	cmpq	%r15, %rax
10000e1a1:	jne	0x10000e18d
10000e1a3:	movq	%r15, %rax
10000e1a6:	addq	$8, %rsp
10000e1aa:	popq	%rbx
10000e1ab:	popq	%r14
10000e1ad:	popq	%r15
10000e1af:	popq	%rbp
10000e1b0:	retq
10000e1b1:	callq	0x10000dc51
10000e1b6:	pushq	%rbp
10000e1b7:	movq	%rsp, %rbp
10000e1ba:	pushq	%r15
10000e1bc:	pushq	%r14
10000e1be:	pushq	%r13
10000e1c0:	pushq	%r12
10000e1c2:	pushq	%rbx
10000e1c3:	subq	$24, %rsp
10000e1c7:	movq	%rdx, %rbx
10000e1ca:	movq	%rsi, %r13
10000e1cd:	movq	%rdi, %r12
10000e1d0:	movq	56(%rdi), %rax
10000e1d4:	movq	%rax, -56(%rbp)
10000e1d8:	movl	28(%rdi), %r15d
10000e1dc:	callq	0x10000e312
10000e1e1:	movq	%rax, %r14
10000e1e4:	cmpq	%r13, %rax
10000e1e7:	setne	%al
10000e1ea:	cmpq	%rbx, %r14
10000e1ed:	sete	%cl
10000e1f0:	orb	%al, %cl
10000e1f2:	jne	0x10000e2c7
10000e1f8:	movzbl	(%r14), %eax
10000e1fc:	cmpl	$36, %eax
10000e1ff:	je	0x10000e279
10000e201:	cmpl	$40, %eax
10000e204:	je	0x10000e22c
10000e206:	cmpl	$94, %eax
10000e209:	jne	0x10000e2c7
10000e20f:	movl	$24, %edi
10000e214:	callq	0x100012678 ## symbol stub for: __Znwm
10000e219:	movl	$1520, %ecx
10000e21e:	andl	24(%r12), %ecx
10000e223:	leaq	29310(%rip), %rdx
10000e22a:	jmp	0x10000e294
10000e22c:	movq	%r12, %rdi
10000e22f:	callq	0x100009b7a
10000e234:	movl	28(%r12), %eax
10000e239:	movl	%eax, -44(%rbp)
10000e23c:	incl	36(%r12)
10000e241:	incq	%r14
10000e244:	movq	%r12, %rdi
10000e247:	movq	%r14, %rsi
10000e24a:	movq	%rbx, %rdx
10000e24d:	callq	0x100007756
10000e252:	cmpq	%rbx, %rax
10000e255:	je	0x10000e30c
10000e25b:	movq	%rax, %r14
10000e25e:	cmpb	$41, (%rax)
10000e261:	jne	0x10000e30c
10000e267:	movq	%r12, %rdi
10000e26a:	movl	-44(%rbp), %esi
10000e26d:	callq	0x100009bd0
10000e272:	decl	36(%r12)
10000e277:	jmp	0x10000e2c4
10000e279:	movl	$24, %edi
10000e27e:	callq	0x100012678 ## symbol stub for: __Znwm
10000e283:	movl	$1520, %ecx
10000e288:	andl	24(%r12), %ecx
10000e28d:	leaq	29276(%rip), %rdx
10000e294:	addq	$16, %rdx
10000e298:	cmpl	$1024, %ecx
10000e29e:	movq	56(%r12), %rcx
10000e2a3:	movq	8(%rcx), %rsi
10000e2a7:	movq	%rsi, 8(%rax)
10000e2ab:	movq	%rdx, (%rax)
10000e2ae:	sete	16(%rax)
10000e2b2:	movq	%rax, 8(%rcx)
10000e2b6:	movq	56(%r12), %rax
10000e2bb:	movq	8(%rax), %rax
10000e2bf:	movq	%rax, 56(%r12)
10000e2c4:	incq	%r14
10000e2c7:	cmpq	%r13, %r14
10000e2ca:	je	0x10000e2fa
10000e2cc:	incl	%r15d
10000e2cf:	movl	28(%r12), %r9d
10000e2d4:	incl	%r9d
10000e2d7:	movq	%r12, %rdi
10000e2da:	movq	%r14, %rsi
10000e2dd:	movq	%rbx, %rdx
10000e2e0:	movq	-56(%rbp), %rcx
10000e2e4:	movl	%r15d, %r8d
10000e2e7:	addq	$24, %rsp
10000e2eb:	popq	%rbx
10000e2ec:	popq	%r12
10000e2ee:	popq	%r13
10000e2f0:	popq	%r14
10000e2f2:	popq	%r15
10000e2f4:	popq	%rbp
10000e2f5:	jmp	0x100008184
10000e2fa:	movq	%r14, %rax
10000e2fd:	addq	$24, %rsp
10000e301:	popq	%rbx
10000e302:	popq	%r12
10000e304:	popq	%r13
10000e306:	popq	%r14
10000e308:	popq	%r15
10000e30a:	popq	%rbp
10000e30b:	retq
10000e30c:	callq	0x100008594
10000e311:	nop
10000e312:	pushq	%rbp
10000e313:	movq	%rsp, %rbp
10000e316:	pushq	%r15
10000e318:	pushq	%r14
10000e31a:	pushq	%r12
10000e31c:	pushq	%rbx
10000e31d:	movq	%rdx, %r15
10000e320:	movq	%rsi, %r12
10000e323:	movq	%rdi, %rbx
10000e326:	callq	0x10000e3b0
10000e32b:	movq	%rax, %r14
10000e32e:	cmpq	%r12, %rax
10000e331:	jne	0x10000e349
10000e333:	movq	%rbx, %rdi
10000e336:	movq	%r12, %rsi
10000e339:	movq	%r15, %rdx
10000e33c:	callq	0x10000e40e
10000e341:	movq	%rax, %r14
10000e344:	cmpq	%r12, %rax
10000e347:	je	0x10000e355
10000e349:	movq	%r14, %rax
10000e34c:	popq	%rbx
10000e34d:	popq	%r12
10000e34f:	popq	%r14
10000e351:	popq	%r15
10000e353:	popq	%rbp
10000e354:	retq
10000e355:	cmpq	%r15, %r12
10000e358:	je	0x10000e399
10000e35a:	cmpb	$46, (%r14)
10000e35e:	jne	0x10000e399
10000e360:	movl	$16, %edi
10000e365:	callq	0x100012678 ## symbol stub for: __Znwm
10000e36a:	movq	56(%rbx), %rcx
10000e36e:	movq	8(%rcx), %rdx
10000e372:	movq	%rdx, 8(%rax)
10000e376:	leaq	30339(%rip), %rdx
10000e37d:	addq	$16, %rdx
10000e381:	movq	%rdx, (%rax)
10000e384:	movq	%rax, 8(%rcx)
10000e388:	movq	56(%rbx), %rax
10000e38c:	movq	8(%rax), %rax
10000e390:	movq	%rax, 56(%rbx)
10000e394:	incq	%r14
10000e397:	jmp	0x10000e349
10000e399:	movq	%rbx, %rdi
10000e39c:	movq	%r12, %rsi
10000e39f:	movq	%r15, %rdx
10000e3a2:	popq	%rbx
10000e3a3:	popq	%r12
10000e3a5:	popq	%r14
10000e3a7:	popq	%r15
10000e3a9:	popq	%rbp
10000e3aa:	jmp	0x100009a96
10000e3af:	nop
10000e3b0:	pushq	%rbp
10000e3b1:	movq	%rsp, %rbp
10000e3b4:	pushq	%rbx
10000e3b5:	pushq	%rax
10000e3b6:	movq	%rsi, %rbx
10000e3b9:	cmpq	%rdx, %rsi
10000e3bc:	je	0x10000e3db
10000e3be:	movb	(%rbx), %al
10000e3c0:	movzbl	%al, %ecx
10000e3c3:	leal	-36(%rcx), %edx
10000e3c6:	cmpl	$58, %edx
10000e3c9:	ja	0x10000e3f8
10000e3cb:	movabsq	$396316767342822609, %rsi
10000e3d5:	btq	%rdx, %rsi
10000e3d9:	jae	0x10000e3e5
10000e3db:	movq	%rbx, %rax
10000e3de:	addq	$8, %rsp
10000e3e2:	popq	%rbx
10000e3e3:	popq	%rbp
10000e3e4:	retq
10000e3e5:	cmpq	$5, %rdx
10000e3e9:	jne	0x10000e3f8
10000e3eb:	cmpl	$0, 36(%rdi)
10000e3ef:	jne	0x10000e3db
10000e3f1:	movl	$41, %esi
10000e3f6:	jmp	0x10000e403
10000e3f8:	addl	$-123, %ecx
10000e3fb:	cmpl	$2, %ecx
10000e3fe:	jb	0x10000e3db
10000e400:	movsbl	%al, %esi
10000e403:	callq	0x10000a2c8
10000e408:	incq	%rbx
10000e40b:	jmp	0x10000e3db
10000e40d:	nop
10000e40e:	pushq	%rbp
10000e40f:	movq	%rsp, %rbp
10000e412:	pushq	%rbx
10000e413:	pushq	%rax
10000e414:	movq	%rsi, %rbx
10000e417:	cmpq	%rdx, %rsi
10000e41a:	je	0x10000e45d
10000e41c:	leaq	1(%rbx), %rsi
10000e420:	cmpq	%rdx, %rsi
10000e423:	je	0x10000e45d
10000e425:	cmpb	$92, (%rbx)
10000e428:	jne	0x10000e45d
10000e42a:	movb	(%rsi), %al
10000e42c:	movzbl	%al, %ecx
10000e42f:	leal	-36(%rcx), %r8d
10000e433:	cmpl	$58, %r8d
10000e437:	ja	0x10000e449
10000e439:	movabsq	$396316767342822641, %r9
10000e443:	btq	%r8, %r9
10000e447:	jb	0x10000e451
10000e449:	addl	$-123, %ecx
10000e44c:	cmpl	$3, %ecx
10000e44f:	jae	0x10000e467
10000e451:	movsbl	%al, %esi
10000e454:	callq	0x10000a2c8
10000e459:	addq	$2, %rbx
10000e45d:	movq	%rbx, %rax
10000e460:	addq	$8, %rsp
10000e464:	popq	%rbx
10000e465:	popq	%rbp
10000e466:	retq
10000e467:	movl	$496, %ecx
10000e46c:	andl	24(%rdi), %ecx
10000e46f:	cmpl	$64, %ecx
10000e472:	jne	0x10000e481
10000e474:	xorl	%ecx, %ecx
10000e476:	addq	$8, %rsp
10000e47a:	popq	%rbx
10000e47b:	popq	%rbp
10000e47c:	jmp	0x10000c3de
10000e481:	movsbl	%al, %esi
10000e484:	callq	0x10000e12e
10000e489:	movzbl	%al, %eax
10000e48c:	leaq	(%rbx,%rax,2), %rbx
10000e490:	jmp	0x10000e45d
10000e492:	pushq	%rbp
10000e493:	movq	%rsp, %rbp
10000e496:	pushq	%rbx
10000e497:	pushq	%rax
10000e498:	movq	8(%rdi), %rbx
10000e49c:	testq	%rbx, %rbx
10000e49f:	je	0x10000e4b3
10000e4a1:	movq	$-1, %rax
10000e4a8:	lock
10000e4a9:	xaddq	%rax, 8(%rbx)
10000e4ae:	testq	%rax, %rax
10000e4b1:	je	0x10000e4ba
10000e4b3:	addq	$8, %rsp
10000e4b7:	popq	%rbx
10000e4b8:	popq	%rbp
10000e4b9:	retq
10000e4ba:	movq	(%rbx), %rax
10000e4bd:	movq	%rbx, %rdi
10000e4c0:	callq	*16(%rax)
10000e4c3:	movq	%rbx, %rdi
10000e4c6:	addq	$8, %rsp
10000e4ca:	popq	%rbx
10000e4cb:	popq	%rbp
10000e4cc:	jmp	0x1000125dc ## symbol stub for: __ZNSt3__119__shared_weak_count14__release_weakEv
10000e4d1:	nop
10000e4d2:	pushq	%rbp
10000e4d3:	movq	%rsp, %rbp
10000e4d6:	pushq	%r14
10000e4d8:	pushq	%rbx
10000e4d9:	movq	%rdi, %rbx
10000e4dc:	movups	(%rsi), %xmm0
10000e4df:	xorps	%xmm1, %xmm1
10000e4e2:	movups	%xmm1, (%rsi)
10000e4e5:	movq	8(%rdi), %r14
10000e4e9:	movups	%xmm0, (%rdi)
10000e4ec:	testq	%r14, %r14
10000e4ef:	je	0x10000e514
10000e4f1:	movq	$-1, %rax
10000e4f8:	lock
10000e4f9:	xaddq	%rax, 8(%r14)
10000e4fe:	testq	%rax, %rax
10000e501:	jne	0x10000e514
10000e503:	movq	(%r14), %rax
10000e506:	movq	%r14, %rdi
10000e509:	callq	*16(%rax)
10000e50c:	movq	%r14, %rdi
10000e50f:	callq	0x1000125dc ## symbol stub for: __ZNSt3__119__shared_weak_count14__release_weakEv
10000e514:	movq	%rbx, %rax
10000e517:	popq	%rbx
10000e518:	popq	%r14
10000e51a:	popq	%rbp
10000e51b:	retq
10000e51c:	pushq	%rbp
10000e51d:	movq	%rsp, %rbp
10000e520:	pushq	%r15
10000e522:	pushq	%r14
10000e524:	pushq	%rbx
10000e525:	pushq	%rax
10000e526:	movq	(%rdi), %r15
10000e529:	testq	%r15, %r15
10000e52c:	je	0x10000e568
10000e52e:	movq	%rdi, %rbx
10000e531:	movq	8(%rdi), %r14
10000e535:	movq	%r15, %rdi
10000e538:	cmpq	%r15, %r14
10000e53b:	je	0x10000e551
10000e53d:	addq	$-88, %r14
10000e541:	movq	%r14, %rdi
10000e544:	callq	0x1000058f8
10000e549:	cmpq	%r15, %r14
10000e54c:	jne	0x10000e53d
10000e54e:	movq	(%rbx), %rdi
10000e551:	movq	%r15, 8(%rbx)
10000e555:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000e55a:	xorps	%xmm0, %xmm0
10000e55d:	movups	%xmm0, (%rbx)
10000e560:	movq	$0, 16(%rbx)
10000e568:	addq	$8, %rsp
10000e56c:	popq	%rbx
10000e56d:	popq	%r14
10000e56f:	popq	%r15
10000e571:	popq	%rbp
10000e572:	retq
10000e573:	nop
10000e574:	pushq	%rbp
10000e575:	movq	%rsp, %rbp
10000e578:	pushq	%r15
10000e57a:	pushq	%r14
10000e57c:	pushq	%r12
10000e57e:	pushq	%rbx
10000e57f:	subq	$16, %rsp
10000e583:	movq	%rdi, -48(%rbp)
10000e587:	movb	$0, -40(%rbp)
10000e58b:	testq	%rcx, %rcx
10000e58e:	je	0x10000e5ba
10000e590:	movq	%rdx, %r14
10000e593:	movq	%rsi, %r15
10000e596:	movq	%rdi, %rbx
10000e599:	movq	%rcx, %rsi
10000e59c:	callq	0x10000e5e4
10000e5a1:	movq	8(%rbx), %r12
10000e5a5:	movq	%rbx, %rdi
10000e5a8:	movq	%r15, %rsi
10000e5ab:	movq	%r14, %rdx
10000e5ae:	movq	%r12, %rcx
10000e5b1:	callq	0x10000e620
10000e5b6:	movq	%rax, 8(%rbx)
10000e5ba:	addq	$16, %rsp
10000e5be:	popq	%rbx
10000e5bf:	popq	%r12
10000e5c1:	popq	%r14
10000e5c3:	popq	%r15
10000e5c5:	popq	%rbp
10000e5c6:	retq
10000e5c7:	movq	%rax, %r14
10000e5ca:	movq	%r12, 8(%rbx)
10000e5ce:	jmp	0x10000e5d3
10000e5d0:	movq	%rax, %r14
10000e5d3:	leaq	-48(%rbp), %rdi
10000e5d7:	callq	0x10000582e
10000e5dc:	movq	%r14, %rdi
10000e5df:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000e5e4:	pushq	%rbp
10000e5e5:	movq	%rsp, %rbp
10000e5e8:	pushq	%rbx
10000e5e9:	pushq	%rax
10000e5ea:	movabsq	$768614336404564651, %rax
10000e5f4:	cmpq	%rax, %rsi
10000e5f7:	jae	0x10000e61b
10000e5f9:	movq	%rdi, %rbx
10000e5fc:	callq	0x100009136
10000e601:	movq	%rax, (%rbx)
10000e604:	movq	%rax, 8(%rbx)
10000e608:	leaq	(%rdx,%rdx,2), %rcx
10000e60c:	leaq	(%rax,%rcx,8), %rax
10000e610:	movq	%rax, 16(%rbx)
10000e614:	addq	$8, %rsp
10000e618:	popq	%rbx
10000e619:	popq	%rbp
10000e61a:	retq
10000e61b:	callq	0x10000cf8c
10000e620:	pushq	%rbp
10000e621:	movq	%rsp, %rbp
10000e624:	pushq	%r15
10000e626:	pushq	%r14
10000e628:	pushq	%rbx
10000e629:	subq	$56, %rsp
10000e62d:	movq	%rcx, %rbx
10000e630:	leaq	-32(%rbp), %rax
10000e634:	movq	%rcx, (%rax)
10000e637:	leaq	-72(%rbp), %rcx
10000e63b:	movq	%rbx, (%rcx)
10000e63e:	movq	%rdi, -64(%rbp)
10000e642:	movq	%rcx, -56(%rbp)
10000e646:	movq	%rax, -48(%rbp)
10000e64a:	movb	$0, -40(%rbp)
10000e64e:	cmpq	%rdx, %rsi
10000e651:	je	0x10000e679
10000e653:	movq	%rdx, %r14
10000e656:	movq	%rsi, %r15
10000e659:	movq	(%r15), %rsi
10000e65c:	movq	%rbx, %rdi
10000e65f:	callq	0x100000b40
10000e664:	addq	$8, %r15
10000e668:	movq	-32(%rbp), %rbx
10000e66c:	addq	$24, %rbx
10000e670:	movq	%rbx, -32(%rbp)
10000e674:	cmpq	%r14, %r15
10000e677:	jne	0x10000e659
10000e679:	leaq	-64(%rbp), %rdi
10000e67d:	movb	$1, 24(%rdi)
10000e681:	callq	0x10000e6a8
10000e686:	movq	%rbx, %rax
10000e689:	addq	$56, %rsp
10000e68d:	popq	%rbx
10000e68e:	popq	%r14
10000e690:	popq	%r15
10000e692:	popq	%rbp
10000e693:	retq
10000e694:	movq	%rax, %rbx
10000e697:	leaq	-64(%rbp), %rdi
10000e69b:	callq	0x10000e6a8
10000e6a0:	movq	%rbx, %rdi
10000e6a3:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000e6a8:	pushq	%rbp
10000e6a9:	movq	%rsp, %rbp
10000e6ac:	cmpb	$0, 24(%rdi)
10000e6b0:	jne	0x10000e6b7
10000e6b2:	callq	0x10000e6c2
10000e6b7:	popq	%rbp
10000e6b8:	retq
10000e6b9:	movq	%rax, %rdi
10000e6bc:	callq	0x100001625
10000e6c1:	nop
10000e6c2:	pushq	%rbp
10000e6c3:	movq	%rsp, %rbp
10000e6c6:	pushq	%r14
10000e6c8:	pushq	%rbx
10000e6c9:	movq	8(%rdi), %rax
10000e6cd:	movq	16(%rdi), %rcx
10000e6d1:	movq	(%rcx), %rbx
10000e6d4:	movq	(%rax), %r14
10000e6d7:	cmpq	%r14, %rbx
10000e6da:	je	0x10000e6f1
10000e6dc:	testb	$1, -24(%rbx)
10000e6e0:	je	0x10000e6eb
10000e6e2:	movq	-8(%rbx), %rdi
10000e6e6:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000e6eb:	addq	$-24, %rbx
10000e6ef:	jmp	0x10000e6d7
10000e6f1:	popq	%rbx
10000e6f2:	popq	%r14
10000e6f4:	popq	%rbp
10000e6f5:	retq
10000e6f6:	movq	(%rdi), %rsi
10000e6f9:	testq	%rsi, %rsi
10000e6fc:	je	0x10000e728
10000e6fe:	pushq	%rbp
10000e6ff:	movq	%rsp, %rbp
10000e702:	pushq	%rbx
10000e703:	pushq	%rax
10000e704:	movq	%rdi, %rbx
10000e707:	callq	0x100005860
10000e70c:	movq	(%rbx), %rdi
10000e70f:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000e714:	xorps	%xmm0, %xmm0
10000e717:	movups	%xmm0, (%rbx)
10000e71a:	movq	$0, 16(%rbx)
10000e722:	addq	$8, %rsp
10000e726:	popq	%rbx
10000e727:	popq	%rbp
10000e728:	retq
10000e729:	nop
10000e72a:	pushq	%rbp
10000e72b:	movq	%rsp, %rbp
10000e72e:	pushq	%r15
10000e730:	pushq	%r14
10000e732:	pushq	%r13
10000e734:	pushq	%r12
10000e736:	pushq	%rbx
10000e737:	subq	$24, %rsp
10000e73b:	movq	%rsi, %r15
10000e73e:	movq	%rdi, %rbx
10000e741:	movq	8(%rdi), %r14
10000e745:	movq	16(%rdi), %rax
10000e749:	movq	%rax, %rcx
10000e74c:	subq	%r14, %rcx
10000e74f:	cmpq	%rsi, %rcx
10000e752:	jae	0x10000e7a5
10000e754:	movq	(%rbx), %rdx
10000e757:	subq	%rdx, %r14
10000e75a:	movq	%r14, %rcx
10000e75d:	addq	%r15, %rcx
10000e760:	js	0x10000e827
10000e766:	movq	%rdx, -56(%rbp)
10000e76a:	subq	%rdx, %rax
10000e76d:	leaq	(%rax,%rax), %rdx
10000e771:	cmpq	%rcx, %rdx
10000e774:	cmovaq	%rdx, %rcx
10000e778:	movabsq	$4611686018427387903, %rdx
10000e782:	cmpq	%rdx, %rax
10000e785:	movabsq	$9223372036854775807, %r13
10000e78f:	cmovbq	%rcx, %r13
10000e793:	testq	%r13, %r13
10000e796:	je	0x10000e7c2
10000e798:	movq	%r13, %rdi
10000e79b:	callq	0x100012678 ## symbol stub for: __Znwm
10000e7a0:	movq	%rax, %r12
10000e7a3:	jmp	0x10000e7c5
10000e7a5:	testq	%r15, %r15
10000e7a8:	je	0x10000e7bc
10000e7aa:	leaq	(%r14,%r15), %r12
10000e7ae:	movq	%r14, %rdi
10000e7b1:	movq	%r15, %rsi
10000e7b4:	callq	0x10001267e ## symbol stub for: ___bzero
10000e7b9:	movq	%r12, %r14
10000e7bc:	movq	%r14, 8(%rbx)
10000e7c0:	jmp	0x10000e818
10000e7c2:	xorl	%r12d, %r12d
10000e7c5:	leaq	(%r12,%r14), %rdi
10000e7c9:	addq	%r12, %r13
10000e7cc:	leaq	(%rdi,%r15), %rax
10000e7d0:	movq	%rax, -48(%rbp)
10000e7d4:	movq	%r15, %rsi
10000e7d7:	callq	0x10001267e ## symbol stub for: ___bzero
10000e7dc:	movq	%r12, %rdi
10000e7df:	movq	-56(%rbp), %r15
10000e7e3:	movq	%r15, %rsi
10000e7e6:	movq	%r14, %rdx
10000e7e9:	callq	0x10001273e ## symbol stub for: _memcpy
10000e7ee:	movq	%r12, (%rbx)
10000e7f1:	movq	-48(%rbp), %rax
10000e7f5:	movq	%rax, 8(%rbx)
10000e7f9:	movq	%r13, 16(%rbx)
10000e7fd:	testq	%r15, %r15
10000e800:	je	0x10000e818
10000e802:	movq	%r15, %rdi
10000e805:	addq	$24, %rsp
10000e809:	popq	%rbx
10000e80a:	popq	%r12
10000e80c:	popq	%r13
10000e80e:	popq	%r14
10000e810:	popq	%r15
10000e812:	popq	%rbp
10000e813:	jmp	0x10001266c ## symbol stub for: __ZdlPv
10000e818:	addq	$24, %rsp
10000e81c:	popq	%rbx
10000e81d:	popq	%r12
10000e81f:	popq	%r13
10000e821:	popq	%r14
10000e823:	popq	%r15
10000e825:	popq	%rbp
10000e826:	retq
10000e827:	callq	0x1000068f0
10000e82c:	pushq	%rbp
10000e82d:	movq	%rsp, %rbp
10000e830:	pushq	%rbx
10000e831:	pushq	%rax
10000e832:	movq	%rdi, %rbx
10000e835:	movq	16(%rdi), %rsi
10000e839:	callq	0x10000e85c
10000e83e:	movq	(%rbx), %rdi
10000e841:	movq	$0, (%rbx)
10000e848:	addq	$8, %rsp
10000e84c:	testq	%rdi, %rdi
10000e84f:	je	0x10000e858
10000e851:	popq	%rbx
10000e852:	popq	%rbp
10000e853:	jmp	0x10001266c ## symbol stub for: __ZdlPv
10000e858:	popq	%rbx
10000e859:	popq	%rbp
10000e85a:	retq
10000e85b:	nop
10000e85c:	testq	%rsi, %rsi
10000e85f:	je	0x10000e88b
10000e861:	pushq	%rbp
10000e862:	movq	%rsp, %rbp
10000e865:	pushq	%r14
10000e867:	pushq	%rbx
10000e868:	movq	%rsi, %rbx
10000e86b:	movq	(%rbx), %r14
10000e86e:	leaq	16(%rbx), %rdi
10000e872:	callq	0x10000e88c
10000e877:	movq	%rbx, %rdi
10000e87a:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000e87f:	movq	%r14, %rbx
10000e882:	testq	%r14, %r14
10000e885:	jne	0x10000e86b
10000e887:	popq	%rbx
10000e888:	popq	%r14
10000e88a:	popq	%rbp
10000e88b:	retq
10000e88c:	pushq	%rbp
10000e88d:	movq	%rsp, %rbp
10000e890:	pushq	%rbx
10000e891:	pushq	%rax
10000e892:	movq	%rdi, %rbx
10000e895:	movl	24(%rdi), %edi
10000e898:	cmpl	$-1, %edi
10000e89b:	je	0x10000e8bc
10000e89d:	movl	$9, %esi
10000e8a2:	callq	0x10001272c ## symbol stub for: _kill
10000e8a7:	movl	24(%rbx), %edi
10000e8aa:	movl	$4294967295, 24(%rbx)
10000e8b1:	xorl	%esi, %esi
10000e8b3:	xorl	%edx, %edx
10000e8b5:	xorl	%ecx, %ecx
10000e8b7:	callq	0x100012792 ## symbol stub for: _wait4
10000e8bc:	testb	$1, (%rbx)
10000e8bf:	jne	0x10000e8c8
10000e8c1:	addq	$8, %rsp
10000e8c5:	popq	%rbx
10000e8c6:	popq	%rbp
10000e8c7:	retq
10000e8c8:	movq	16(%rbx), %rdi
10000e8cc:	addq	$8, %rsp
10000e8d0:	popq	%rbx
10000e8d1:	popq	%rbp
10000e8d2:	jmp	0x10001266c ## symbol stub for: __ZdlPv
10000e8d7:	movq	%rax, %rdi
10000e8da:	callq	0x100001625
10000e8df:	nop
10000e8e0:	pushq	%rbp
10000e8e1:	movq	%rsp, %rbp
10000e8e4:	pushq	%r14
10000e8e6:	pushq	%rbx
10000e8e7:	movq	%rdi, %rbx
10000e8ea:	xorps	%xmm0, %xmm0
10000e8ed:	movups	%xmm0, (%rdi)
10000e8f0:	movq	$0, 16(%rdi)
10000e8f8:	movq	(%rsi), %rsi
10000e8fb:	leaq	-1(%rsi), %rdx
10000e8ff:	cmpb	$0, 1(%rdx)
10000e903:	leaq	1(%rdx), %rdx
10000e907:	jne	0x10000e8ff
10000e909:	movq	%rbx, %rdi
10000e90c:	callq	0x10000e930
10000e911:	popq	%rbx
10000e912:	popq	%r14
10000e914:	popq	%rbp
10000e915:	retq
10000e916:	movq	%rax, %r14
10000e919:	testb	$1, (%rbx)
10000e91c:	je	0x10000e927
10000e91e:	movq	16(%rbx), %rdi
10000e922:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000e927:	movq	%r14, %rdi
10000e92a:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000e92f:	nop
10000e930:	pushq	%rbp
10000e931:	movq	%rsp, %rbp
10000e934:	pushq	%r15
10000e936:	pushq	%r14
10000e938:	pushq	%r13
10000e93a:	pushq	%r12
10000e93c:	pushq	%rbx
10000e93d:	subq	$40, %rsp
10000e941:	movq	%rsi, %r14
10000e944:	movq	%rdi, %rbx
10000e947:	movb	(%rdi), %al
10000e949:	testb	$1, %al
10000e94b:	jne	0x10000e968
10000e94d:	cmpq	%r14, %rdx
10000e950:	je	0x10000ea5a
10000e956:	movzbl	%al, %r12d
10000e95a:	shrl	%r12d
10000e95d:	leaq	1(%rbx), %rcx
10000e961:	movl	$22, %esi
10000e966:	jmp	0x10000e986
10000e968:	cmpq	%r14, %rdx
10000e96b:	je	0x10000ea5a
10000e971:	movq	(%rbx), %rax
10000e974:	movq	8(%rbx), %r12
10000e978:	movq	%rax, %rsi
10000e97b:	andq	$-2, %rsi
10000e97f:	decq	%rsi
10000e982:	movq	16(%rbx), %rcx
10000e986:	movq	%rdx, %r13
10000e989:	subq	%r14, %r13
10000e98c:	cmpq	%r14, %rcx
10000e98f:	ja	0x10000e9c5
10000e991:	addq	%r12, %rcx
10000e994:	incq	%rcx
10000e997:	cmpq	%r14, %rcx
10000e99a:	jbe	0x10000e9c5
10000e99c:	leaq	-64(%rbp), %r15
10000e9a0:	movq	%r15, %rdi
10000e9a3:	movq	%r14, %rsi
10000e9a6:	movq	%r13, %rcx
10000e9a9:	callq	0x10000b8ca
10000e9ae:	movzbl	(%r15), %edx
10000e9b2:	testb	$1, %dl
10000e9b5:	je	0x10000ea3d
10000e9bb:	movq	-48(%rbp), %rsi
10000e9bf:	movq	-56(%rbp), %rdx
10000e9c3:	jmp	0x10000ea43
10000e9c5:	movq	%rsi, %rcx
10000e9c8:	subq	%r12, %rcx
10000e9cb:	cmpq	%r13, %rcx
10000e9ce:	jae	0x10000e9fe
10000e9d0:	movq	%rdx, %r15
10000e9d3:	movq	%r12, %rdx
10000e9d6:	subq	%rsi, %rdx
10000e9d9:	addq	%r13, %rdx
10000e9dc:	movq	$0, (%rsp)
10000e9e4:	movq	%rbx, %rdi
10000e9e7:	movq	%r12, %rcx
10000e9ea:	movq	%r12, %r8
10000e9ed:	xorl	%r9d, %r9d
10000e9f0:	callq	0x100012576 ## symbol stub for: __ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE9__grow_byEmmmmmm
10000e9f5:	movq	%r15, %rdx
10000e9f8:	movq	%r12, 8(%rbx)
10000e9fc:	movb	(%rbx), %al
10000e9fe:	testb	$1, %al
10000ea00:	jne	0x10000ea08
10000ea02:	leaq	1(%rbx), %r15
10000ea06:	jmp	0x10000ea0c
10000ea08:	movq	16(%rbx), %r15
10000ea0c:	addq	%r12, %r15
10000ea0f:	cmpq	%r14, %rdx
10000ea12:	je	0x10000ea22
10000ea14:	movq	%r15, %rdi
10000ea17:	movq	%r14, %rsi
10000ea1a:	movq	%r13, %rdx
10000ea1d:	callq	0x100012744 ## symbol stub for: _memmove
10000ea22:	movb	$0, (%r15,%r13)
10000ea27:	addq	%r13, %r12
10000ea2a:	testb	$1, (%rbx)
10000ea2d:	jne	0x10000ea37
10000ea2f:	addb	%r12b, %r12b
10000ea32:	movb	%r12b, (%rbx)
10000ea35:	jmp	0x10000ea5a
10000ea37:	movq	%r12, 8(%rbx)
10000ea3b:	jmp	0x10000ea5a
10000ea3d:	shrl	%edx
10000ea3f:	leaq	-63(%rbp), %rsi
10000ea43:	movq	%rbx, %rdi
10000ea46:	callq	0x10001256a ## symbol stub for: __ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6appendEPKcm
10000ea4b:	testb	$1, -64(%rbp)
10000ea4f:	je	0x10000ea5a
10000ea51:	movq	-48(%rbp), %rdi
10000ea55:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000ea5a:	movq	%rbx, %rax
10000ea5d:	addq	$40, %rsp
10000ea61:	popq	%rbx
10000ea62:	popq	%r12
10000ea64:	popq	%r13
10000ea66:	popq	%r14
10000ea68:	popq	%r15
10000ea6a:	popq	%rbp
10000ea6b:	retq
10000ea6c:	movq	%rax, %rbx
10000ea6f:	testb	$1, -64(%rbp)
10000ea73:	je	0x10000ea7e
10000ea75:	movq	-48(%rbp), %rdi
10000ea79:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000ea7e:	movq	%rbx, %rdi
10000ea81:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000ea86:	pushq	%rbp
10000ea87:	movq	%rsp, %rbp
10000ea8a:	pushq	%r14
10000ea8c:	pushq	%rbx
10000ea8d:	cmpq	$0, 120(%rdi)
10000ea92:	je	0x10000ea9b
10000ea94:	xorl	%eax, %eax
10000ea96:	popq	%rbx
10000ea97:	popq	%r14
10000ea99:	popq	%rbp
10000ea9a:	retq
10000ea9b:	movl	%edx, %ebx
10000ea9d:	movq	%rdi, %r14
10000eaa0:	movl	%edx, %ecx
10000eaa2:	andl	$-3, %ecx
10000eaa5:	leaq	20417(%rip), %rax ## literal pool for: "w"
10000eaac:	cmpl	$47, %ecx
10000eaaf:	jg	0x10000ead1
10000eab1:	decl	%ecx
10000eab3:	cmpl	$28, %ecx
10000eab6:	ja	0x10000ea94
10000eab8:	leaq	161(%rip), %rdx
10000eabf:	movslq	(%rdx,%rcx,4), %rcx
10000eac3:	addq	%rdx, %rcx
10000eac6:	jmpq	*%rcx
10000eac8:	leaq	20384(%rip), %rax ## literal pool for: "a"
10000eacf:	jmp	0x10000eb42
10000ead1:	cmpl	$55, %ecx
10000ead4:	jg	0x10000eae9
10000ead6:	cmpl	$48, %ecx
10000ead9:	je	0x10000eb42
10000eadb:	cmpl	$52, %ecx
10000eade:	jne	0x10000ea94
10000eae0:	leaq	20373(%rip), %rax ## literal pool for: "wb"
10000eae7:	jmp	0x10000eb42
10000eae9:	cmpl	$56, %ecx
10000eaec:	je	0x10000eb3b
10000eaee:	cmpl	$60, %ecx
10000eaf1:	jne	0x10000ea94
10000eaf3:	leaq	20367(%rip), %rax ## literal pool for: "w+b"
10000eafa:	jmp	0x10000eb42
10000eafc:	leaq	20348(%rip), %rax ## literal pool for: "ab"
10000eb03:	jmp	0x10000eb42
10000eb05:	leaq	20333(%rip), %rax ## literal pool for: "a+"
10000eb0c:	jmp	0x10000eb42
10000eb0e:	leaq	20344(%rip), %rax ## literal pool for: "a+b"
10000eb15:	jmp	0x10000eb42
10000eb17:	leaq	20324(%rip), %rax ## literal pool for: "rb"
10000eb1e:	jmp	0x10000eb42
10000eb20:	leaq	20300(%rip), %rax ## literal pool for: "r+"
10000eb27:	jmp	0x10000eb42
10000eb29:	leaq	20309(%rip), %rax ## literal pool for: "r+b"
10000eb30:	jmp	0x10000eb42
10000eb32:	leaq	20280(%rip), %rax ## literal pool for: "r"
10000eb39:	jmp	0x10000eb42
10000eb3b:	leaq	20276(%rip), %rax ## literal pool for: "w+"
10000eb42:	movq	%rsi, %rdi
10000eb45:	movq	%rax, %rsi
10000eb48:	callq	0x1000126ea ## symbol stub for: _fopen
10000eb4d:	movq	%r14, %rdi
10000eb50:	movq	%rax, %rsi
10000eb53:	movl	%ebx, %edx
10000eb55:	popq	%rbx
10000eb56:	popq	%r14
10000eb58:	popq	%rbp
10000eb59:	jmp	0x10000ed0a
10000eb5e:	nop
10000eb60:	pushq	$889192447
	.byte 0xff #bad opcode
	.byte 0xff #bad opcode
10000eb67:	pushq	(%rdi,%rdi,8)
	.byte 0xff #bad opcode
10000eb6b:	pushq	(%rdi,%rdi,8)
	.byte 0xff #bad opcode
10000eb6f:	lcalll	*-13303809(%rdi,%rdi,8)
	.byte 0xff #bad opcode
10000eb77:	pushq	(%rdi,%rdi,8)
	.byte 0xff #bad opcode
10000eb7b:	callq	*%rdx
	.byte 0xff #bad opcode
	.byte 0xff #bad opcode
10000eb7f:	jmpq	*889192447(%rbp)
	.byte 0xff #bad opcode
	.byte 0xff #bad opcode
10000eb87:	pushq	(%rdi,%rdi,8)
	.byte 0xff #bad opcode
10000eb8b:	pushq	-1358954497(%rdi)
	.byte 0xff #bad opcode
	.byte 0xff #bad opcode
10000eb93:	pushq	(%rdi,%rdi,8)
	.byte 0xff #bad opcode
10000eb97:	pushq	(%rdi,%rdi,8)
	.byte 0xff #bad opcode
10000eb9b:	jmpq	*%rdx
	.byte 0xff #bad opcode
	.byte 0xff #bad opcode
10000eb9f:	ljmpl	*-1(%rax)
	.byte 0xff #bad opcode
10000eba3:	pushq	(%rdi,%rdi,8)
	.byte 0xff #bad opcode
10000eba7:	pushq	(%rdi,%rdi,8)
	.byte 0xff #bad opcode
10000ebab:	incl	-1660944385(%rax)
	.byte 0xff #bad opcode
	.byte 0xff #bad opcode
10000ebb3:	pushq	(%rdi,%rdi,8)
	.byte 0xff #bad opcode
10000ebb7:	pushq	(%rdi,%rdi,8)
	.byte 0xff #bad opcode
10000ebbb:	incl	%eax
	.byte 0xff #bad opcode
	.byte 0xff #bad opcode
10000ebbf:	jmpq	*889192447(%rbp)
	.byte 0xff #bad opcode
	.byte 0xff #bad opcode
10000ebc7:	pushq	(%rdi,%rdi,8)
	.byte 0xff #bad opcode
10000ebcb:	decl	%ecx
	.byte 0xff #bad opcode
	.byte 0xff #bad opcode
10000ebcf:	ljmpl	*1442840575(%rsi)
10000ebd5:	movq	%rsp, %rbp
10000ebd8:	pushq	%r15
10000ebda:	pushq	%r14
10000ebdc:	pushq	%r12
10000ebde:	pushq	%rbx
10000ebdf:	subq	$16, %rsp
10000ebe3:	movq	%rdi, %rbx
10000ebe6:	movq	25787(%rip), %r12 ## literal pool symbol address: __ZTVNSt3__115basic_streambufIcNS_11char_traitsIcEEEE
10000ebed:	addq	$16, %r12
10000ebf1:	movq	%r12, (%rdi)
10000ebf4:	leaq	8(%rdi), %r14
10000ebf8:	movq	%r14, %rdi
10000ebfb:	callq	0x100012618 ## symbol stub for: __ZNSt3__16localeC1Ev
10000ec00:	xorps	%xmm0, %xmm0
10000ec03:	movups	%xmm0, 48(%rbx)
10000ec07:	movups	%xmm0, 32(%rbx)
10000ec0b:	movups	%xmm0, 16(%rbx)
10000ec0f:	leaq	26066(%rip), %rax
10000ec16:	addq	$16, %rax
10000ec1a:	movq	%rax, (%rbx)
10000ec1d:	leaq	96(%rbx), %rdi
10000ec21:	movups	%xmm0, 64(%rbx)
10000ec25:	movq	$0, 80(%rbx)
10000ec2d:	movl	$300, %esi
10000ec32:	callq	0x10001267e ## symbol stub for: ___bzero
10000ec37:	movl	$32, 396(%rbx)
10000ec41:	movw	$0, 400(%rbx)
10000ec4a:	movb	$0, 402(%rbx)
10000ec51:	leaq	-40(%rbp), %r15
10000ec55:	movq	%r15, %rdi
10000ec58:	movq	%r14, %rsi
10000ec5b:	callq	0x100012612 ## symbol stub for: __ZNSt3__16localeC1ERKS0_
10000ec60:	movq	25593(%rip), %rsi ## literal pool symbol address: __ZNSt3__17codecvtIcc11__mbstate_tE2idE
10000ec67:	movq	%r15, %rdi
10000ec6a:	callq	0x10001252e ## symbol stub for: __ZNKSt3__16locale9has_facetERNS0_2idE
10000ec6f:	movl	%eax, %r15d
10000ec72:	leaq	-40(%rbp), %rdi
10000ec76:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
10000ec7b:	testb	%r15b, %r15b
10000ec7e:	je	0x10000ecc1
10000ec80:	leaq	-40(%rbp), %r15
10000ec84:	movq	%r15, %rdi
10000ec87:	movq	%r14, %rsi
10000ec8a:	callq	0x100012612 ## symbol stub for: __ZNSt3__16localeC1ERKS0_
10000ec8f:	movq	25546(%rip), %rsi ## literal pool symbol address: __ZNSt3__17codecvtIcc11__mbstate_tE2idE
10000ec96:	movq	%r15, %rdi
10000ec99:	callq	0x100012534 ## symbol stub for: __ZNKSt3__16locale9use_facetERNS0_2idE
10000ec9e:	movq	%rax, 128(%rbx)
10000eca5:	leaq	-40(%rbp), %rdi
10000eca9:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
10000ecae:	movq	128(%rbx), %rdi
10000ecb5:	movq	(%rdi), %rax
10000ecb8:	callq	*56(%rax)
10000ecbb:	movb	%al, 402(%rbx)
10000ecc1:	movq	(%rbx), %rax
10000ecc4:	movl	$4096, %edx
10000ecc9:	movq	%rbx, %rdi
10000eccc:	xorl	%esi, %esi
10000ecce:	callq	*24(%rax)
10000ecd1:	addq	$16, %rsp
10000ecd5:	popq	%rbx
10000ecd6:	popq	%r12
10000ecd8:	popq	%r14
10000ecda:	popq	%r15
10000ecdc:	popq	%rbp
10000ecdd:	retq
10000ecde:	movq	%rax, %r15
10000ece1:	leaq	-40(%rbp), %rdi
10000ece5:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
10000ecea:	jmp	0x10000ecef
10000ecec:	movq	%rax, %r15
10000ecef:	movq	%r12, (%rbx)
10000ecf2:	movq	%r14, %rdi
10000ecf5:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
10000ecfa:	movq	%r15, %rdi
10000ecfd:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000ed02:	movq	%rax, %rdi
10000ed05:	callq	0x100001625
10000ed0a:	pushq	%rbp
10000ed0b:	movq	%rsp, %rbp
10000ed0e:	pushq	%r14
10000ed10:	pushq	%rbx
10000ed11:	movq	%rsi, 120(%rdi)
10000ed15:	testq	%rsi, %rsi
10000ed18:	je	0x10000ed78
10000ed1a:	movl	%edx, %r14d
10000ed1d:	movq	%rdi, %rbx
10000ed20:	movl	%edx, 392(%rdi)
10000ed26:	cmpl	$34, 396(%rdi)
10000ed2d:	jne	0x10000ed43
10000ed2f:	movq	%rsi, %rdi
10000ed32:	xorl	%esi, %esi
10000ed34:	callq	0x100012774 ## symbol stub for: _setbuf
10000ed39:	movl	$0, 396(%rbx)
10000ed43:	testb	$2, %r14b
10000ed47:	je	0x10000ed7a
10000ed49:	movl	$0, 396(%rbx)
10000ed53:	movq	120(%rbx), %rdi
10000ed57:	xorl	%esi, %esi
10000ed59:	movl	$2, %edx
10000ed5e:	callq	0x100012702 ## symbol stub for: _fseek
10000ed63:	testl	%eax, %eax
10000ed65:	je	0x10000ed7a
10000ed67:	movq	120(%rbx), %rdi
10000ed6b:	callq	0x1000126d8 ## symbol stub for: _fclose
10000ed70:	movq	$0, 120(%rbx)
10000ed78:	xorl	%ebx, %ebx
10000ed7a:	movq	%rbx, %rax
10000ed7d:	popq	%rbx
10000ed7e:	popq	%r14
10000ed80:	popq	%rbp
10000ed81:	retq
10000ed82:	pushq	%rbp
10000ed83:	movq	%rsp, %rbp
10000ed86:	pushq	%r15
10000ed88:	pushq	%r14
10000ed8a:	pushq	%r13
10000ed8c:	pushq	%r12
10000ed8e:	pushq	%rbx
10000ed8f:	subq	$40, %rsp
10000ed93:	movq	%rdx, %r14
10000ed96:	movq	%rsi, %r15
10000ed99:	movq	%rdi, %rbx
10000ed9c:	leaq	-80(%rbp), %rdi
10000eda0:	movq	%rbx, %rsi
10000eda3:	callq	0x1000125b2 ## symbol stub for: __ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE6sentryC1ERS3_
10000eda8:	cmpb	$1, -80(%rbp)
10000edac:	jne	0x10000ee60
10000edb2:	movq	(%rbx), %rax
10000edb5:	movq	-24(%rax), %rax
10000edb9:	leaq	(%rbx,%rax), %r12
10000edbd:	movq	40(%rbx,%rax), %rdi
10000edc2:	movl	8(%rbx,%rax), %r13d
10000edc7:	movl	144(%rbx,%rax), %eax
10000edce:	cmpl	$-1, %eax
10000edd1:	jne	0x10000ee1d
10000edd3:	movq	%rdi, -64(%rbp)
10000edd7:	leaq	-56(%rbp), %rdi
10000eddb:	movq	%r12, %rsi
10000edde:	callq	0x10001253a ## symbol stub for: __ZNKSt3__18ios_base6getlocEv
10000ede3:	movq	25190(%rip), %rsi ## literal pool symbol address: __ZNSt3__15ctypeIcE2idE
10000edea:	leaq	-56(%rbp), %rdi
10000edee:	callq	0x100012534 ## symbol stub for: __ZNKSt3__16locale9use_facetERNS0_2idE
10000edf3:	movq	(%rax), %rcx
10000edf6:	movq	%rax, %rdi
10000edf9:	movl	$32, %esi
10000edfe:	callq	*56(%rcx)
10000ee01:	movb	%al, -41(%rbp)
10000ee04:	leaq	-56(%rbp), %rdi
10000ee08:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
10000ee0d:	movsbl	-41(%rbp), %eax
10000ee11:	movl	%eax, 144(%r12)
10000ee19:	movq	-64(%rbp), %rdi
10000ee1d:	andl	$176, %r13d
10000ee24:	addq	%r15, %r14
10000ee27:	cmpl	$32, %r13d
10000ee2b:	movq	%r15, %rdx
10000ee2e:	cmoveq	%r14, %rdx
10000ee32:	movsbl	%al, %r9d
10000ee36:	movq	%r15, %rsi
10000ee39:	movq	%r14, %rcx
10000ee3c:	movq	%r12, %r8
10000ee3f:	callq	0x10000eed2
10000ee44:	testq	%rax, %rax
10000ee47:	jne	0x10000ee60
10000ee49:	movq	(%rbx), %rax
10000ee4c:	movq	-24(%rax), %rax
10000ee50:	leaq	(%rbx,%rax), %rdi
10000ee54:	movl	32(%rbx,%rax), %esi
10000ee58:	orl	$5, %esi
10000ee5b:	callq	0x100012642 ## symbol stub for: __ZNSt3__18ios_base5clearEj
10000ee60:	leaq	-80(%rbp), %rdi
10000ee64:	callq	0x1000125b8 ## symbol stub for: __ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE6sentryD1Ev
10000ee69:	movq	%rbx, %rax
10000ee6c:	addq	$40, %rsp
10000ee70:	popq	%rbx
10000ee71:	popq	%r12
10000ee73:	popq	%r13
10000ee75:	popq	%r14
10000ee77:	popq	%r15
10000ee79:	popq	%rbp
10000ee7a:	retq
10000ee7b:	jmp	0x10000ee8b
10000ee7d:	movq	%rax, %r14
10000ee80:	leaq	-56(%rbp), %rdi
10000ee84:	callq	0x10001261e ## symbol stub for: __ZNSt3__16localeD1Ev
10000ee89:	jmp	0x10000ee8e
10000ee8b:	movq	%rax, %r14
10000ee8e:	leaq	-80(%rbp), %rdi
10000ee92:	callq	0x1000125b8 ## symbol stub for: __ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE6sentryD1Ev
10000ee97:	jmp	0x10000ee9c
10000ee99:	movq	%rax, %r14
10000ee9c:	movq	%r14, %rdi
10000ee9f:	callq	0x100012690 ## symbol stub for: ___cxa_begin_catch
10000eea4:	movq	(%rbx), %rax
10000eea7:	movq	-24(%rax), %rdi
10000eeab:	addq	%rbx, %rdi
10000eeae:	callq	0x100012636 ## symbol stub for: __ZNSt3__18ios_base33__set_badbit_and_consider_rethrowEv
10000eeb3:	callq	0x100012696 ## symbol stub for: ___cxa_end_catch
10000eeb8:	jmp	0x10000ee69
10000eeba:	movq	%rax, %rbx
10000eebd:	callq	0x100012696 ## symbol stub for: ___cxa_end_catch
10000eec2:	movq	%rbx, %rdi
10000eec5:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000eeca:	movq	%rax, %rdi
10000eecd:	callq	0x100001625
10000eed2:	pushq	%rbp
10000eed3:	movq	%rsp, %rbp
10000eed6:	pushq	%r15
10000eed8:	pushq	%r14
10000eeda:	pushq	%r13
10000eedc:	pushq	%r12
10000eede:	pushq	%rbx
10000eedf:	subq	$40, %rsp
10000eee3:	testq	%rdi, %rdi
10000eee6:	je	0x10000efaf
10000eeec:	movq	%rcx, %r15
10000eeef:	movq	%rdi, %rbx
10000eef2:	movq	%rcx, %rax
10000eef5:	subq	%rsi, %rax
10000eef8:	movq	%r8, -72(%rbp)
10000eefc:	movq	24(%r8), %rcx
10000ef00:	xorl	%r13d, %r13d
10000ef03:	subq	%rax, %rcx
10000ef06:	cmovgq	%rcx, %r13
10000ef0a:	movq	%rdx, -80(%rbp)
10000ef0e:	movq	%rdx, %r12
10000ef11:	subq	%rsi, %r12
10000ef14:	testq	%r12, %r12
10000ef17:	jle	0x10000ef36
10000ef19:	movq	(%rbx), %rax
10000ef1c:	movq	%rbx, %rdi
10000ef1f:	movq	%r12, %rdx
10000ef22:	movq	%r15, %r14
10000ef25:	movl	%r9d, %r15d
10000ef28:	callq	*96(%rax)
10000ef2b:	movl	%r15d, %r9d
10000ef2e:	movq	%r14, %r15
10000ef31:	cmpq	%r12, %rax
10000ef34:	jne	0x10000efaf
10000ef36:	testq	%r13, %r13
10000ef39:	movq	-80(%rbp), %r12
10000ef3d:	jle	0x10000ef85
10000ef3f:	movsbl	%r9b, %edx
10000ef43:	leaq	-64(%rbp), %r14
10000ef47:	movq	%r14, %rdi
10000ef4a:	movq	%r13, %rsi
10000ef4d:	callq	0x100006af4
10000ef52:	testb	$1, (%r14)
10000ef56:	je	0x10000ef5e
10000ef58:	movq	-48(%rbp), %rsi
10000ef5c:	jmp	0x10000ef62
10000ef5e:	leaq	-63(%rbp), %rsi
10000ef62:	movq	(%rbx), %rax
10000ef65:	movq	%rbx, %rdi
10000ef68:	movq	%r13, %rdx
10000ef6b:	callq	*96(%rax)
10000ef6e:	movq	%rax, %r14
10000ef71:	testb	$1, -64(%rbp)
10000ef75:	je	0x10000ef80
10000ef77:	movq	-48(%rbp), %rdi
10000ef7b:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000ef80:	cmpq	%r13, %r14
10000ef83:	jne	0x10000efaf
10000ef85:	subq	%r12, %r15
10000ef88:	testq	%r15, %r15
10000ef8b:	jle	0x10000efa1
10000ef8d:	movq	(%rbx), %rax
10000ef90:	movq	%rbx, %rdi
10000ef93:	movq	%r12, %rsi
10000ef96:	movq	%r15, %rdx
10000ef99:	callq	*96(%rax)
10000ef9c:	cmpq	%r15, %rax
10000ef9f:	jne	0x10000efaf
10000efa1:	movq	-72(%rbp), %rax
10000efa5:	movq	$0, 24(%rax)
10000efad:	jmp	0x10000efb1
10000efaf:	xorl	%ebx, %ebx
10000efb1:	movq	%rbx, %rax
10000efb4:	addq	$40, %rsp
10000efb8:	popq	%rbx
10000efb9:	popq	%r12
10000efbb:	popq	%r13
10000efbd:	popq	%r14
10000efbf:	popq	%r15
10000efc1:	popq	%rbp
10000efc2:	retq
10000efc3:	movq	%rax, %rbx
10000efc6:	testb	$1, -64(%rbp)
10000efca:	je	0x10000efd5
10000efcc:	movq	-48(%rbp), %rdi
10000efd0:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000efd5:	movq	%rbx, %rdi
10000efd8:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000efdd:	nop
10000efde:	pushq	%rbp
10000efdf:	movq	%rsp, %rbp
10000efe2:	pushq	%r15
10000efe4:	pushq	%r14
10000efe6:	pushq	%r13
10000efe8:	pushq	%r12
10000efea:	pushq	%rbx
10000efeb:	subq	$24, %rsp
10000efef:	movq	%rdi, %rbx
10000eff2:	movq	%rsi, -64(%rbp)
10000eff6:	callq	0x10000f10e
10000effb:	movq	%rbx, -48(%rbp)
10000efff:	movq	8(%rbx), %rbx
10000f003:	testq	%rbx, %rbx
10000f006:	je	0x10000f0f8
10000f00c:	movq	%rax, %r15
10000f00f:	movq	%rbx, %rax
10000f012:	shrq	%rax
10000f015:	movabsq	$6148914691236517205, %rcx
10000f01f:	andq	%rax, %rcx
10000f022:	movq	%rbx, %rax
10000f025:	subq	%rcx, %rax
10000f028:	movabsq	$3689348814741910323, %rcx
10000f032:	movq	%rax, %rdx
10000f035:	andq	%rcx, %rdx
10000f038:	shrq	$2, %rax
10000f03c:	andq	%rcx, %rax
10000f03f:	addq	%rdx, %rax
10000f042:	movq	%rax, %rcx
10000f045:	shrq	$4, %rcx
10000f049:	addq	%rax, %rcx
10000f04c:	movabsq	$1085102592571150095, %rax
10000f056:	andq	%rcx, %rax
10000f059:	movabsq	$72340172838076673, %r14
10000f063:	imulq	%rax, %r14
10000f067:	shrq	$56, %r14
10000f06b:	cmpq	$1, %r14
10000f06f:	ja	0x10000f07a
10000f071:	leaq	-1(%rbx), %r13
10000f075:	andq	%r15, %r13
10000f078:	jmp	0x10000f08f
10000f07a:	cmpq	%rbx, %r15
10000f07d:	jae	0x10000f084
10000f07f:	movq	%r15, %r13
10000f082:	jmp	0x10000f08f
10000f084:	movq	%r15, %rax
10000f087:	xorl	%edx, %edx
10000f089:	divq	%rbx
10000f08c:	movq	%rdx, %r13
10000f08f:	movq	-48(%rbp), %rax
10000f093:	movq	(%rax), %rax
10000f096:	movq	(%rax,%r13,8), %rax
10000f09a:	testq	%rax, %rax
10000f09d:	je	0x10000f0f8
10000f09f:	movq	(%rax), %r12
10000f0a2:	testq	%r12, %r12
10000f0a5:	je	0x10000f0f8
10000f0a7:	leaq	-1(%rbx), %rax
10000f0ab:	movq	%rax, -56(%rbp)
10000f0af:	movq	8(%r12), %rax
10000f0b4:	cmpq	%rax, %r15
10000f0b7:	jne	0x10000f0d1
10000f0b9:	leaq	16(%r12), %rsi
10000f0be:	movq	-48(%rbp), %rdi
10000f0c2:	movq	-64(%rbp), %rdx
10000f0c6:	callq	0x10000f616
10000f0cb:	testb	%al, %al
10000f0cd:	je	0x10000f0ef
10000f0cf:	jmp	0x10000f0fb
10000f0d1:	cmpl	$1, %r14d
10000f0d5:	ja	0x10000f0dd
10000f0d7:	andq	-56(%rbp), %rax
10000f0db:	jmp	0x10000f0ea
10000f0dd:	cmpq	%rbx, %rax
10000f0e0:	jb	0x10000f0ea
10000f0e2:	xorl	%edx, %edx
10000f0e4:	divq	%rbx
10000f0e7:	movq	%rdx, %rax
10000f0ea:	cmpq	%r13, %rax
10000f0ed:	jne	0x10000f0f8
10000f0ef:	movq	(%r12), %r12
10000f0f3:	testq	%r12, %r12
10000f0f6:	jne	0x10000f0af
10000f0f8:	xorl	%r12d, %r12d
10000f0fb:	movq	%r12, %rax
10000f0fe:	addq	$24, %rsp
10000f102:	popq	%rbx
10000f103:	popq	%r12
10000f105:	popq	%r13
10000f107:	popq	%r14
10000f109:	popq	%r15
10000f10b:	popq	%rbp
10000f10c:	retq
10000f10d:	nop
10000f10e:	pushq	%rbp
10000f10f:	movq	%rsp, %rbp
10000f112:	subq	$16, %rsp
10000f116:	movzbl	(%rsi), %edx
10000f119:	testb	$1, %dl
10000f11c:	je	0x10000f128
10000f11e:	movq	8(%rsi), %rdx
10000f122:	movq	16(%rsi), %rsi
10000f126:	jmp	0x10000f12d
10000f128:	incq	%rsi
10000f12b:	shrl	%edx
10000f12d:	leaq	-1(%rbp), %rdi
10000f131:	callq	0x10000f144
10000f136:	addq	$16, %rsp
10000f13a:	popq	%rbp
10000f13b:	retq
10000f13c:	movq	%rax, %rdi
10000f13f:	callq	0x100001625
10000f144:	movq	%rdx, %rax
10000f147:	cmpq	$32, %rdx
10000f14b:	ja	0x10000f162
10000f14d:	movq	%rsi, %rdi
10000f150:	movq	%rax, %rsi
10000f153:	cmpq	$16, %rax
10000f157:	jbe	0x10000f3ca
10000f15d:	jmp	0x10000f4aa
10000f162:	cmpq	$64, %rax
10000f166:	ja	0x10000f173
10000f168:	movq	%rsi, %rdi
10000f16b:	movq	%rax, %rsi
10000f16e:	jmp	0x10000f53e
10000f173:	pushq	%rbp
10000f174:	movq	%rsp, %rbp
10000f177:	pushq	%r15
10000f179:	pushq	%r14
10000f17b:	pushq	%r13
10000f17d:	pushq	%r12
10000f17f:	pushq	%rbx
10000f180:	movabsq	$-5435081209227447693, %r15
10000f18a:	movabsq	$-7070675565921424023, %rdi
10000f194:	movq	%rax, %r12
10000f197:	movq	-40(%rsi,%rax), %rax
10000f19c:	movq	-16(%rsi,%r12), %rcx
10000f1a1:	movq	-56(%rsi,%r12), %r13
10000f1a6:	movq	-48(%rsi,%r12), %r9
10000f1ab:	leaq	(%rcx,%r13), %r8
10000f1af:	leaq	(%r9,%r12), %r11
10000f1b3:	movq	-24(%rsi,%r12), %r10
10000f1b8:	xorq	%r10, %r11
10000f1bb:	imulq	%rdi, %r11
10000f1bf:	movq	%r10, %rdx
10000f1c2:	xorq	%r11, %rdx
10000f1c5:	shrq	$47, %r11
10000f1c9:	xorq	%rdx, %r11
10000f1cc:	imulq	%rdi, %r11
10000f1d0:	movq	%r11, %rbx
10000f1d3:	shrq	$47, %rbx
10000f1d7:	xorq	%r11, %rbx
10000f1da:	imulq	%rdi, %rbx
10000f1de:	movq	-64(%rsi,%r12), %r11
10000f1e3:	addq	%r12, %r11
10000f1e6:	leaq	(%rax,%r11), %rdx
10000f1ea:	addq	%rbx, %rdx
10000f1ed:	rolq	$43, %rdx
10000f1f1:	addq	%r9, %r13
10000f1f4:	addq	%r11, %r13
10000f1f7:	movq	%r13, %r9
10000f1fa:	rolq	$20, %r9
10000f1fe:	addq	%r11, %r9
10000f201:	addq	%rdx, %r9
10000f204:	movq	-32(%rsi,%r12), %r11
10000f209:	addq	%r8, %r11
10000f20c:	movq	-8(%rsi,%r12), %rdx
10000f211:	addq	%r15, %r11
10000f214:	addq	%rcx, %r10
10000f217:	addq	%r11, %r10
10000f21a:	movq	%r10, %r14
10000f21d:	addq	%rdx, %r10
10000f220:	leaq	(%rax,%rdx), %rcx
10000f224:	rolq	$20, %r14
10000f228:	addq	%r11, %rcx
10000f22b:	addq	%r11, %r14
10000f22e:	rolq	$43, %rcx
10000f232:	addq	%rax, %r13
10000f235:	imulq	%r15, %rax
10000f239:	addq	(%rsi), %rax
10000f23c:	addq	%rcx, %r14
10000f23f:	decq	%r12
10000f242:	andq	$-64, %r12
10000f246:	movq	%r12, -48(%rbp)
10000f24a:	xorl	%r15d, %r15d
10000f24d:	addq	%r13, %rax
10000f250:	addq	%r8, %rax
10000f253:	movq	8(%rsi,%r15), %r11
10000f258:	movq	16(%rsi,%r15), %r12
10000f25d:	addq	%r11, %rax
10000f260:	rolq	$27, %rax
10000f264:	addq	%r9, %r8
10000f267:	movq	48(%rsi,%r15), %rcx
10000f26c:	movq	%rcx, -56(%rbp)
10000f270:	addq	%rcx, %r8
10000f273:	rolq	$22, %r8
10000f277:	movabsq	$-5435081209227447693, %rcx
10000f281:	imulq	%rcx, %rax
10000f285:	movq	%r8, %rdx
10000f288:	imulq	%rcx, %rdx
10000f28c:	movq	%rax, %rdi
10000f28f:	xorq	%r14, %rdi
10000f292:	movq	40(%rsi,%r15), %rcx
10000f297:	addq	%rcx, %r13
10000f29a:	movq	%r13, %r8
10000f29d:	addq	%rdx, %r8
10000f2a0:	addq	%r10, %rbx
10000f2a3:	rolq	$31, %rbx
10000f2a7:	movq	%rbx, %rax
10000f2aa:	movabsq	$-5435081209227447693, %rdx
10000f2b4:	imulq	%rdx, %rax
10000f2b8:	imulq	%rdx, %r9
10000f2bc:	movq	%rdi, %rbx
10000f2bf:	movq	24(%rsi,%r15), %rdx
10000f2c4:	addq	(%rsi,%r15), %r9
10000f2c8:	addq	%r9, %r10
10000f2cb:	addq	%rdx, %r10
10000f2ce:	addq	%r12, %r11
10000f2d1:	addq	%r9, %r11
10000f2d4:	movq	%r11, %r13
10000f2d7:	rolq	$20, %r11
10000f2db:	addq	%rdx, %r13
10000f2de:	addq	%r11, %r9
10000f2e1:	addq	%rax, %r14
10000f2e4:	addq	%r8, %r12
10000f2e7:	addq	32(%rsi,%r15), %r14
10000f2ec:	movq	56(%rsi,%r15), %rdx
10000f2f1:	addq	%r14, %r12
10000f2f4:	addq	%rdx, %r12
10000f2f7:	addq	%rdi, %r10
10000f2fa:	rolq	$43, %r10
10000f2fe:	rolq	$43, %r12
10000f302:	addq	%r10, %r9
10000f305:	addq	-56(%rbp), %rcx
10000f309:	addq	%r14, %rcx
10000f30c:	movq	%rcx, %r10
10000f30f:	addq	%rdx, %r10
10000f312:	rolq	$20, %rcx
10000f316:	addq	%rcx, %r14
10000f319:	addq	%r12, %r14
10000f31c:	addq	$64, %r15
10000f320:	cmpq	%r15, -48(%rbp)
10000f324:	jne	0x10000f24d
10000f32a:	xorq	%r10, %r13
10000f32d:	movabsq	$-7070675565921424023, %rsi
10000f337:	imulq	%rsi, %r13
10000f33b:	xorq	%r13, %r10
10000f33e:	shrq	$47, %r13
10000f342:	xorq	%r10, %r13
10000f345:	imulq	%rsi, %r13
10000f349:	movq	%r13, %rdx
10000f34c:	shrq	$47, %rdx
10000f350:	xorq	%r13, %rdx
10000f353:	imulq	%rsi, %rdx
10000f357:	movq	%r8, %rcx
10000f35a:	shrq	$47, %rcx
10000f35e:	xorq	%r8, %rcx
10000f361:	movabsq	$-5435081209227447693, %rdi
10000f36b:	imulq	%rdi, %rcx
10000f36f:	addq	%rbx, %rcx
10000f372:	addq	%rdx, %rcx
10000f375:	xorq	%r14, %r9
10000f378:	imulq	%rsi, %r9
10000f37c:	xorq	%r9, %r14
10000f37f:	shrq	$47, %r9
10000f383:	xorq	%r14, %r9
10000f386:	imulq	%rsi, %r9
10000f38a:	movq	%r9, %rdx
10000f38d:	shrq	$47, %rdx
10000f391:	xorq	%r9, %rdx
10000f394:	imulq	%rsi, %rdx
10000f398:	addq	%rax, %rdx
10000f39b:	xorq	%rdx, %rcx
10000f39e:	imulq	%rsi, %rcx
10000f3a2:	xorq	%rcx, %rdx
10000f3a5:	shrq	$47, %rcx
10000f3a9:	xorq	%rdx, %rcx
10000f3ac:	imulq	%rsi, %rcx
10000f3b0:	movq	%rcx, %rax
10000f3b3:	shrq	$47, %rax
10000f3b7:	xorq	%rcx, %rax
10000f3ba:	imulq	%rsi, %rax
10000f3be:	popq	%rbx
10000f3bf:	popq	%r12
10000f3c1:	popq	%r13
10000f3c3:	popq	%r14
10000f3c5:	popq	%r15
10000f3c7:	popq	%rbp
10000f3c8:	retq
10000f3c9:	nop
10000f3ca:	pushq	%rbp
10000f3cb:	movq	%rsp, %rbp
10000f3ce:	cmpq	$9, %rsi
10000f3d2:	jb	0x10000f41a
10000f3d4:	movq	-8(%rdi,%rsi), %rdx
10000f3d9:	leaq	(%rdx,%rsi), %rax
10000f3dd:	movl	%esi, %ecx
10000f3df:	rorq	%cl, %rax
10000f3e2:	movq	(%rdi), %rcx
10000f3e5:	xorq	%rax, %rcx
10000f3e8:	movabsq	$-7070675565921424023, %rsi
10000f3f2:	imulq	%rsi, %rcx
10000f3f6:	xorq	%rcx, %rax
10000f3f9:	shrq	$47, %rcx
10000f3fd:	xorq	%rax, %rcx
10000f400:	imulq	%rsi, %rcx
10000f404:	movq	%rcx, %rax
10000f407:	shrq	$47, %rax
10000f40b:	xorq	%rcx, %rax
10000f40e:	imulq	%rsi, %rax
10000f412:	xorq	%rdx, %rax
10000f415:	jmp	0x10000f4a7
10000f41a:	cmpq	$4, %rsi
10000f41e:	jb	0x10000f457
10000f420:	movl	(%rdi), %ecx
10000f422:	movl	-4(%rdi,%rsi), %eax
10000f426:	shll	$3, %ecx
10000f429:	addq	%rsi, %rcx
10000f42c:	xorq	%rax, %rcx
10000f42f:	movabsq	$-7070675565921424023, %rdx
10000f439:	imulq	%rdx, %rcx
10000f43d:	xorq	%rcx, %rax
10000f440:	shrq	$47, %rcx
10000f444:	xorq	%rax, %rcx
10000f447:	imulq	%rdx, %rcx
10000f44b:	movq	%rcx, %rax
10000f44e:	shrq	$47, %rax
10000f452:	xorq	%rcx, %rax
10000f455:	jmp	0x10000f4a3
10000f457:	movabsq	$-7286425919675154353, %rax
10000f461:	testq	%rsi, %rsi
10000f464:	je	0x10000f4a7
10000f466:	movzbl	(%rdi), %ecx
10000f469:	movq	%rsi, %rdx
10000f46c:	shrq	%rdx
10000f46f:	movzbl	(%rdi,%rdx), %edx
10000f473:	movzbl	-1(%rdi,%rsi), %edi
10000f478:	shll	$8, %edx
10000f47b:	orq	%rcx, %rdx
10000f47e:	shll	$2, %edi
10000f481:	orq	%rsi, %rdi
10000f484:	imulq	%rax, %rdx
10000f488:	movabsq	$-3942382747735136937, %rcx
10000f492:	imulq	%rdi, %rcx
10000f496:	xorq	%rdx, %rcx
10000f499:	movq	%rcx, %rdx
10000f49c:	shrq	$47, %rdx
10000f4a0:	xorq	%rcx, %rdx
10000f4a3:	imulq	%rdx, %rax
10000f4a7:	popq	%rbp
10000f4a8:	retq
10000f4a9:	nop
10000f4aa:	pushq	%rbp
10000f4ab:	movq	%rsp, %rbp
10000f4ae:	movabsq	$-5435081209227447693, %rax
10000f4b8:	imulq	(%rdi), %rax
10000f4bc:	movabsq	$-7286425919675154353, %rcx
10000f4c6:	imulq	-8(%rdi,%rsi), %rcx
10000f4cc:	movq	8(%rdi), %rdx
10000f4d0:	movabsq	$-4348849565147123417, %r8
10000f4da:	imulq	-16(%rdi,%rsi), %r8
10000f4e0:	movq	%rax, %rdi
10000f4e3:	subq	%rdx, %rdi
10000f4e6:	rolq	$21, %rdi
10000f4ea:	movabsq	$-3942382747735136937, %r9
10000f4f4:	xorq	%rdx, %r9
10000f4f7:	rolq	$44, %r9
10000f4fb:	addq	%rsi, %rax
10000f4fe:	addq	%r9, %rax
10000f501:	subq	%rcx, %rax
10000f504:	rolq	$34, %rcx
10000f508:	addq	%r8, %rcx
10000f50b:	addq	%rdi, %rcx
10000f50e:	xorq	%rax, %rcx
10000f511:	movabsq	$-7070675565921424023, %rdx
10000f51b:	imulq	%rdx, %rcx
10000f51f:	xorq	%rcx, %rax
10000f522:	shrq	$47, %rcx
10000f526:	xorq	%rax, %rcx
10000f529:	imulq	%rdx, %rcx
10000f52d:	movq	%rcx, %rax
10000f530:	shrq	$47, %rax
10000f534:	xorq	%rcx, %rax
10000f537:	imulq	%rdx, %rax
10000f53b:	popq	%rbp
10000f53c:	retq
10000f53d:	nop
10000f53e:	pushq	%rbp
10000f53f:	movq	%rsp, %rbp
10000f542:	pushq	%r15
10000f544:	pushq	%r14
10000f546:	pushq	%r12
10000f548:	pushq	%rbx
10000f549:	movq	16(%rdi), %rdx
10000f54d:	movq	24(%rdi), %r8
10000f551:	movq	-16(%rdi,%rsi), %r11
10000f556:	leaq	(%r11,%rsi), %rcx
10000f55a:	movabsq	$-4348849565147123417, %rax
10000f564:	imulq	%rax, %rcx
10000f568:	addq	(%rdi), %rcx
10000f56b:	leaq	(%rcx,%r8), %r14
10000f56f:	movq	%rcx, %r15
10000f572:	addq	8(%rdi), %rcx
10000f576:	movq	%rcx, %r9
10000f579:	addq	%rdx, %rcx
10000f57c:	addq	-32(%rdi,%rsi), %rdx
10000f581:	movq	-8(%rdi,%rsi), %r10
10000f586:	addq	%r8, %r10
10000f589:	leaq	(%r10,%rdx), %r12
10000f58d:	movq	%rdx, %rbx
10000f590:	addq	-24(%rdi,%rsi), %rdx
10000f595:	rolq	$12, %r14
10000f599:	rolq	$27, %r15
10000f59d:	rolq	$57, %r9
10000f5a1:	addq	%r15, %r9
10000f5a4:	rolq	$12, %r12
10000f5a8:	rolq	$27, %rbx
10000f5ac:	addq	%r14, %r9
10000f5af:	movq	%rdx, %rsi
10000f5b2:	rolq	$57, %rsi
10000f5b6:	addq	%r11, %rdx
10000f5b9:	addq	%rdx, %r10
10000f5bc:	rolq	$33, %rdx
10000f5c0:	addq	%r8, %rbx
10000f5c3:	addq	%rsi, %rbx
10000f5c6:	addq	%r12, %rbx
10000f5c9:	addq	%rdx, %rbx
10000f5cc:	addq	%rcx, %rbx
10000f5cf:	rolq	$33, %rcx
10000f5d3:	addq	%r9, %rcx
10000f5d6:	movabsq	$-7286425919675154353, %rdx
10000f5e0:	imulq	%rdx, %rbx
10000f5e4:	addq	%rcx, %r10
10000f5e7:	imulq	%rax, %r10
10000f5eb:	addq	%rbx, %r10
10000f5ee:	movq	%r10, %rsi
10000f5f1:	shrq	$47, %rsi
10000f5f5:	xorq	%r10, %rsi
10000f5f8:	imulq	%rax, %rsi
10000f5fc:	addq	%rcx, %rsi
10000f5ff:	movq	%rsi, %rax
10000f602:	shrq	$47, %rax
10000f606:	xorq	%rsi, %rax
10000f609:	imulq	%rdx, %rax
10000f60d:	popq	%rbx
10000f60e:	popq	%r12
10000f610:	popq	%r14
10000f612:	popq	%r15
10000f614:	popq	%rbp
10000f615:	retq
10000f616:	movzbl	(%rsi), %ecx
10000f619:	testb	$1, %cl
10000f61c:	je	0x10000f624
10000f61e:	movq	8(%rsi), %rax
10000f622:	jmp	0x10000f628
10000f624:	movl	%ecx, %eax
10000f626:	shrl	%eax
10000f628:	movzbl	(%rdx), %edi
10000f62b:	testb	$1, %dil
10000f62f:	je	0x10000f637
10000f631:	movq	8(%rdx), %r8
10000f635:	jmp	0x10000f63d
10000f637:	movl	%edi, %r8d
10000f63a:	shrl	%r8d
10000f63d:	cmpq	%r8, %rax
10000f640:	jne	0x10000f64d
10000f642:	testb	$1, %cl
10000f645:	je	0x10000f650
10000f647:	movq	16(%rsi), %rsi
10000f64b:	jmp	0x10000f653
10000f64d:	xorl	%eax, %eax
10000f64f:	retq
10000f650:	incq	%rsi
10000f653:	testb	$1, %dil
10000f657:	je	0x10000f65f
10000f659:	movq	16(%rdx), %rdx
10000f65d:	jmp	0x10000f662
10000f65f:	incq	%rdx
10000f662:	pushq	%rbp
10000f663:	movq	%rsp, %rbp
10000f666:	movq	%rsi, %rdi
10000f669:	movq	%rdx, %rsi
10000f66c:	movq	%rax, %rdx
10000f66f:	callq	0x100012738 ## symbol stub for: _memcmp
10000f674:	testl	%eax, %eax
10000f676:	sete	%al
10000f679:	popq	%rbp
10000f67a:	retq
10000f67b:	nop
10000f67c:	pushq	%rbp
10000f67d:	movq	%rsp, %rbp
10000f680:	pushq	%r15
10000f682:	pushq	%r14
10000f684:	pushq	%r13
10000f686:	pushq	%r12
10000f688:	pushq	%rbx
10000f689:	subq	$72, %rsp
10000f68d:	movq	%rcx, %r13
10000f690:	movq	%rdx, %r15
10000f693:	movq	%rdi, %rbx
10000f696:	movq	%rsi, -80(%rbp)
10000f69a:	callq	0x10000f10e
10000f69f:	movq	%rax, %r14
10000f6a2:	movq	8(%rbx), %r12
10000f6a6:	testq	%r12, %r12
10000f6a9:	je	0x10000f71b
10000f6ab:	movq	%r15, -48(%rbp)
10000f6af:	movq	%r12, %rax
10000f6b2:	shrq	%rax
10000f6b5:	movabsq	$6148914691236517205, %rcx
10000f6bf:	andq	%rax, %rcx
10000f6c2:	movq	%r12, %rax
10000f6c5:	subq	%rcx, %rax
10000f6c8:	movabsq	$3689348814741910323, %rcx
10000f6d2:	movq	%rax, %rdx
10000f6d5:	andq	%rcx, %rdx
10000f6d8:	shrq	$2, %rax
10000f6dc:	andq	%rcx, %rax
10000f6df:	addq	%rdx, %rax
10000f6e2:	movq	%rax, %rcx
10000f6e5:	shrq	$4, %rcx
10000f6e9:	addq	%rax, %rcx
10000f6ec:	movabsq	$1085102592571150095, %rax
10000f6f6:	andq	%rcx, %rax
10000f6f9:	movabsq	$72340172838076673, %r15
10000f703:	imulq	%rax, %r15
10000f707:	shrq	$56, %r15
10000f70b:	cmpq	$1, %r15
10000f70f:	ja	0x10000f720
10000f711:	leaq	-1(%r12), %rcx
10000f716:	andq	%r14, %rcx
10000f719:	jmp	0x10000f733
10000f71b:	jmp	0x10000f7ad
10000f720:	movq	%r14, %rcx
10000f723:	cmpq	%r12, %r14
10000f726:	jb	0x10000f733
10000f728:	movq	%r14, %rax
10000f72b:	xorl	%edx, %edx
10000f72d:	divq	%r12
10000f730:	movq	%rdx, %rcx
10000f733:	movq	(%rbx), %rax
10000f736:	movq	(%rax,%rcx,8), %rax
10000f73a:	testq	%rax, %rax
10000f73d:	movq	%rcx, -64(%rbp)
10000f741:	je	0x10000f7a9
10000f743:	movq	%r13, -56(%rbp)
10000f747:	movq	(%rax), %r13
10000f74a:	testq	%r13, %r13
10000f74d:	je	0x10000f7a5
10000f74f:	leaq	-1(%r12), %rax
10000f754:	movq	%rax, -72(%rbp)
10000f758:	movq	8(%r13), %rax
10000f75c:	cmpq	%r14, %rax
10000f75f:	jne	0x10000f77e
10000f761:	leaq	16(%r13), %rsi
10000f765:	movq	%rbx, %rdi
10000f768:	movq	-80(%rbp), %rdx
10000f76c:	callq	0x10000f616
10000f771:	movq	-64(%rbp), %rcx
10000f775:	testb	%al, %al
10000f777:	je	0x10000f79c
10000f779:	jmp	0x10000f921
10000f77e:	cmpl	$1, %r15d
10000f782:	ja	0x10000f78a
10000f784:	andq	-72(%rbp), %rax
10000f788:	jmp	0x10000f797
10000f78a:	cmpq	%r12, %rax
10000f78d:	jb	0x10000f797
10000f78f:	xorl	%edx, %edx
10000f791:	divq	%r12
10000f794:	movq	%rdx, %rax
10000f797:	cmpq	%rcx, %rax
10000f79a:	jne	0x10000f7a5
10000f79c:	movq	(%r13), %r13
10000f7a0:	testq	%r13, %r13
10000f7a3:	jne	0x10000f758
10000f7a5:	movq	-56(%rbp), %r13
10000f7a9:	movq	-48(%rbp), %r15
10000f7ad:	leaq	-104(%rbp), %rdi
10000f7b1:	movq	%rbx, %rsi
10000f7b4:	movq	%r14, %rdx
10000f7b7:	movq	%r15, %rcx
10000f7ba:	movq	%r13, %r8
10000f7bd:	callq	0x10000f93c
10000f7c2:	movq	24(%rbx), %rax
10000f7c6:	incq	%rax
10000f7c9:	js	0x10000f7d2
10000f7cb:	cvtsi2ss	%rax, %xmm0
10000f7d0:	jmp	0x10000f7e7
10000f7d2:	movq	%rax, %rcx
10000f7d5:	shrq	%rcx
10000f7d8:	andl	$1, %eax
10000f7db:	orq	%rcx, %rax
10000f7de:	cvtsi2ss	%rax, %xmm0
10000f7e3:	addss	%xmm0, %xmm0
10000f7e7:	movq	%r12, %rcx
10000f7ea:	shrq	%rcx
10000f7ed:	movl	%r12d, %eax
10000f7f0:	andl	$1, %eax
10000f7f3:	orq	%rcx, %rax
10000f7f6:	testq	%r12, %r12
10000f7f9:	js	0x10000f802
10000f7fb:	cvtsi2ss	%r12, %xmm2
10000f800:	jmp	0x10000f80b
10000f802:	cvtsi2ss	%rax, %xmm2
10000f807:	addss	%xmm2, %xmm2
10000f80b:	movq	-64(%rbp), %rax
10000f80f:	movss	32(%rbx), %xmm1
10000f814:	je	0x10000f824
10000f816:	mulss	%xmm1, %xmm2
10000f81a:	ucomiss	%xmm2, %xmm0
10000f81d:	ja	0x10000f824
10000f81f:	movq	%rax, %r14
10000f822:	jmp	0x10000f89e
10000f824:	leaq	(%r12,%r12), %rcx
10000f828:	movl	$1, %eax
10000f82d:	cmpq	$3, %r12
10000f831:	jb	0x10000f840
10000f833:	leaq	-1(%r12), %rdx
10000f838:	xorl	%eax, %eax
10000f83a:	testq	%rdx, %r12
10000f83d:	setne	%al
10000f840:	orq	%rcx, %rax
10000f843:	divss	%xmm1, %xmm0
10000f847:	roundss	$10, %xmm0, %xmm0
10000f84d:	cvttss2si	%xmm0, %rcx
10000f852:	movq	%rcx, %rdx
10000f855:	sarq	$63, %rdx
10000f859:	subss	16991(%rip), %xmm0
10000f861:	cvttss2si	%xmm0, %rsi
10000f866:	andq	%rdx, %rsi
10000f869:	orq	%rcx, %rsi
10000f86c:	cmpq	%rsi, %rax
10000f86f:	cmovaq	%rax, %rsi
10000f873:	movq	%rbx, %rdi
10000f876:	callq	0x10000f9f6
10000f87b:	movq	8(%rbx), %r12
10000f87f:	leaq	-1(%r12), %rax
10000f884:	testq	%rax, %r12
10000f887:	jne	0x10000f88e
10000f889:	andq	%rax, %r14
10000f88c:	jmp	0x10000f89e
10000f88e:	cmpq	%r12, %r14
10000f891:	jb	0x10000f89e
10000f893:	movq	%r14, %rax
10000f896:	xorl	%edx, %edx
10000f898:	divq	%r12
10000f89b:	movq	%rdx, %r14
10000f89e:	movq	(%rbx), %rax
10000f8a1:	movq	(%rax,%r14,8), %rcx
10000f8a5:	testq	%rcx, %rcx
10000f8a8:	je	0x10000f8ba
10000f8aa:	movq	(%rcx), %rax
10000f8ad:	movq	-104(%rbp), %r13
10000f8b1:	movq	%rax, (%r13)
10000f8b5:	movq	%r13, (%rcx)
10000f8b8:	jmp	0x10000f909
10000f8ba:	leaq	16(%rbx), %rcx
10000f8be:	movq	16(%rbx), %rdx
10000f8c2:	movq	-104(%rbp), %rsi
10000f8c6:	movq	%rdx, (%rsi)
10000f8c9:	movq	%rsi, 16(%rbx)
10000f8cd:	movq	%rcx, (%rax,%r14,8)
10000f8d1:	movq	-104(%rbp), %r13
10000f8d5:	movq	(%r13), %rax
10000f8d9:	testq	%rax, %rax
10000f8dc:	je	0x10000f909
10000f8de:	movq	8(%rax), %rax
10000f8e2:	leaq	-1(%r12), %rcx
10000f8e7:	testq	%rcx, %r12
10000f8ea:	jne	0x10000f8f1
10000f8ec:	andq	%rcx, %rax
10000f8ef:	jmp	0x10000f8fe
10000f8f1:	cmpq	%r12, %rax
10000f8f4:	jb	0x10000f8fe
10000f8f6:	xorl	%edx, %edx
10000f8f8:	divq	%r12
10000f8fb:	movq	%rdx, %rax
10000f8fe:	movq	(%rbx), %rcx
10000f901:	movq	%r13, (%rcx,%rax,8)
10000f905:	movq	-104(%rbp), %r13
10000f909:	incq	24(%rbx)
10000f90d:	movb	$1, %dl
10000f90f:	movq	%r13, %rax
10000f912:	addq	$72, %rsp
10000f916:	popq	%rbx
10000f917:	popq	%r12
10000f919:	popq	%r13
10000f91b:	popq	%r14
10000f91d:	popq	%r15
10000f91f:	popq	%rbp
10000f920:	retq
10000f921:	xorl	%edx, %edx
10000f923:	jmp	0x10000f90f
10000f925:	movq	%rax, %rbx
10000f928:	leaq	-104(%rbp), %rdi
10000f92c:	xorl	%esi, %esi
10000f92e:	callq	0x10000fcca
10000f933:	movq	%rbx, %rdi
10000f936:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000f93b:	nop
10000f93c:	pushq	%rbp
10000f93d:	movq	%rsp, %rbp
10000f940:	pushq	%r15
10000f942:	pushq	%r14
10000f944:	pushq	%r13
10000f946:	pushq	%r12
10000f948:	pushq	%rbx
10000f949:	pushq	%rax
10000f94a:	movq	%r8, %r14
10000f94d:	movq	%rcx, %r15
10000f950:	movq	%rdx, %r12
10000f953:	movq	%rsi, %r13
10000f956:	movq	%rdi, %rbx
10000f959:	movl	$48, %edi
10000f95e:	callq	0x100012678 ## symbol stub for: __Znwm
10000f963:	movq	%rax, (%rbx)
10000f966:	movq	%r13, 8(%rbx)
10000f96a:	xorl	%ecx, %ecx
10000f96c:	movq	%rcx, 16(%rbx)
10000f970:	movq	%rcx, (%rax)
10000f973:	movq	%r12, 8(%rax)
10000f977:	leaq	16(%rax), %rdi
10000f97b:	movq	%r15, %rsi
10000f97e:	movq	%r14, %rdx
10000f981:	callq	0x10000f9b2
10000f986:	movb	$1, 16(%rbx)
10000f98a:	movq	%rbx, %rax
10000f98d:	addq	$8, %rsp
10000f991:	popq	%rbx
10000f992:	popq	%r12
10000f994:	popq	%r13
10000f996:	popq	%r14
10000f998:	popq	%r15
10000f99a:	popq	%rbp
10000f99b:	retq
10000f99c:	movq	%rax, %r14
10000f99f:	movq	%rbx, %rdi
10000f9a2:	xorl	%esi, %esi
10000f9a4:	callq	0x10000fcca
10000f9a9:	movq	%r14, %rdi
10000f9ac:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10000f9b1:	nop
10000f9b2:	pushq	%rbp
10000f9b3:	movq	%rsp, %rbp
10000f9b6:	pushq	%r14
10000f9b8:	pushq	%rbx
10000f9b9:	movq	%rdx, %rbx
10000f9bc:	movq	%rdi, %r14
10000f9bf:	testb	$1, (%rsi)
10000f9c2:	jne	0x10000f9d5
10000f9c4:	movq	16(%rsi), %rax
10000f9c8:	movq	%rax, 16(%r14)
10000f9cc:	movups	(%rsi), %xmm0
10000f9cf:	movups	%xmm0, (%r14)
10000f9d3:	jmp	0x10000f9e5
10000f9d5:	movq	8(%rsi), %rdx
10000f9d9:	movq	16(%rsi), %rsi
10000f9dd:	movq	%r14, %rdi
10000f9e0:	callq	0x100006e08
10000f9e5:	movl	(%rbx), %eax
10000f9e7:	movl	$4294967295, (%rbx)
10000f9ed:	movl	%eax, 24(%r14)
10000f9f1:	popq	%rbx
10000f9f2:	popq	%r14
10000f9f4:	popq	%rbp
10000f9f5:	retq
10000f9f6:	pushq	%rbp
10000f9f7:	movq	%rsp, %rbp
10000f9fa:	pushq	%r15
10000f9fc:	pushq	%r14
10000f9fe:	pushq	%rbx
10000f9ff:	pushq	%rax
10000fa00:	movq	%rdi, %rbx
10000fa03:	movl	$2, %r14d
10000fa09:	cmpq	$1, %rsi
10000fa0d:	je	0x10000fa28
10000fa0f:	leaq	-1(%rsi), %rax
10000fa13:	testq	%rax, %rsi
10000fa16:	jne	0x10000fa1d
10000fa18:	movq	%rsi, %r14
10000fa1b:	jmp	0x10000fa28
10000fa1d:	movq	%rsi, %rdi
10000fa20:	callq	0x100012564 ## symbol stub for: __ZNSt3__112__next_primeEm
10000fa25:	movq	%rax, %r14
10000fa28:	movq	8(%rbx), %r15
10000fa2c:	cmpq	%r15, %r14
10000fa2f:	jbe	0x10000fa46
10000fa31:	movq	%rbx, %rdi
10000fa34:	movq	%r14, %rsi
10000fa37:	addq	$8, %rsp
10000fa3b:	popq	%rbx
10000fa3c:	popq	%r14
10000fa3e:	popq	%r15
10000fa40:	popq	%rbp
10000fa41:	jmp	0x10000fb46
10000fa46:	jae	0x10000fb3a
10000fa4c:	movq	24(%rbx), %rax
10000fa50:	testq	%rax, %rax
10000fa53:	js	0x10000fa5c
10000fa55:	cvtsi2ss	%rax, %xmm0
10000fa5a:	jmp	0x10000fa71
10000fa5c:	movq	%rax, %rcx
10000fa5f:	shrq	%rcx
10000fa62:	andl	$1, %eax
10000fa65:	orq	%rcx, %rax
10000fa68:	cvtsi2ss	%rax, %xmm0
10000fa6d:	addss	%xmm0, %xmm0
10000fa71:	divss	32(%rbx), %xmm0
10000fa76:	roundss	$10, %xmm0, %xmm0
10000fa7c:	cvttss2si	%xmm0, %rax
10000fa81:	movq	%rax, %rcx
10000fa84:	subss	16436(%rip), %xmm0
10000fa8c:	cvttss2si	%xmm0, %rdi
10000fa91:	sarq	$63, %rcx
10000fa95:	andq	%rcx, %rdi
10000fa98:	orq	%rax, %rdi
10000fa9b:	cmpq	$3, %r15
10000fa9f:	jb	0x10000fb25
10000faa5:	movq	%r15, %rax
10000faa8:	shrq	%rax
10000faab:	movabsq	$6148914691236517205, %rcx
10000fab5:	andq	%rax, %rcx
10000fab8:	movq	%r15, %rax
10000fabb:	subq	%rcx, %rax
10000fabe:	movabsq	$3689348814741910323, %rcx
10000fac8:	movq	%rax, %rdx
10000facb:	shrq	$2, %rdx
10000facf:	andq	%rcx, %rax
10000fad2:	andq	%rcx, %rdx
10000fad5:	addq	%rax, %rdx
10000fad8:	movq	%rdx, %rax
10000fadb:	shrq	$4, %rax
10000fadf:	addq	%rdx, %rax
10000fae2:	movabsq	$1085102592571150095, %rcx
10000faec:	andq	%rax, %rcx
10000faef:	movabsq	$72340172838076673, %rax
10000faf9:	imulq	%rcx, %rax
10000fafd:	shrq	$56, %rax
10000fb01:	cmpl	$1, %eax
10000fb04:	ja	0x10000fb25
10000fb06:	leaq	-1(%rdi), %rax
10000fb0a:	bsrq	%rax, %rcx
10000fb0e:	xorl	$63, %ecx
10000fb11:	negb	%cl
10000fb13:	movl	$1, %eax
10000fb18:	shlq	%cl, %rax
10000fb1b:	cmpq	$2, %rdi
10000fb1f:	cmovbq	%rdi, %rax
10000fb23:	jmp	0x10000fb2a
10000fb25:	callq	0x100012564 ## symbol stub for: __ZNSt3__112__next_primeEm
10000fb2a:	cmpq	%rax, %r14
10000fb2d:	cmovbeq	%rax, %r14
10000fb31:	cmpq	%r15, %r14
10000fb34:	jb	0x10000fa31
10000fb3a:	addq	$8, %rsp
10000fb3e:	popq	%rbx
10000fb3f:	popq	%r14
10000fb41:	popq	%r15
10000fb43:	popq	%rbp
10000fb44:	retq
10000fb45:	nop
10000fb46:	pushq	%rbp
10000fb47:	movq	%rsp, %rbp
10000fb4a:	pushq	%r14
10000fb4c:	pushq	%rbx
10000fb4d:	movq	%rdi, %rbx
10000fb50:	testq	%rsi, %rsi
10000fb53:	je	0x10000fc1f
10000fb59:	movq	%rsi, %r14
10000fb5c:	movq	%rsi, %rax
10000fb5f:	shrq	$61, %rax
10000fb63:	jne	0x10000fcc5
10000fb69:	leaq	(,%r14,8), %rdi
10000fb71:	callq	0x100012678 ## symbol stub for: __Znwm
10000fb76:	movq	(%rbx), %rdi
10000fb79:	movq	%rax, (%rbx)
10000fb7c:	testq	%rdi, %rdi
10000fb7f:	je	0x10000fb86
10000fb81:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000fb86:	movq	%r14, 8(%rbx)
10000fb8a:	xorl	%eax, %eax
10000fb8c:	movq	(%rbx), %rcx
10000fb8f:	movq	$0, (%rcx,%rax,8)
10000fb97:	incq	%rax
10000fb9a:	cmpq	%rax, %r14
10000fb9d:	jne	0x10000fb8c
10000fb9f:	movq	16(%rbx), %rsi
10000fba3:	testq	%rsi, %rsi
10000fba6:	je	0x10000fcc0
10000fbac:	leaq	16(%rbx), %r8
10000fbb0:	movq	8(%rsi), %rcx
10000fbb4:	movq	%r14, %rax
10000fbb7:	shrq	%rax
10000fbba:	movabsq	$6148914691236517205, %rdx
10000fbc4:	andq	%rax, %rdx
10000fbc7:	movq	%r14, %rax
10000fbca:	subq	%rdx, %rax
10000fbcd:	movabsq	$3689348814741910323, %rdx
10000fbd7:	movq	%rax, %rdi
10000fbda:	andq	%rdx, %rdi
10000fbdd:	shrq	$2, %rax
10000fbe1:	andq	%rdx, %rax
10000fbe4:	addq	%rdi, %rax
10000fbe7:	movq	%rax, %rdx
10000fbea:	shrq	$4, %rdx
10000fbee:	addq	%rax, %rdx
10000fbf1:	movabsq	$1085102592571150095, %rax
10000fbfb:	andq	%rdx, %rax
10000fbfe:	movabsq	$72340172838076673, %rdi
10000fc08:	imulq	%rax, %rdi
10000fc0c:	shrq	$56, %rdi
10000fc10:	cmpq	$1, %rdi
10000fc14:	ja	0x10000fc40
10000fc16:	leaq	-1(%r14), %rax
10000fc1a:	andq	%rax, %rcx
10000fc1d:	jmp	0x10000fc50
10000fc1f:	movq	(%rbx), %rdi
10000fc22:	movq	$0, (%rbx)
10000fc29:	testq	%rdi, %rdi
10000fc2c:	je	0x10000fc33
10000fc2e:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000fc33:	movq	$0, 8(%rbx)
10000fc3b:	jmp	0x10000fcc0
10000fc40:	cmpq	%r14, %rcx
10000fc43:	jb	0x10000fc50
10000fc45:	movq	%rcx, %rax
10000fc48:	xorl	%edx, %edx
10000fc4a:	divq	%r14
10000fc4d:	movq	%rdx, %rcx
10000fc50:	movq	(%rbx), %rax
10000fc53:	movq	%r8, (%rax,%rcx,8)
10000fc57:	movq	(%rsi), %r8
10000fc5a:	testq	%r8, %r8
10000fc5d:	je	0x10000fcc0
10000fc5f:	leaq	-1(%r14), %r9
10000fc63:	movq	8(%r8), %rax
10000fc67:	cmpl	$1, %edi
10000fc6a:	ja	0x10000fc71
10000fc6c:	andq	%r9, %rax
10000fc6f:	jmp	0x10000fc7e
10000fc71:	cmpq	%r14, %rax
10000fc74:	jb	0x10000fc7e
10000fc76:	xorl	%edx, %edx
10000fc78:	divq	%r14
10000fc7b:	movq	%rdx, %rax
10000fc7e:	cmpq	%rcx, %rax
10000fc81:	je	0x10000fca7
10000fc83:	movq	(%rbx), %rdx
10000fc86:	cmpq	$0, (%rdx,%rax,8)
10000fc8b:	je	0x10000fcba
10000fc8d:	movq	(%r8), %r10
10000fc90:	movq	%r10, (%rsi)
10000fc93:	movq	(%rdx,%rax,8), %r10
10000fc97:	movq	(%r10), %r10
10000fc9a:	movq	%r10, (%r8)
10000fc9d:	movq	(%rdx,%rax,8), %rax
10000fca1:	movq	%r8, (%rax)
10000fca4:	movq	%rsi, %r8
10000fca7:	movq	%rcx, %rax
10000fcaa:	movq	%r8, %rsi
10000fcad:	movq	(%r8), %r8
10000fcb0:	movq	%rax, %rcx
10000fcb3:	testq	%r8, %r8
10000fcb6:	jne	0x10000fc63
10000fcb8:	jmp	0x10000fcc0
10000fcba:	movq	%rsi, (%rdx,%rax,8)
10000fcbe:	jmp	0x10000fcaa
10000fcc0:	popq	%rbx
10000fcc1:	popq	%r14
10000fcc3:	popq	%rbp
10000fcc4:	retq
10000fcc5:	callq	0x100005665
10000fcca:	pushq	%rbp
10000fccb:	movq	%rsp, %rbp
10000fcce:	pushq	%rbx
10000fccf:	pushq	%rax
10000fcd0:	movq	(%rdi), %rbx
10000fcd3:	movq	%rsi, (%rdi)
10000fcd6:	testq	%rbx, %rbx
10000fcd9:	je	0x10000fcf8
10000fcdb:	cmpb	$1, 16(%rdi)
10000fcdf:	jne	0x10000fcea
10000fce1:	leaq	16(%rbx), %rdi
10000fce5:	callq	0x10000e88c
10000fcea:	movq	%rbx, %rdi
10000fced:	addq	$8, %rsp
10000fcf1:	popq	%rbx
10000fcf2:	popq	%rbp
10000fcf3:	jmp	0x10001266c ## symbol stub for: __ZdlPv
10000fcf8:	addq	$8, %rsp
10000fcfc:	popq	%rbx
10000fcfd:	popq	%rbp
10000fcfe:	retq
10000fcff:	nop
10000fd00:	pushq	%rbp
10000fd01:	movq	%rsp, %rbp
10000fd04:	pushq	%r15
10000fd06:	pushq	%r14
10000fd08:	pushq	%r13
10000fd0a:	pushq	%r12
10000fd0c:	pushq	%rbx
10000fd0d:	subq	$24, %rsp
10000fd11:	movq	%rdi, %rbx
10000fd14:	movq	%rsi, -64(%rbp)
10000fd18:	callq	0x10000f10e
10000fd1d:	movq	%rbx, -48(%rbp)
10000fd21:	movq	8(%rbx), %rbx
10000fd25:	testq	%rbx, %rbx
10000fd28:	je	0x10000fe1a
10000fd2e:	movq	%rax, %r15
10000fd31:	movq	%rbx, %rax
10000fd34:	shrq	%rax
10000fd37:	movabsq	$6148914691236517205, %rcx
10000fd41:	andq	%rax, %rcx
10000fd44:	movq	%rbx, %rax
10000fd47:	subq	%rcx, %rax
10000fd4a:	movabsq	$3689348814741910323, %rcx
10000fd54:	movq	%rax, %rdx
10000fd57:	andq	%rcx, %rdx
10000fd5a:	shrq	$2, %rax
10000fd5e:	andq	%rcx, %rax
10000fd61:	addq	%rdx, %rax
10000fd64:	movq	%rax, %rcx
10000fd67:	shrq	$4, %rcx
10000fd6b:	addq	%rax, %rcx
10000fd6e:	movabsq	$1085102592571150095, %rax
10000fd78:	andq	%rcx, %rax
10000fd7b:	movabsq	$72340172838076673, %r14
10000fd85:	imulq	%rax, %r14
10000fd89:	shrq	$56, %r14
10000fd8d:	cmpq	$1, %r14
10000fd91:	ja	0x10000fd9c
10000fd93:	leaq	-1(%rbx), %r13
10000fd97:	andq	%r15, %r13
10000fd9a:	jmp	0x10000fdb1
10000fd9c:	cmpq	%rbx, %r15
10000fd9f:	jae	0x10000fda6
10000fda1:	movq	%r15, %r13
10000fda4:	jmp	0x10000fdb1
10000fda6:	movq	%r15, %rax
10000fda9:	xorl	%edx, %edx
10000fdab:	divq	%rbx
10000fdae:	movq	%rdx, %r13
10000fdb1:	movq	-48(%rbp), %rax
10000fdb5:	movq	(%rax), %rax
10000fdb8:	movq	(%rax,%r13,8), %rax
10000fdbc:	testq	%rax, %rax
10000fdbf:	je	0x10000fe1a
10000fdc1:	movq	(%rax), %r12
10000fdc4:	testq	%r12, %r12
10000fdc7:	je	0x10000fe1a
10000fdc9:	leaq	-1(%rbx), %rax
10000fdcd:	movq	%rax, -56(%rbp)
10000fdd1:	movq	8(%r12), %rax
10000fdd6:	cmpq	%r15, %rax
10000fdd9:	jne	0x10000fdf3
10000fddb:	leaq	16(%r12), %rsi
10000fde0:	movq	-48(%rbp), %rdi
10000fde4:	movq	-64(%rbp), %rdx
10000fde8:	callq	0x10000f616
10000fded:	testb	%al, %al
10000fdef:	je	0x10000fe11
10000fdf1:	jmp	0x10000fe1d
10000fdf3:	cmpl	$1, %r14d
10000fdf7:	ja	0x10000fdff
10000fdf9:	andq	-56(%rbp), %rax
10000fdfd:	jmp	0x10000fe0c
10000fdff:	cmpq	%rbx, %rax
10000fe02:	jb	0x10000fe0c
10000fe04:	xorl	%edx, %edx
10000fe06:	divq	%rbx
10000fe09:	movq	%rdx, %rax
10000fe0c:	cmpq	%r13, %rax
10000fe0f:	jne	0x10000fe1a
10000fe11:	movq	(%r12), %r12
10000fe15:	testq	%r12, %r12
10000fe18:	jne	0x10000fdd1
10000fe1a:	xorl	%r12d, %r12d
10000fe1d:	movq	%r12, %rax
10000fe20:	addq	$24, %rsp
10000fe24:	popq	%rbx
10000fe25:	popq	%r12
10000fe27:	popq	%r13
10000fe29:	popq	%r14
10000fe2b:	popq	%r15
10000fe2d:	popq	%rbp
10000fe2e:	retq
10000fe2f:	nop
10000fe30:	pushq	%rbp
10000fe31:	movq	%rsp, %rbp
10000fe34:	pushq	%r15
10000fe36:	pushq	%r14
10000fe38:	pushq	%rbx
10000fe39:	subq	$24, %rsp
10000fe3d:	movq	%rsi, %rdx
10000fe40:	movq	%rdi, %rsi
10000fe43:	movq	(%rdx), %rbx
10000fe46:	leaq	-48(%rbp), %r15
10000fe4a:	movq	%r15, %rdi
10000fe4d:	callq	0x10000fe86
10000fe52:	movq	(%r15), %r14
10000fe55:	movq	$0, (%r15)
10000fe5c:	testq	%r14, %r14
10000fe5f:	je	0x10000fe78
10000fe61:	cmpb	$1, -32(%rbp)
10000fe65:	jne	0x10000fe70
10000fe67:	leaq	16(%r14), %rdi
10000fe6b:	callq	0x10000e88c
10000fe70:	movq	%r14, %rdi
10000fe73:	callq	0x10001266c ## symbol stub for: __ZdlPv
10000fe78:	movq	%rbx, %rax
10000fe7b:	addq	$24, %rsp
10000fe7f:	popq	%rbx
10000fe80:	popq	%r14
10000fe82:	popq	%r15
10000fe84:	popq	%rbp
10000fe85:	retq
10000fe86:	movq	%rdx, %rcx
10000fe89:	movq	8(%rsi), %r9
10000fe8d:	movq	8(%rdx), %r8
10000fe91:	movq	%r9, %rax
10000fe94:	shrq	%rax
10000fe97:	movabsq	$6148914691236517205, %rdx
10000fea1:	andq	%rax, %rdx
10000fea4:	movq	%r9, %rax
10000fea7:	subq	%rdx, %rax
10000feaa:	movabsq	$3689348814741910323, %rdx
10000feb4:	movq	%rax, %r10
10000feb7:	andq	%rdx, %r10
10000feba:	shrq	$2, %rax
10000febe:	andq	%rdx, %rax
10000fec1:	addq	%r10, %rax
10000fec4:	movq	%rax, %rdx
10000fec7:	shrq	$4, %rdx
10000fecb:	addq	%rax, %rdx
10000fece:	movabsq	$1085102592571150095, %rax
10000fed8:	andq	%rdx, %rax
10000fedb:	movabsq	$72340172838076673, %r11
10000fee5:	imulq	%rax, %r11
10000fee9:	shrq	$56, %r11
10000feed:	cmpq	$1, %r11
10000fef1:	ja	0x10000fefc
10000fef3:	leaq	-1(%r9), %rax
10000fef7:	andq	%rax, %r8
10000fefa:	jmp	0x10000ff0c
10000fefc:	cmpq	%r9, %r8
10000feff:	jb	0x10000ff0c
10000ff01:	movq	%r8, %rax
10000ff04:	xorl	%edx, %edx
10000ff06:	divq	%r9
10000ff09:	movq	%rdx, %r8
10000ff0c:	pushq	%rbp
10000ff0d:	movq	%rsp, %rbp
10000ff10:	pushq	%r14
10000ff12:	pushq	%rbx
10000ff13:	movq	(%rsi), %rbx
10000ff16:	movq	(%rbx,%r8,8), %rax
10000ff1a:	movq	%rax, %r10
10000ff1d:	movq	(%rax), %rax
10000ff20:	cmpq	%rcx, %rax
10000ff23:	jne	0x10000ff1a
10000ff25:	leaq	16(%rsi), %rax
10000ff29:	cmpq	%rax, %r10
10000ff2c:	je	0x10000ff53
10000ff2e:	movq	8(%r10), %rax
10000ff32:	cmpl	$1, %r11d
10000ff36:	ja	0x10000ff41
10000ff38:	leaq	-1(%r9), %rdx
10000ff3c:	andq	%rdx, %rax
10000ff3f:	jmp	0x10000ff4e
10000ff41:	cmpq	%r9, %rax
10000ff44:	jb	0x10000ff4e
10000ff46:	xorl	%edx, %edx
10000ff48:	divq	%r9
10000ff4b:	movq	%rdx, %rax
10000ff4e:	cmpq	%r8, %rax
10000ff51:	je	0x10000ff88
10000ff53:	movq	(%rcx), %rax
10000ff56:	testq	%rax, %rax
10000ff59:	je	0x10000ff80
10000ff5b:	movq	8(%rax), %rax
10000ff5f:	cmpl	$1, %r11d
10000ff63:	ja	0x10000ff6e
10000ff65:	leaq	-1(%r9), %rdx
10000ff69:	andq	%rdx, %rax
10000ff6c:	jmp	0x10000ff7b
10000ff6e:	cmpq	%r9, %rax
10000ff71:	jb	0x10000ff7b
10000ff73:	xorl	%edx, %edx
10000ff75:	divq	%r9
10000ff78:	movq	%rdx, %rax
10000ff7b:	cmpq	%r8, %rax
10000ff7e:	je	0x10000ff88
10000ff80:	movq	$0, (%rbx,%r8,8)
10000ff88:	movq	(%rcx), %r14
10000ff8b:	xorl	%ebx, %ebx
10000ff8d:	testq	%r14, %r14
10000ff90:	je	0x10000ffa4
10000ff92:	movq	8(%r14), %rax
10000ff96:	cmpl	$1, %r11d
10000ff9a:	ja	0x10000ffa9
10000ff9c:	decq	%r9
10000ff9f:	andq	%r9, %rax
10000ffa2:	jmp	0x10000ffb6
10000ffa4:	xorl	%r14d, %r14d
10000ffa7:	jmp	0x10000ffc5
10000ffa9:	cmpq	%r9, %rax
10000ffac:	jb	0x10000ffb6
10000ffae:	xorl	%edx, %edx
10000ffb0:	divq	%r9
10000ffb3:	movq	%rdx, %rax
10000ffb6:	cmpq	%r8, %rax
10000ffb9:	je	0x10000ffc5
10000ffbb:	movq	(%rsi), %rdx
10000ffbe:	movq	%r10, (%rdx,%rax,8)
10000ffc2:	movq	(%rcx), %r14
10000ffc5:	movq	%r14, (%r10)
10000ffc8:	movq	$0, (%rcx)
10000ffcf:	decq	24(%rsi)
10000ffd3:	movq	%rcx, (%rdi)
10000ffd6:	movq	%rsi, 8(%rdi)
10000ffda:	movb	$1, 16(%rdi)
10000ffde:	movl	%ebx, 17(%rdi)
10000ffe1:	movl	%ebx, 20(%rdi)
10000ffe4:	movq	%rdi, %rax
10000ffe7:	popq	%rbx
10000ffe8:	popq	%r14
10000ffea:	popq	%rbp
10000ffeb:	retq
10000ffec:	pushq	%rbp
10000ffed:	movq	%rsp, %rbp
10000fff0:	pushq	%r15
10000fff2:	pushq	%r14
10000fff4:	pushq	%r13
10000fff6:	pushq	%r12
10000fff8:	pushq	%rbx
10000fff9:	subq	$152, %rsp
100010000:	movq	%rdi, %rbx
100010003:	movq	%rdi, -72(%rbp)
100010007:	callq	0x1000125e8 ## symbol stub for: __ZNSt3__119__thread_local_dataEv
10001000c:	movq	(%rbx), %rsi
10001000f:	movq	$0, (%rbx)
100010016:	movq	(%rax), %rdi
100010019:	callq	0x10001276e ## symbol stub for: _pthread_setspecific
10001001e:	leaq	-144(%rbp), %r14
100010025:	leaq	25428(%rip), %r15
10001002c:	xorl	%ebx, %ebx
10001002e:	leaq	-64(%rbp), %rdi
100010032:	callq	0x1000009b0
100010037:	movq	%r15, %rdi
10001003a:	callq	0x100012606 ## symbol stub for: __ZNSt3__15mutex4lockEv
10001003f:	movq	25930(%rip), %r12
100010046:	movq	25931(%rip), %r15
10001004d:	cmpq	%r15, %r12
100010050:	je	0x100010150
100010056:	addq	$64, %r12
10001005a:	movzbl	-64(%rbp), %esi
10001005e:	testb	$1, %sil
100010062:	je	0x10001006e
100010064:	movq	-48(%rbp), %rdi
100010068:	movq	-56(%rbp), %rsi
10001006c:	jmp	0x100010074
10001006e:	shrl	%esi
100010070:	leaq	-63(%rbp), %rdi
100010074:	leaq	-64(%r12), %rcx
100010079:	addq	%rdi, %rsi
10001007c:	movb	%bl, 16(%r14)
100010080:	xorps	%xmm0, %xmm0
100010083:	movups	%xmm0, (%r14)
100010087:	movb	%bl, 40(%r14)
10001008b:	movups	%xmm0, 24(%r14)
100010090:	movb	%bl, -96(%rbp)
100010093:	movq	$0, -88(%rbp)
10001009b:	movaps	%xmm0, -192(%rbp)
1000100a2:	movaps	%xmm0, -176(%rbp)
1000100a9:	movups	%xmm0, -167(%rbp)
1000100b0:	leaq	-192(%rbp), %rdx
1000100b7:	xorl	%r8d, %r8d
1000100ba:	callq	0x10001021c
1000100bf:	movl	%eax, %r13d
1000100c2:	movq	-192(%rbp), %rdi
1000100c9:	testq	%rdi, %rdi
1000100cc:	je	0x1000100da
1000100ce:	movq	%rdi, -184(%rbp)
1000100d5:	callq	0x10001266c ## symbol stub for: __ZdlPv
1000100da:	testb	%r13b, %r13b
1000100dd:	jne	0x1000100f6
1000100df:	leaq	88(%r12), %rax
1000100e4:	addq	$24, %r12
1000100e8:	cmpq	%r15, %r12
1000100eb:	movq	%rax, %r12
1000100ee:	jne	0x10001005a
1000100f4:	jmp	0x100010150
1000100f6:	movzbl	-64(%rbp), %eax
1000100fa:	testb	$1, %al
1000100fc:	je	0x100010104
1000100fe:	movq	-56(%rbp), %rdx
100010102:	jmp	0x100010108
100010104:	movl	%eax, %edx
100010106:	shrl	%edx
100010108:	movzbl	(%r12), %ecx
10001010d:	testb	$1, %cl
100010110:	je	0x100010119
100010112:	movq	8(%r12), %rsi
100010117:	jmp	0x10001011d
100010119:	movl	%ecx, %esi
10001011b:	shrl	%esi
10001011d:	cmpq	%rsi, %rdx
100010120:	jne	0x100010148
100010122:	leaq	-63(%rbp), %rdi
100010126:	testb	$1, %al
100010128:	je	0x10001012e
10001012a:	movq	-48(%rbp), %rdi
10001012e:	testb	$1, %cl
100010131:	je	0x10001013a
100010133:	movq	16(%r12), %rsi
100010138:	jmp	0x10001013f
10001013a:	leaq	1(%r12), %rsi
10001013f:	callq	0x100012738 ## symbol stub for: _memcmp
100010144:	testl	%eax, %eax
100010146:	je	0x100010150
100010148:	movq	%r12, %rdi
10001014b:	callq	0x100000a73
100010150:	leaq	25129(%rip), %r15
100010157:	movq	%r15, %rdi
10001015a:	callq	0x10001260c ## symbol stub for: __ZNSt3__15mutex6unlockEv
10001015f:	movq	$25000000, -192(%rbp)
10001016a:	leaq	-192(%rbp), %rdi
100010171:	callq	0x10001255e ## symbol stub for: __ZNSt3__111this_thread9sleep_forERKNS_6chrono8durationIxNS_5ratioILl1ELl1000000000EEEEE
100010176:	testb	$1, -64(%rbp)
10001017a:	je	0x10001002e
100010180:	movq	-48(%rbp), %rdi
100010184:	callq	0x10001266c ## symbol stub for: __ZdlPv
100010189:	jmp	0x10001002e
10001018e:	movq	%rax, %rbx
100010191:	jmp	0x1000101b7
100010193:	jmp	0x100010195
100010195:	movq	%rax, %rbx
100010198:	jmp	0x1000101c3
10001019a:	jmp	0x1000101d4
10001019c:	movq	%rax, %rbx
10001019f:	movq	-192(%rbp), %rdi
1000101a6:	testq	%rdi, %rdi
1000101a9:	je	0x1000101b7
1000101ab:	movq	%rdi, -184(%rbp)
1000101b2:	callq	0x10001266c ## symbol stub for: __ZdlPv
1000101b7:	leaq	25026(%rip), %rdi
1000101be:	callq	0x10001260c ## symbol stub for: __ZNSt3__15mutex6unlockEv
1000101c3:	testb	$1, -64(%rbp)
1000101c7:	je	0x1000101d7
1000101c9:	movq	-48(%rbp), %rdi
1000101cd:	callq	0x10001266c ## symbol stub for: __ZdlPv
1000101d2:	jmp	0x1000101d7
1000101d4:	movq	%rax, %rbx
1000101d7:	leaq	-72(%rbp), %rdi
1000101db:	callq	0x1000101e8
1000101e0:	movq	%rbx, %rdi
1000101e3:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
1000101e8:	pushq	%rbp
1000101e9:	movq	%rsp, %rbp
1000101ec:	pushq	%rbx
1000101ed:	pushq	%rax
1000101ee:	movq	(%rdi), %rbx
1000101f1:	movq	$0, (%rdi)
1000101f8:	testq	%rbx, %rbx
1000101fb:	je	0x100010215
1000101fd:	movq	%rbx, %rdi
100010200:	xorl	%esi, %esi
100010202:	callq	0x1000122c8
100010207:	movq	%rbx, %rdi
10001020a:	addq	$8, %rsp
10001020e:	popq	%rbx
10001020f:	popq	%rbp
100010210:	jmp	0x10001266c ## symbol stub for: __ZdlPv
100010215:	addq	$8, %rsp
100010219:	popq	%rbx
10001021a:	popq	%rbp
10001021b:	retq
10001021c:	pushq	%rbp
10001021d:	movq	%rsp, %rbp
100010220:	pushq	%r15
100010222:	pushq	%r14
100010224:	pushq	%r13
100010226:	pushq	%r12
100010228:	pushq	%rbx
100010229:	subq	$120, %rsp
10001022d:	movl	%r8d, %r14d
100010230:	movq	%rdx, %rbx
100010233:	movq	%rsi, %r15
100010236:	movq	%rdi, %r12
100010239:	orl	$4160, %r8d
100010240:	xorps	%xmm0, %xmm0
100010243:	leaq	-160(%rbp), %rax
10001024a:	movaps	%xmm0, 48(%rax)
10001024e:	xorl	%edx, %edx
100010250:	movb	%dl, 64(%rax)
100010253:	movups	%xmm0, 72(%rax)
100010257:	movb	%dl, 88(%rax)
10001025a:	movb	%dl, 96(%rax)
10001025d:	movq	$0, 104(%rax)
100010265:	movaps	%xmm0, (%rax)
100010268:	movaps	%xmm0, 16(%rax)
10001026c:	movups	%xmm0, 25(%rax)
100010270:	movq	%rcx, %rdi
100010273:	movq	%r12, %rsi
100010276:	movq	%r15, %rdx
100010279:	movq	%rax, %rcx
10001027c:	callq	0x10001030a
100010281:	movl	%eax, %r13d
100010284:	shrl	$11, %r14d
100010288:	andl	$1, %r14d
10001028c:	leaq	-160(%rbp), %rcx
100010293:	movq	%rbx, %rdi
100010296:	movq	%r12, %rsi
100010299:	movq	%r15, %rdx
10001029c:	movl	%r14d, %r8d
10001029f:	callq	0x1000104ca
1000102a4:	movq	-160(%rbp), %rdi
1000102ab:	testq	%rdi, %rdi
1000102ae:	je	0x1000102bc
1000102b0:	movq	%rdi, -152(%rbp)
1000102b7:	callq	0x10001266c ## symbol stub for: __ZdlPv
1000102bc:	testb	%r13b, %r13b
1000102bf:	je	0x1000102d6
1000102c1:	movb	88(%rbx), %cl
1000102c4:	movl	%ecx, %eax
1000102c6:	xorb	$1, %al
1000102c8:	cmpb	$1, %cl
1000102cb:	jne	0x1000102d8
1000102cd:	movq	(%rbx), %rcx
1000102d0:	movq	%rcx, 8(%rbx)
1000102d4:	jmp	0x1000102d8
1000102d6:	xorl	%eax, %eax
1000102d8:	addq	$120, %rsp
1000102dc:	popq	%rbx
1000102dd:	popq	%r12
1000102df:	popq	%r13
1000102e1:	popq	%r14
1000102e3:	popq	%r15
1000102e5:	popq	%rbp
1000102e6:	retq
1000102e7:	movq	%rax, %rbx
1000102ea:	movq	-160(%rbp), %rdi
1000102f1:	testq	%rdi, %rdi
1000102f4:	je	0x100010302
1000102f6:	movq	%rdi, -152(%rbp)
1000102fd:	callq	0x10001266c ## symbol stub for: __ZdlPv
100010302:	movq	%rbx, %rdi
100010305:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10001030a:	pushq	%rbp
10001030b:	movq	%rsp, %rbp
10001030e:	pushq	%r15
100010310:	pushq	%r14
100010312:	pushq	%r13
100010314:	pushq	%r12
100010316:	pushq	%rbx
100010317:	subq	$24, %rsp
10001031b:	movq	%rcx, %rbx
10001031e:	movq	%rdx, %rcx
100010321:	movq	%rdx, -48(%rbp)
100010325:	movq	%rsi, %r12
100010328:	movq	%rdi, %r14
10001032b:	movl	%r8d, %r15d
10001032e:	andl	$4090, %r15d
100010335:	testb	%r8b, %r8b
100010338:	cmovnsl	%r8d, %r15d
10001033c:	movl	28(%rdi), %esi
10001033f:	incl	%esi
100010341:	movl	%r15d, %r13d
100010344:	andl	$2048, %r13d
10001034b:	movl	%r13d, %r8d
10001034e:	shrl	$11, %r8d
100010352:	movq	%rbx, %rdi
100010355:	movq	%r12, %rdx
100010358:	callq	0x100008b42
10001035d:	xorl	%r9d, %r9d
100010360:	testl	%r13d, %r13d
100010363:	sete	%r9b
100010367:	movq	%r14, -56(%rbp)
10001036b:	movq	%r14, %rdi
10001036e:	movq	%r12, %rsi
100010371:	movq	-48(%rbp), %rdx
100010375:	movq	%rbx, %rcx
100010378:	movl	%r15d, %r8d
10001037b:	callq	0x100010640
100010380:	testb	%al, %al
100010382:	je	0x1000103ab
100010384:	movq	(%rbx), %rax
100010387:	leaq	24(%rbx), %rcx
10001038b:	cmpq	%rax, 8(%rbx)
10001038f:	cmovneq	%rax, %rcx
100010393:	movq	(%rcx), %rax
100010396:	movq	%rax, 56(%rbx)
10001039a:	cmpq	%rax, 48(%rbx)
10001039e:	setne	64(%rbx)
1000103a2:	movq	8(%rcx), %rax
1000103a6:	jmp	0x1000104ac
1000103ab:	cmpq	-48(%rbp), %r12
1000103af:	sete	%al
1000103b2:	movl	%r15d, %ecx
1000103b5:	andl	$64, %ecx
1000103b8:	shrl	$6, %ecx
1000103bb:	orb	%al, %cl
1000103bd:	jne	0x100010486
1000103c3:	orl	$128, %r15d
1000103ca:	incq	%r12
1000103cd:	movabsq	$-6148914691236517205, %r14
1000103d7:	cmpq	-48(%rbp), %r12
1000103db:	je	0x10001043e
1000103dd:	leaq	24(%rbx), %r13
1000103e1:	movq	8(%rbx), %rsi
1000103e5:	subq	(%rbx), %rsi
1000103e8:	sarq	$3, %rsi
1000103ec:	imulq	%r14, %rsi
1000103f0:	movq	%rbx, %rdi
1000103f3:	movq	%r13, %rdx
1000103f6:	callq	0x100008f80
1000103fb:	movq	-56(%rbp), %rdi
1000103ff:	movq	%r12, %rsi
100010402:	movq	-48(%rbp), %rdx
100010406:	movq	%rbx, %rcx
100010409:	movl	%r15d, %r8d
10001040c:	xorl	%r9d, %r9d
10001040f:	callq	0x100010640
100010414:	movq	(%rbx), %rcx
100010417:	movq	8(%rbx), %rsi
10001041b:	testb	%al, %al
10001041d:	jne	0x100010491
10001041f:	subq	%rcx, %rsi
100010422:	sarq	$3, %rsi
100010426:	imulq	%r14, %rsi
10001042a:	movq	%rbx, %rdi
10001042d:	movq	%r13, %rdx
100010430:	callq	0x100008f80
100010435:	incq	%r12
100010438:	cmpq	-48(%rbp), %r12
10001043c:	jne	0x1000103e1
10001043e:	movq	8(%rbx), %rsi
100010442:	subq	(%rbx), %rsi
100010445:	sarq	$3, %rsi
100010449:	imulq	%r14, %rsi
10001044d:	leaq	24(%rbx), %r13
100010451:	movq	%rbx, %rdi
100010454:	movq	%r13, %rdx
100010457:	callq	0x100008f80
10001045c:	movq	-56(%rbp), %rdi
100010460:	movq	%r12, %rsi
100010463:	movq	-48(%rbp), %rdx
100010467:	movq	%rbx, %rcx
10001046a:	movl	%r15d, %r8d
10001046d:	xorl	%r9d, %r9d
100010470:	callq	0x100010640
100010475:	testb	%al, %al
100010477:	je	0x100010486
100010479:	movq	(%rbx), %rax
10001047c:	cmpq	%rax, 8(%rbx)
100010480:	cmovneq	%rax, %r13
100010484:	jmp	0x100010498
100010486:	movq	(%rbx), %rax
100010489:	movq	%rax, 8(%rbx)
10001048d:	xorl	%eax, %eax
10001048f:	jmp	0x1000104ba
100010491:	cmpq	%rcx, %rsi
100010494:	cmovneq	%rcx, %r13
100010498:	movq	(%r13), %rax
10001049c:	movq	%rax, 56(%rbx)
1000104a0:	cmpq	%rax, 48(%rbx)
1000104a4:	setne	64(%rbx)
1000104a8:	movq	8(%r13), %rax
1000104ac:	movq	%rax, 72(%rbx)
1000104b0:	cmpq	80(%rbx), %rax
1000104b4:	setne	88(%rbx)
1000104b8:	movb	$1, %al
1000104ba:	addq	$24, %rsp
1000104be:	popq	%rbx
1000104bf:	popq	%r12
1000104c1:	popq	%r13
1000104c3:	popq	%r14
1000104c5:	popq	%r15
1000104c7:	popq	%rbp
1000104c8:	retq
1000104c9:	nop
1000104ca:	pushq	%rbp
1000104cb:	movq	%rsp, %rbp
1000104ce:	pushq	%r15
1000104d0:	pushq	%r14
1000104d2:	pushq	%r13
1000104d4:	pushq	%r12
1000104d6:	pushq	%rbx
1000104d7:	subq	$24, %rsp
1000104db:	movl	%r8d, -44(%rbp)
1000104df:	movq	%rcx, %rbx
1000104e2:	movq	%rdx, -56(%rbp)
1000104e6:	movq	%rsi, %r12
1000104e9:	movq	%rdi, %r14
1000104ec:	movq	8(%rcx), %rsi
1000104f0:	subq	(%rcx), %rsi
1000104f3:	movq	48(%rcx), %r15
1000104f7:	sarq	$3, %rsi
1000104fb:	movabsq	$-6148914691236517205, %r13
100010505:	imulq	%r13, %rsi
100010509:	callq	0x10001210e
10001050e:	movq	(%r14), %r8
100010511:	cmpq	%r8, 8(%r14)
100010515:	je	0x1000105c8
10001051b:	leaq	24(%rbx), %rax
10001051f:	movq	(%rbx), %rsi
100010522:	movq	8(%rbx), %rdi
100010526:	xorl	%ecx, %ecx
100010528:	xorl	%edx, %edx
10001052a:	subq	%rsi, %rdi
10001052d:	sarq	$3, %rdi
100010531:	imulq	%r13, %rdi
100010535:	addq	%rcx, %rsi
100010538:	cmpq	%rdx, %rdi
10001053b:	cmovbeq	%rax, %rsi
10001053f:	movq	(%rsi), %rsi
100010542:	subq	%r15, %rsi
100010545:	addq	%r12, %rsi
100010548:	movq	%rsi, (%r8,%rcx)
10001054c:	movq	(%rbx), %rsi
10001054f:	movq	8(%rbx), %rdi
100010553:	subq	%rsi, %rdi
100010556:	sarq	$3, %rdi
10001055a:	imulq	%r13, %rdi
10001055e:	addq	%rcx, %rsi
100010561:	cmpq	%rdx, %rdi
100010564:	cmovbeq	%rax, %rsi
100010568:	movq	8(%rsi), %rsi
10001056c:	subq	%r15, %rsi
10001056f:	addq	%r12, %rsi
100010572:	movq	(%r14), %rdi
100010575:	movq	%rsi, 8(%rdi,%rcx)
10001057a:	movq	(%rbx), %rsi
10001057d:	movq	8(%rbx), %rdi
100010581:	movq	%rdi, %r8
100010584:	subq	%rsi, %r8
100010587:	sarq	$3, %r8
10001058b:	imulq	%r13, %r8
10001058f:	cmpq	%rdx, %r8
100010592:	ja	0x100010599
100010594:	movq	%rax, %r8
100010597:	jmp	0x10001059d
100010599:	leaq	(%rsi,%rcx), %r8
10001059d:	movb	16(%r8), %r9b
1000105a1:	movq	(%r14), %r8
1000105a4:	movb	%r9b, 16(%r8,%rcx)
1000105a9:	incq	%rdx
1000105ac:	movq	8(%r14), %r9
1000105b0:	subq	%r8, %r9
1000105b3:	sarq	$3, %r9
1000105b7:	imulq	%r13, %r9
1000105bb:	addq	$24, %rcx
1000105bf:	cmpq	%r9, %rdx
1000105c2:	jb	0x10001052a
1000105c8:	movq	-56(%rbp), %rax
1000105cc:	movq	%rax, 24(%r14)
1000105d0:	movq	%rax, 32(%r14)
1000105d4:	movb	$0, 40(%r14)
1000105d9:	movq	48(%rbx), %rax
1000105dd:	subq	%r15, %rax
1000105e0:	addq	%r12, %rax
1000105e3:	movq	%rax, 48(%r14)
1000105e7:	movq	56(%rbx), %rcx
1000105eb:	subq	%r15, %rcx
1000105ee:	addq	%r12, %rcx
1000105f1:	movq	%rcx, 56(%r14)
1000105f5:	movb	64(%rbx), %cl
1000105f8:	movb	%cl, 64(%r14)
1000105fc:	movq	72(%rbx), %rcx
100010600:	subq	%r15, %rcx
100010603:	addq	%r12, %rcx
100010606:	movq	%rcx, 72(%r14)
10001060a:	movq	80(%rbx), %rcx
10001060e:	subq	%r15, %rcx
100010611:	addq	%r12, %rcx
100010614:	movq	%rcx, 80(%r14)
100010618:	movb	88(%rbx), %cl
10001061b:	movb	%cl, 88(%r14)
10001061f:	cmpb	$0, -44(%rbp)
100010623:	jne	0x100010629
100010625:	movq	%rax, 104(%r14)
100010629:	movb	96(%rbx), %al
10001062c:	movb	%al, 96(%r14)
100010630:	addq	$24, %rsp
100010634:	popq	%rbx
100010635:	popq	%r12
100010637:	popq	%r13
100010639:	popq	%r14
10001063b:	popq	%r15
10001063d:	popq	%rbp
10001063e:	retq
10001063f:	nop
100010640:	pushq	%rbp
100010641:	movq	%rsp, %rbp
100010644:	movzwl	24(%rdi), %eax
100010648:	testl	$496, %eax
10001064d:	je	0x10001065f
10001064f:	cmpl	$0, 28(%rdi)
100010653:	je	0x100010669
100010655:	movzbl	%r9b, %r9d
100010659:	popq	%rbp
10001065a:	jmp	0x100010c2c
10001065f:	movzbl	%r9b, %r9d
100010663:	popq	%rbp
100010664:	jmp	0x100008ba0
100010669:	movzbl	%r9b, %r9d
10001066d:	popq	%rbp
10001066e:	jmp	0x100010674
100010673:	nop
100010674:	pushq	%rbp
100010675:	movq	%rsp, %rbp
100010678:	pushq	%r15
10001067a:	pushq	%r14
10001067c:	pushq	%r13
10001067e:	pushq	%r12
100010680:	pushq	%rbx
100010681:	subq	$216, %rsp
100010688:	movl	%r8d, -60(%rbp)
10001068c:	movq	%rdx, -144(%rbp)
100010693:	xorps	%xmm0, %xmm0
100010696:	movaps	%xmm0, -96(%rbp)
10001069a:	movaps	%xmm0, -112(%rbp)
10001069e:	movaps	%xmm0, -128(%rbp)
1000106a2:	movq	40(%rdi), %rbx
1000106a6:	testq	%rbx, %rbx
1000106a9:	je	0x100010b8b
1000106af:	movl	%r9d, %r14d
1000106b2:	movq	%rcx, %r15
1000106b5:	movq	%rsi, %r13
1000106b8:	movq	%rdi, %r12
1000106bb:	leaq	-256(%rbp), %rsi
1000106c2:	movl	$0, (%rsi)
1000106c8:	movups	%xmm0, 8(%rsi)
1000106cc:	movups	%xmm0, 24(%rsi)
1000106d0:	movups	%xmm0, 40(%rsi)
1000106d4:	movups	%xmm0, 56(%rsi)
1000106d8:	movups	%xmm0, 72(%rsi)
1000106dc:	movq	$0, 85(%rsi)
1000106e4:	leaq	-128(%rbp), %rdi
1000106e8:	callq	0x1000111b4
1000106ed:	movq	-200(%rbp), %rdi
1000106f4:	testq	%rdi, %rdi
1000106f7:	je	0x100010705
1000106f9:	movq	%rdi, -192(%rbp)
100010700:	callq	0x10001266c ## symbol stub for: __ZdlPv
100010705:	movl	%r14d, -48(%rbp)
100010709:	movq	-224(%rbp), %rdi
100010710:	testq	%rdi, %rdi
100010713:	je	0x100010721
100010715:	movq	%rdi, -216(%rbp)
10001071c:	callq	0x10001266c ## symbol stub for: __ZdlPv
100010721:	movq	%r15, -152(%rbp)
100010728:	movq	-88(%rbp), %rax
10001072c:	movq	-120(%rbp), %rcx
100010730:	movq	-96(%rbp), %rdx
100010734:	leaq	(%rax,%rdx), %rsi
100010738:	decq	%rsi
10001073b:	movq	%rsi, %rax
10001073e:	shrq	%rax
100010741:	movabsq	$-4392081922311798003, %r14
10001074b:	mulq	%r14
10001074e:	shrq	$4, %rdx
100010752:	movq	(%rcx,%rdx,8), %rax
100010756:	imulq	$42, %rdx, %rdi
10001075a:	subq	%rdi, %rsi
10001075d:	shlq	$5, %rsi
100010761:	leaq	(%rsi,%rsi,2), %rsi
100010765:	movl	$0, (%rax,%rsi)
10001076c:	movq	%r13, 8(%rax,%rsi)
100010771:	movq	(%rcx,%rdx,8), %rax
100010775:	movq	%r13, 16(%rax,%rsi)
10001077a:	movq	(%rcx,%rdx,8), %rax
10001077e:	movq	-144(%rbp), %r15
100010785:	movq	%r15, 24(%rax,%rsi)
10001078a:	movq	(%rcx,%rdx,8), %rax
10001078e:	leaq	(%rax,%rsi), %rdi
100010792:	addq	$56, %rdi
100010796:	movl	32(%r12), %esi
10001079b:	callq	0x10000927a
1000107a0:	movq	%r13, -136(%rbp)
1000107a7:	subq	%r13, %r15
1000107aa:	movq	%r15, -72(%rbp)
1000107ae:	leaq	-128(%rbp), %rax
1000107b2:	movq	40(%rax), %rcx
1000107b6:	movq	8(%rax), %rsi
1000107ba:	movq	32(%rax), %rax
1000107be:	leaq	(%rcx,%rax), %rdi
1000107c2:	decq	%rdi
1000107c5:	movq	%rdi, %rax
1000107c8:	shrq	%rax
1000107cb:	mulq	%r14
1000107ce:	shrq	$4, %rdx
1000107d2:	movq	(%rsi,%rdx,8), %rax
1000107d6:	imulq	$42, %rdx, %r8
1000107da:	subq	%r8, %rdi
1000107dd:	shlq	$5, %rdi
1000107e1:	leaq	(%rdi,%rdi,2), %rdi
1000107e5:	movq	%rbx, 80(%rax,%rdi)
1000107ea:	movq	(%rsi,%rdx,8), %rax
1000107ee:	movl	-60(%rbp), %edx
1000107f1:	movl	%edx, 88(%rax,%rdi)
1000107f5:	movl	-48(%rbp), %edx
1000107f8:	movb	%dl, 92(%rax,%rdi)
1000107fc:	movq	$0, -48(%rbp)
100010804:	xorl	%ebx, %ebx
100010806:	movq	$0, -56(%rbp)
10001080e:	incl	%ebx
100010810:	testl	$4095, %ebx
100010816:	setne	%al
100010819:	movl	%ebx, %edx
10001081b:	shrl	$12, %edx
10001081e:	cmpl	-72(%rbp), %edx
100010821:	setl	%dl
100010824:	orb	%al, %dl
100010826:	je	0x100010baa
10001082c:	movq	-120(%rbp), %rsi
100010830:	movq	-96(%rbp), %rax
100010834:	addq	%rax, %rcx
100010837:	decq	%rcx
10001083a:	movq	%rcx, %rax
10001083d:	shrq	%rax
100010840:	movq	%r14, %r15
100010843:	mulq	%r14
100010846:	shrq	$4, %rdx
10001084a:	movq	(%rsi,%rdx,8), %r14
10001084e:	imulq	$42, %rdx, %rax
100010852:	subq	%rax, %rcx
100010855:	leaq	(%rcx,%rcx,2), %r13
100010859:	shlq	$5, %r13
10001085d:	leaq	(%r14,%r13), %r12
100010861:	movq	80(%r14,%r13), %rdi
100010866:	testq	%rdi, %rdi
100010869:	je	0x100010874
10001086b:	movq	(%rdi), %rax
10001086e:	movq	%r12, %rsi
100010871:	callq	*16(%rax)
100010874:	movl	(%r12), %eax
100010878:	movl	$1000, %ecx
10001087d:	addl	%ecx, %eax
10001087f:	cmpl	$9, %eax
100010882:	ja	0x100010bb1
100010888:	leaq	885(%rip), %rcx
10001088f:	movslq	(%rcx,%rax,4), %rax
100010893:	addq	%rcx, %rax
100010896:	jmpq	*%rax
100010898:	movl	-60(%rbp), %eax
10001089b:	btl	$12, %eax
10001089f:	setae	%cl
1000108a2:	testb	$32, %al
1000108a4:	sete	%dl
1000108a7:	movq	16(%r12), %rax
1000108ac:	cmpq	-136(%rbp), %rax
1000108b3:	setne	%sil
1000108b7:	orb	%dl, %sil
1000108ba:	cmpq	-144(%rbp), %rax
1000108c1:	sete	%dl
1000108c4:	cmpb	$1, %sil
1000108c8:	jne	0x1000109a5
1000108ce:	orb	%dl, %cl
1000108d0:	je	0x1000109a5
1000108d6:	subq	8(%r12), %rax
1000108db:	movq	-56(%rbp), %rcx
1000108df:	cmpq	%rax, %rcx
1000108e2:	cmovleq	%rax, %rcx
1000108e6:	testb	$1, -48(%rbp)
1000108ea:	cmoveq	%rax, %rcx
1000108ee:	cmpq	-72(%rbp), %rcx
1000108f2:	jne	0x100010ad6
1000108f8:	movq	-120(%rbp), %rsi
1000108fc:	movq	-112(%rbp), %rdi
100010900:	cmpq	%rsi, %rdi
100010903:	je	0x100010aee
100010909:	movq	-96(%rbp), %r8
10001090d:	movq	%r8, %rax
100010910:	shrq	%rax
100010913:	mulq	%r15
100010916:	movq	%rdx, %rcx
100010919:	shrq	$4, %rcx
10001091d:	imulq	$42, %rcx, %rax
100010921:	movq	%r8, %rdx
100010924:	subq	%rax, %rdx
100010927:	leaq	(%rdx,%rdx,2), %r12
10001092b:	shlq	$5, %r12
10001092f:	addq	(%rsi,%rcx,8), %r12
100010933:	addq	-88(%rbp), %r8
100010937:	movq	%r8, %rax
10001093a:	shrq	%rax
10001093d:	mulq	%r15
100010940:	shrq	$4, %rdx
100010944:	imulq	$42, %rdx, %rax
100010948:	subq	%rax, %r8
10001094b:	leaq	(%r8,%r8,2), %r14
10001094f:	shlq	$5, %r14
100010953:	addq	(%rsi,%rdx,8), %r14
100010957:	cmpq	%r14, %r12
10001095a:	je	0x100010af1
100010960:	leaq	(%rsi,%rcx,8), %r13
100010964:	movq	%r12, %rdi
100010967:	callq	0x1000091fe
10001096c:	addq	$96, %r12
100010970:	movq	%r12, %rax
100010973:	subq	(%r13), %rax
100010977:	cmpq	$4032, %rax
10001097d:	jne	0x100010987
10001097f:	movq	8(%r13), %r12
100010983:	addq	$8, %r13
100010987:	cmpq	%r14, %r12
10001098a:	jne	0x100010964
10001098c:	movq	-120(%rbp), %rsi
100010990:	movq	-112(%rbp), %rdi
100010994:	jmp	0x100010af1
100010999:	leaq	-128(%rbp), %rdi
10001099d:	movq	%r12, %rsi
1000109a0:	callq	0x10001130e
1000109a5:	leaq	-128(%rbp), %rdi
1000109a9:	callq	0x1000112ac
1000109ae:	movq	-88(%rbp), %rcx
1000109b2:	testq	%rcx, %rcx
1000109b5:	movq	%r15, %r14
1000109b8:	jne	0x10001080e
1000109be:	jmp	0x100010b5e
1000109c3:	movups	(%r12), %xmm0
1000109c8:	movups	16(%r12), %xmm1
1000109ce:	movaps	%xmm1, -240(%rbp)
1000109d5:	movaps	%xmm0, -256(%rbp)
1000109dc:	leaq	-224(%rbp), %rdi
1000109e3:	xorps	%xmm0, %xmm0
1000109e6:	movups	%xmm0, (%rdi)
1000109e9:	movq	$0, 16(%rdi)
1000109f1:	movq	32(%r12), %rsi
1000109f6:	movq	40(%r12), %rdx
1000109fb:	movq	%rdx, %rcx
1000109fe:	subq	%rsi, %rcx
100010a01:	sarq	$3, %rcx
100010a05:	movabsq	$-6148914691236517205, %rax
100010a0f:	imulq	%rax, %rcx
100010a13:	callq	0x1000098be
100010a18:	leaq	-200(%rbp), %rdi
100010a1f:	xorps	%xmm0, %xmm0
100010a22:	movups	%xmm0, (%rdi)
100010a25:	movq	$0, 16(%rdi)
100010a2d:	movq	56(%r12), %rsi
100010a32:	movq	64(%r12), %rdx
100010a37:	movq	%rdx, %rcx
100010a3a:	subq	%rsi, %rcx
100010a3d:	sarq	$4, %rcx
100010a41:	callq	0x10000992c
100010a46:	leaq	(%r14,%r13), %rax
100010a4a:	addq	$80, %rax
100010a4e:	movq	(%rax), %rcx
100010a51:	movq	5(%rax), %rax
100010a55:	leaq	-224(%rbp), %rdx
100010a5c:	movq	%rax, 53(%rdx)
100010a60:	movq	%rcx, 48(%rdx)
100010a64:	movq	80(%r12), %rdi
100010a69:	movq	(%rdi), %rax
100010a6c:	movl	$1, %esi
100010a71:	movq	%r12, %rdx
100010a74:	callq	*24(%rax)
100010a77:	movq	-176(%rbp), %rdi
100010a7e:	movq	(%rdi), %rax
100010a81:	xorl	%esi, %esi
100010a83:	leaq	-256(%rbp), %rdx
100010a8a:	callq	*24(%rax)
100010a8d:	leaq	-128(%rbp), %rdi
100010a91:	leaq	-256(%rbp), %rsi
100010a98:	callq	0x1000111b4
100010a9d:	movq	-200(%rbp), %rdi
100010aa4:	testq	%rdi, %rdi
100010aa7:	je	0x100010ab5
100010aa9:	movq	%rdi, -192(%rbp)
100010ab0:	callq	0x10001266c ## symbol stub for: __ZdlPv
100010ab5:	movq	-224(%rbp), %rdi
100010abc:	testq	%rdi, %rdi
100010abf:	je	0x1000109ae
100010ac5:	movq	%rdi, -216(%rbp)
100010acc:	callq	0x10001266c ## symbol stub for: __ZdlPv
100010ad1:	jmp	0x1000109ae
100010ad6:	movq	%rcx, -56(%rbp)
100010ada:	movb	$1, %al
100010adc:	movq	%rax, -48(%rbp)
100010ae0:	leaq	-128(%rbp), %rdi
100010ae4:	callq	0x1000112ac
100010ae9:	jmp	0x1000109ae
100010aee:	movq	%rsi, %rdi
100010af1:	movq	$0, -88(%rbp)
100010af9:	subq	%rsi, %rdi
100010afc:	sarq	$3, %rdi
100010b00:	cmpq	$3, %rdi
100010b04:	jb	0x100010b2b
100010b06:	movq	(%rsi), %rdi
100010b09:	callq	0x10001266c ## symbol stub for: __ZdlPv
100010b0e:	movq	-120(%rbp), %rsi
100010b12:	movq	-112(%rbp), %rdi
100010b16:	addq	$8, %rsi
100010b1a:	movq	%rsi, -120(%rbp)
100010b1e:	subq	%rsi, %rdi
100010b21:	sarq	$3, %rdi
100010b25:	cmpq	$2, %rdi
100010b29:	ja	0x100010b06
100010b2b:	movb	$1, %al
100010b2d:	cmpq	$1, %rdi
100010b31:	je	0x100010b44
100010b33:	movq	%rax, -48(%rbp)
100010b37:	cmpq	$2, %rdi
100010b3b:	jne	0x100010b51
100010b3d:	movl	$42, %eax
100010b42:	jmp	0x100010b4d
100010b44:	movq	%rax, -48(%rbp)
100010b48:	movl	$21, %eax
100010b4d:	movq	%rax, -96(%rbp)
100010b51:	movq	-72(%rbp), %rax
100010b55:	movq	%rax, -56(%rbp)
100010b59:	jmp	0x1000109ae
100010b5e:	testb	$1, -48(%rbp)
100010b62:	je	0x100010b8b
100010b64:	movq	-152(%rbp), %rax
100010b6b:	movq	(%rax), %rax
100010b6e:	movq	-136(%rbp), %rcx
100010b75:	movq	%rcx, (%rax)
100010b78:	movq	-56(%rbp), %rdx
100010b7c:	addq	%rcx, %rdx
100010b7f:	movq	%rdx, 8(%rax)
100010b83:	movb	$1, 16(%rax)
100010b87:	movb	$1, %bl
100010b89:	jmp	0x100010b8d
100010b8b:	xorl	%ebx, %ebx
100010b8d:	leaq	-128(%rbp), %rdi
100010b91:	callq	0x100011ca4
100010b96:	movl	%ebx, %eax
100010b98:	addq	$216, %rsp
100010b9f:	popq	%rbx
100010ba0:	popq	%r12
100010ba2:	popq	%r13
100010ba4:	popq	%r14
100010ba6:	popq	%r15
100010ba8:	popq	%rbp
100010ba9:	retq
100010baa:	callq	0x1000092ac
100010baf:	jmp	0x100010bb6
100010bb1:	callq	0x1000092f6
100010bb6:	ud2
100010bb8:	jmp	0x100010bf0
100010bba:	jmp	0x100010bdd
100010bbc:	movq	%rax, %rbx
100010bbf:	movq	-224(%rbp), %rdi
100010bc6:	testq	%rdi, %rdi
100010bc9:	je	0x100010bf3
100010bcb:	movq	%rdi, -216(%rbp)
100010bd2:	callq	0x10001266c ## symbol stub for: __ZdlPv
100010bd7:	jmp	0x100010bf3
100010bd9:	jmp	0x100010bf0
100010bdb:	jmp	0x100010bf0
100010bdd:	movq	%rax, %rbx
100010be0:	leaq	-256(%rbp), %rdi
100010be7:	callq	0x1000091fe
100010bec:	jmp	0x100010bf3
100010bee:	jmp	0x100010bf0
100010bf0:	movq	%rax, %rbx
100010bf3:	leaq	-128(%rbp), %rdi
100010bf7:	callq	0x100011ca4
100010bfc:	movq	%rbx, %rdi
100010bff:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100010c04:	xchgl	%esp, %eax
100010c05:	cld
	.byte 0xff #bad opcode
100010c07:	ljmpl	*-1375731715(%rdx)
	.byte 0xff #bad opcode
	.byte 0xff #bad opcode
100010c0f:	ljmpl	*-1375731713(%rbp)
	.byte 0xff #bad opcode
	.byte 0xff #bad opcode
100010c17:	callq	*-1426063363(%rbp)
100010c1d:	std
	.byte 0xff #bad opcode
100010c1f:	jmpq	*-1073741827(%rcx)
100010c25:	std
	.byte 0xff #bad opcode
100010c27:	ljmpl	*1442840573(%rdx)
100010c2d:	movq	%rsp, %rbp
100010c30:	pushq	%r15
100010c32:	pushq	%r14
100010c34:	pushq	%r13
100010c36:	pushq	%r12
100010c38:	pushq	%rbx
100010c39:	subq	$312, %rsp
100010c40:	movl	%r8d, -44(%rbp)
100010c44:	movq	%rsi, -104(%rbp)
100010c48:	xorps	%xmm0, %xmm0
100010c4b:	movaps	%xmm0, -80(%rbp)
100010c4f:	xorl	%r13d, %r13d
100010c52:	movq	%r13, -64(%rbp)
100010c56:	movl	$0, -224(%rbp)
100010c60:	movups	%xmm0, -216(%rbp)
100010c67:	movups	%xmm0, -200(%rbp)
100010c6e:	movups	%xmm0, -184(%rbp)
100010c75:	movups	%xmm0, -168(%rbp)
100010c7c:	movups	%xmm0, -152(%rbp)
100010c83:	movq	%r13, -139(%rbp)
100010c8a:	movq	40(%rdi), %rbx
100010c8e:	testq	%rbx, %rbx
100010c91:	je	0x1000110bf
100010c97:	movq	%rcx, %r14
100010c9a:	movq	%rdx, %r12
100010c9d:	movq	%rdi, %r15
100010ca0:	movl	%r9d, %r13d
100010ca3:	movq	%rdx, -344(%rbp)
100010caa:	movq	%rdx, -336(%rbp)
100010cb1:	movb	$0, -328(%rbp)
100010cb8:	leaq	-320(%rbp), %rsi
100010cbf:	movl	$0, (%rsi)
100010cc5:	movups	%xmm0, 8(%rsi)
100010cc9:	movups	%xmm0, 24(%rsi)
100010ccd:	movups	%xmm0, 40(%rsi)
100010cd1:	movups	%xmm0, 56(%rsi)
100010cd5:	movups	%xmm0, 72(%rsi)
100010cd9:	movq	$0, 85(%rsi)
100010ce1:	leaq	-80(%rbp), %rdi
100010ce5:	callq	0x10000916e
100010cea:	movq	-264(%rbp), %rdi
100010cf1:	testq	%rdi, %rdi
100010cf4:	je	0x100010d02
100010cf6:	movq	%rdi, -256(%rbp)
100010cfd:	callq	0x10001266c ## symbol stub for: __ZdlPv
100010d02:	movq	-288(%rbp), %rdi
100010d09:	testq	%rdi, %rdi
100010d0c:	je	0x100010d1a
100010d0e:	movq	%rdi, -280(%rbp)
100010d15:	callq	0x10001266c ## symbol stub for: __ZdlPv
100010d1a:	movq	%r14, -120(%rbp)
100010d1e:	movq	-72(%rbp), %rdi
100010d22:	movl	$0, -96(%rdi)
100010d29:	movq	-104(%rbp), %rax
100010d2d:	movq	%rax, -88(%rdi)
100010d31:	movq	%rax, -80(%rdi)
100010d35:	movq	%r12, -72(%rdi)
100010d39:	addq	$-64, %rdi
100010d3d:	movl	28(%r15), %esi
100010d41:	leaq	-344(%rbp), %rdx
100010d48:	callq	0x100009238
100010d4d:	movq	-72(%rbp), %rdi
100010d51:	addq	$-40, %rdi
100010d55:	movl	32(%r15), %esi
100010d59:	callq	0x10000927a
100010d5e:	movq	%r12, -128(%rbp)
100010d62:	subq	-104(%rbp), %r12
100010d66:	movq	%r12, -112(%rbp)
100010d6a:	leaq	-80(%rbp), %rax
100010d6e:	movq	8(%rax), %r12
100010d72:	movq	%rbx, -16(%r12)
100010d77:	movl	-44(%rbp), %eax
100010d7a:	movl	%eax, -8(%r12)
100010d7f:	movb	%r13b, -4(%r12)
100010d84:	movq	$0, -88(%rbp)
100010d8c:	movq	$0, -96(%rbp)
100010d94:	xorl	%r15d, %r15d
100010d97:	incl	%r15d
100010d9a:	testl	$4095, %r15d
100010da1:	setne	%al
100010da4:	movl	%r15d, %ecx
100010da7:	shrl	$12, %ecx
100010daa:	cmpl	-112(%rbp), %ecx
100010dad:	setl	%cl
100010db0:	orb	%al, %cl
100010db2:	je	0x100011117
100010db8:	leaq	-96(%r12), %r13
100010dbd:	movq	-16(%r12), %rdi
100010dc2:	testq	%rdi, %rdi
100010dc5:	je	0x100010dd0
100010dc7:	movq	(%rdi), %rax
100010dca:	movq	%r13, %rsi
100010dcd:	callq	*16(%rax)
100010dd0:	movl	(%r13), %eax
100010dd4:	movl	$1000, %ecx
100010dd9:	addl	%ecx, %eax
100010ddb:	cmpl	$9, %eax
100010dde:	ja	0x10001111e
100010de4:	leaq	-16(%r12), %rbx
100010de9:	leaq	924(%rip), %rcx
100010df0:	movslq	(%rcx,%rax,4), %rax
100010df4:	addq	%rcx, %rax
100010df7:	jmpq	*%rax
100010df9:	movq	-80(%r12), %r14
100010dfe:	testb	$32, -44(%rbp)
100010e02:	je	0x100010e0a
100010e04:	cmpq	-104(%rbp), %r14
100010e08:	je	0x100010e1f
100010e0a:	btl	$12, -44(%rbp)
100010e0f:	jae	0x100010f4a
100010e15:	cmpq	-128(%rbp), %r14
100010e19:	je	0x100010f4a
100010e1f:	movq	-72(%rbp), %r13
100010e23:	addq	$-96, %r13
100010e27:	movq	%r13, %rdi
100010e2a:	callq	0x1000091fe
100010e2f:	movq	%r13, -72(%rbp)
100010e33:	jmp	0x100010f37
100010e38:	movups	(%r13), %xmm0
100010e3d:	movups	16(%r13), %xmm1
100010e42:	movaps	%xmm1, -304(%rbp)
100010e49:	movaps	%xmm0, -320(%rbp)
100010e50:	leaq	-288(%rbp), %rdi
100010e57:	xorps	%xmm0, %xmm0
100010e5a:	movups	%xmm0, (%rdi)
100010e5d:	movq	$0, 16(%rdi)
100010e65:	movq	-64(%r12), %rsi
100010e6a:	movq	-56(%r12), %rdx
100010e6f:	movq	%rdx, %rcx
100010e72:	subq	%rsi, %rcx
100010e75:	sarq	$3, %rcx
100010e79:	movabsq	$-6148914691236517205, %rax
100010e83:	imulq	%rax, %rcx
100010e87:	callq	0x1000098be
100010e8c:	leaq	-264(%rbp), %rdi
100010e93:	xorps	%xmm0, %xmm0
100010e96:	movups	%xmm0, (%rdi)
100010e99:	movq	$0, 16(%rdi)
100010ea1:	movq	-40(%r12), %rsi
100010ea6:	movq	-32(%r12), %rdx
100010eab:	movq	%rdx, %rcx
100010eae:	subq	%rsi, %rcx
100010eb1:	sarq	$4, %rcx
100010eb5:	callq	0x10000992c
100010eba:	movq	(%rbx), %rax
100010ebd:	movq	5(%rbx), %rcx
100010ec1:	leaq	-288(%rbp), %rdx
100010ec8:	movq	%rcx, 53(%rdx)
100010ecc:	movq	%rax, 48(%rdx)
100010ed0:	movq	(%rbx), %rdi
100010ed3:	movq	(%rdi), %rax
100010ed6:	movl	$1, %esi
100010edb:	movq	%r13, %rdx
100010ede:	callq	*24(%rax)
100010ee1:	movq	-240(%rbp), %rdi
100010ee8:	movq	(%rdi), %rax
100010eeb:	xorl	%esi, %esi
100010eed:	leaq	-320(%rbp), %rdx
100010ef4:	callq	*24(%rax)
100010ef7:	leaq	-80(%rbp), %rdi
100010efb:	leaq	-320(%rbp), %rsi
100010f02:	callq	0x10000916e
100010f07:	movq	-264(%rbp), %rdi
100010f0e:	testq	%rdi, %rdi
100010f11:	je	0x100010f1f
100010f13:	movq	%rdi, -256(%rbp)
100010f1a:	callq	0x10001266c ## symbol stub for: __ZdlPv
100010f1f:	movq	-288(%rbp), %rdi
100010f26:	testq	%rdi, %rdi
100010f29:	je	0x100010f37
100010f2b:	movq	%rdi, -280(%rbp)
100010f32:	callq	0x10001266c ## symbol stub for: __ZdlPv
100010f37:	movq	-72(%rbp), %r12
100010f3b:	cmpq	%r12, -80(%rbp)
100010f3f:	jne	0x100010d97
100010f45:	jmp	0x100011044
100010f4a:	subq	-88(%r12), %r14
100010f4f:	testb	$1, -96(%rbp)
100010f53:	movq	-88(%rbp), %rax
100010f57:	je	0x100010f62
100010f59:	cmpq	%r14, %rax
100010f5c:	jge	0x100010fed
100010f62:	movups	(%r13), %xmm0
100010f67:	movups	16(%r13), %xmm1
100010f6c:	movaps	%xmm1, -208(%rbp)
100010f73:	movaps	%xmm0, -224(%rbp)
100010f7a:	leaq	-224(%rbp), %rax
100010f81:	cmpq	%r13, %rax
100010f84:	je	0x100010fd4
100010f86:	movq	-64(%r12), %rsi
100010f8b:	movq	-56(%r12), %rdx
100010f90:	movq	%rdx, %rcx
100010f93:	subq	%rsi, %rcx
100010f96:	sarq	$3, %rcx
100010f9a:	movabsq	$-6148914691236517205, %rax
100010fa4:	imulq	%rax, %rcx
100010fa8:	leaq	-192(%rbp), %rdi
100010faf:	callq	0x100011e24
100010fb4:	movq	-40(%r12), %rsi
100010fb9:	movq	-32(%r12), %rdx
100010fbe:	movq	%rdx, %rcx
100010fc1:	subq	%rsi, %rcx
100010fc4:	sarq	$4, %rcx
100010fc8:	leaq	-168(%rbp), %rdi
100010fcf:	callq	0x100011fb2
100010fd4:	movq	(%rbx), %rax
100010fd7:	movq	5(%rbx), %rcx
100010fdb:	leaq	-192(%rbp), %rdx
100010fe2:	movq	%rcx, 53(%rdx)
100010fe6:	movq	%rax, 48(%rdx)
100010fea:	movq	%r14, %rax
100010fed:	movq	-72(%rbp), %r13
100010ff1:	cmpq	-112(%rbp), %rax
100010ff5:	jne	0x10001100e
100010ff7:	movq	-80(%rbp), %rbx
100010ffb:	cmpq	%rbx, %r13
100010ffe:	je	0x10001102d
100011000:	addq	$-96, %r13
100011004:	movq	%r13, %rdi
100011007:	callq	0x1000091fe
10001100c:	jmp	0x100010ffb
10001100e:	movq	%rax, -88(%rbp)
100011012:	addq	$-96, %r13
100011016:	movq	%r13, %rdi
100011019:	callq	0x1000091fe
10001101e:	movq	%r13, -72(%rbp)
100011022:	movb	$1, %al
100011024:	movq	%rax, -96(%rbp)
100011028:	jmp	0x100010f37
10001102d:	movq	%rbx, -72(%rbp)
100011031:	movb	$1, %al
100011033:	movq	%rax, -96(%rbp)
100011037:	movq	-112(%rbp), %rax
10001103b:	movq	%rax, -88(%rbp)
10001103f:	jmp	0x100010f37
100011044:	testb	$1, -96(%rbp)
100011048:	je	0x1000110bc
10001104a:	movq	-120(%rbp), %rax
10001104e:	movq	(%rax), %rax
100011051:	movq	-104(%rbp), %rcx
100011055:	movq	%rcx, (%rax)
100011058:	movq	-88(%rbp), %rdx
10001105c:	addq	%rcx, %rdx
10001105f:	movq	%rdx, 8(%rax)
100011063:	movb	$1, 16(%rax)
100011067:	movq	-192(%rbp), %rcx
10001106e:	movq	-184(%rbp), %rdx
100011075:	subq	%rcx, %rdx
100011078:	je	0x1000110b7
10001107a:	sarq	$3, %rdx
10001107e:	movabsq	$-6148914691236517205, %rsi
100011088:	imulq	%rsi, %rdx
10001108c:	addq	$16, %rcx
100011090:	movl	$1, %esi
100011095:	movl	%esi, %edi
100011097:	leaq	(%rdi,%rdi,2), %r8
10001109b:	movups	-16(%rcx), %xmm0
10001109f:	movups	%xmm0, (%rax,%r8,8)
1000110a4:	movb	(%rcx), %r9b
1000110a7:	movb	%r9b, 16(%rax,%r8,8)
1000110ac:	addq	$24, %rcx
1000110b0:	incl	%esi
1000110b2:	cmpq	%rdi, %rdx
1000110b5:	ja	0x100011095
1000110b7:	movb	$1, %r13b
1000110ba:	jmp	0x1000110bf
1000110bc:	xorl	%r13d, %r13d
1000110bf:	movq	-168(%rbp), %rdi
1000110c6:	testq	%rdi, %rdi
1000110c9:	je	0x1000110d7
1000110cb:	movq	%rdi, -160(%rbp)
1000110d2:	callq	0x10001266c ## symbol stub for: __ZdlPv
1000110d7:	movq	-192(%rbp), %rdi
1000110de:	testq	%rdi, %rdi
1000110e1:	je	0x1000110ef
1000110e3:	movq	%rdi, -184(%rbp)
1000110ea:	callq	0x10001266c ## symbol stub for: __ZdlPv
1000110ef:	leaq	-80(%rbp), %rax
1000110f3:	leaq	-224(%rbp), %rdi
1000110fa:	movq	%rax, (%rdi)
1000110fd:	callq	0x1000099c8
100011102:	movl	%r13d, %eax
100011105:	addq	$312, %rsp
10001110c:	popq	%rbx
10001110d:	popq	%r12
10001110f:	popq	%r13
100011111:	popq	%r14
100011113:	popq	%r15
100011115:	popq	%rbp
100011116:	retq
100011117:	callq	0x1000092ac
10001111c:	jmp	0x100011123
10001111e:	callq	0x1000092f6
100011123:	ud2
100011125:	jmp	0x10001114a
100011127:	jmp	0x10001115d
100011129:	jmp	0x10001115d
10001112b:	jmp	0x10001115d
10001112d:	movq	%rax, %rbx
100011130:	movq	-288(%rbp), %rdi
100011137:	testq	%rdi, %rdi
10001113a:	je	0x100011160
10001113c:	movq	%rdi, -280(%rbp)
100011143:	callq	0x10001266c ## symbol stub for: __ZdlPv
100011148:	jmp	0x100011160
10001114a:	movq	%rax, %rbx
10001114d:	leaq	-320(%rbp), %rdi
100011154:	callq	0x1000091fe
100011159:	jmp	0x100011160
10001115b:	jmp	0x10001115d
10001115d:	movq	%rax, %rbx
100011160:	leaq	-224(%rbp), %r14
100011167:	movq	%r14, %rdi
10001116a:	callq	0x1000091fe
10001116f:	leaq	-80(%rbp), %rax
100011173:	movq	%rax, (%r14)
100011176:	leaq	-224(%rbp), %rdi
10001117d:	callq	0x1000099c8
100011182:	movq	%rbx, %rdi
100011185:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
10001118a:	nop
10001118c:	insl	%dx, %es:(%rdi)
10001118d:	cld
	.byte 0xff #bad opcode
10001118f:	callq	*-1828716545(%rdx)
	.byte 0xff #bad opcode
	.byte 0xff #bad opcode
100011197:	callq	*-1828716545(%rdx)
	.byte 0xff #bad opcode
	.byte 0xff #bad opcode
10001119f:	ljmpl	*-1409286147(%rbx)
1000111a5:	std
	.byte 0xff #bad opcode
1000111a7:	callq	*-1392508932(%rbx)
1000111ad:	cld
	.byte 0xff #bad opcode
1000111af:	ljmpl	*1442840573(%rbx)
1000111b5:	movq	%rsp, %rbp
1000111b8:	pushq	%r14
1000111ba:	pushq	%rbx
1000111bb:	movq	%rsi, %r14
1000111be:	movq	%rdi, %rbx
1000111c1:	movq	8(%rdi), %rcx
1000111c5:	movq	16(%rdi), %rax
1000111c9:	movq	%rax, %rdx
1000111cc:	subq	%rcx, %rdx
1000111cf:	sarq	$3, %rdx
1000111d3:	imulq	$42, %rdx, %rdx
1000111d7:	decq	%rdx
1000111da:	xorl	%edi, %edi
1000111dc:	cmpq	%rcx, %rax
1000111df:	cmovneq	%rdx, %rdi
1000111e3:	movq	40(%rbx), %rsi
1000111e7:	addq	32(%rbx), %rsi
1000111eb:	cmpq	%rsi, %rdi
1000111ee:	jne	0x100011204
1000111f0:	movq	%rbx, %rdi
1000111f3:	callq	0x1000113fc
1000111f8:	movq	8(%rbx), %rcx
1000111fc:	movq	32(%rbx), %rsi
100011200:	addq	40(%rbx), %rsi
100011204:	movq	%rsi, %rax
100011207:	shrq	%rax
10001120a:	movabsq	$-4392081922311798003, %rdx
100011214:	mulq	%rdx
100011217:	shrq	$4, %rdx
10001121b:	movq	(%rcx,%rdx,8), %rax
10001121f:	imulq	$42, %rdx, %rcx
100011223:	subq	%rcx, %rsi
100011226:	leaq	(%rsi,%rsi,2), %rcx
10001122a:	shlq	$5, %rcx
10001122e:	movups	(%r14), %xmm0
100011232:	movups	16(%r14), %xmm1
100011237:	movups	%xmm1, 16(%rax,%rcx)
10001123c:	movups	%xmm0, (%rax,%rcx)
100011240:	xorps	%xmm0, %xmm0
100011243:	movups	%xmm0, 32(%rax,%rcx)
100011248:	xorl	%edx, %edx
10001124a:	movq	%rdx, 48(%rax,%rcx)
10001124f:	movups	32(%r14), %xmm1
100011254:	movups	%xmm1, 32(%rax,%rcx)
100011259:	movq	48(%r14), %rsi
10001125d:	movq	%rsi, 48(%rax,%rcx)
100011262:	movq	%rdx, 48(%r14)
100011266:	movups	%xmm0, 32(%r14)
10001126b:	movq	%rdx, 72(%rax,%rcx)
100011270:	movups	%xmm0, 56(%rax,%rcx)
100011275:	movups	56(%r14), %xmm1
10001127a:	movups	%xmm1, 56(%rax,%rcx)
10001127f:	movq	72(%r14), %rsi
100011283:	movq	%rsi, 72(%rax,%rcx)
100011288:	movq	%rdx, 72(%r14)
10001128c:	movups	%xmm0, 56(%r14)
100011291:	movq	80(%r14), %rdx
100011295:	movq	85(%r14), %rsi
100011299:	movq	%rsi, 85(%rax,%rcx)
10001129e:	movq	%rdx, 80(%rax,%rcx)
1000112a3:	incq	40(%rbx)
1000112a7:	popq	%rbx
1000112a8:	popq	%r14
1000112aa:	popq	%rbp
1000112ab:	retq
1000112ac:	pushq	%rbp
1000112ad:	movq	%rsp, %rbp
1000112b0:	pushq	%rbx
1000112b1:	pushq	%rax
1000112b2:	movq	%rdi, %rbx
1000112b5:	movq	40(%rdi), %rax
1000112b9:	movq	8(%rdi), %rcx
1000112bd:	movq	32(%rdi), %rdx
1000112c1:	leaq	(%rax,%rdx), %rsi
1000112c5:	decq	%rsi
1000112c8:	movq	%rsi, %rax
1000112cb:	shrq	%rax
1000112ce:	movabsq	$-4392081922311798003, %rdx
1000112d8:	mulq	%rdx
1000112db:	shrq	$4, %rdx
1000112df:	imulq	$42, %rdx, %rax
1000112e3:	subq	%rax, %rsi
1000112e6:	leaq	(%rsi,%rsi,2), %rdi
1000112ea:	shlq	$5, %rdi
1000112ee:	addq	(%rcx,%rdx,8), %rdi
1000112f2:	callq	0x1000091fe
1000112f7:	decq	40(%rbx)
1000112fb:	movq	%rbx, %rdi
1000112fe:	movl	$1, %esi
100011303:	addq	$8, %rsp
100011307:	popq	%rbx
100011308:	popq	%rbp
100011309:	jmp	0x100011a02
10001130e:	pushq	%rbp
10001130f:	movq	%rsp, %rbp
100011312:	pushq	%r14
100011314:	pushq	%rbx
100011315:	movq	%rsi, %r14
100011318:	movq	%rdi, %rbx
10001131b:	movq	32(%rdi), %rsi
10001131f:	testq	%rsi, %rsi
100011322:	jne	0x100011330
100011324:	movq	%rbx, %rdi
100011327:	callq	0x100011a6c
10001132c:	movq	32(%rbx), %rsi
100011330:	movq	%rsi, %rax
100011333:	shrq	%rax
100011336:	movabsq	$-4392081922311798003, %rcx
100011340:	mulq	%rcx
100011343:	movq	8(%rbx), %rcx
100011347:	shrq	$4, %rdx
10001134b:	imulq	$42, %rdx, %rax
10001134f:	subq	%rax, %rsi
100011352:	movq	(%rcx,%rdx,8), %rdi
100011356:	leaq	(%rsi,%rsi,2), %rsi
10001135a:	shlq	$5, %rsi
10001135e:	addq	%rdi, %rsi
100011361:	xorl	%eax, %eax
100011363:	cmpq	%rcx, 16(%rbx)
100011367:	cmovneq	%rsi, %rax
10001136b:	cmpq	%rdi, %rax
10001136e:	jne	0x10001137a
100011370:	movl	$4032, %eax
100011375:	addq	-8(%rcx,%rdx,8), %rax
10001137a:	movups	(%r14), %xmm0
10001137e:	movups	16(%r14), %xmm1
100011383:	movups	%xmm1, -80(%rax)
100011387:	movups	%xmm0, -96(%rax)
10001138b:	xorps	%xmm0, %xmm0
10001138e:	movups	%xmm0, -64(%rax)
100011392:	xorl	%ecx, %ecx
100011394:	movq	%rcx, -48(%rax)
100011398:	movups	32(%r14), %xmm1
10001139d:	movups	%xmm1, -64(%rax)
1000113a1:	movq	48(%r14), %rdx
1000113a5:	movq	%rdx, -48(%rax)
1000113a9:	movq	%rcx, 48(%r14)
1000113ad:	movups	%xmm0, 32(%r14)
1000113b2:	movq	%rcx, -24(%rax)
1000113b6:	movups	%xmm0, -40(%rax)
1000113ba:	movups	56(%r14), %xmm1
1000113bf:	movups	%xmm1, -40(%rax)
1000113c3:	movq	72(%r14), %rdx
1000113c7:	movq	%rdx, -24(%rax)
1000113cb:	movq	%rcx, 72(%r14)
1000113cf:	movups	%xmm0, 56(%r14)
1000113d4:	movq	80(%r14), %rcx
1000113d8:	movq	85(%r14), %rdx
1000113dc:	movq	%rdx, -11(%rax)
1000113e0:	movq	%rcx, -16(%rax)
1000113e4:	movdqu	32(%rbx), %xmm0
1000113e9:	paddq	9919(%rip), %xmm0
1000113f1:	movdqu	%xmm0, 32(%rbx)
1000113f6:	popq	%rbx
1000113f7:	popq	%r14
1000113f9:	popq	%rbp
1000113fa:	retq
1000113fb:	nop
1000113fc:	pushq	%rbp
1000113fd:	movq	%rsp, %rbp
100011400:	pushq	%r15
100011402:	pushq	%r14
100011404:	pushq	%r12
100011406:	pushq	%rbx
100011407:	subq	$64, %rsp
10001140b:	movq	%rdi, %rbx
10001140e:	movq	32(%rdi), %rax
100011412:	cmpq	$42, %rax
100011416:	jb	0x100011443
100011418:	addq	$-42, %rax
10001141c:	movq	%rax, 32(%rbx)
100011420:	movq	8(%rbx), %rax
100011424:	movq	(%rax), %rcx
100011427:	leaq	-80(%rbp), %rsi
10001142b:	movq	%rcx, (%rsi)
10001142e:	addq	$8, %rax
100011432:	movq	%rax, 8(%rbx)
100011436:	movq	%rbx, %rdi
100011439:	callq	0x1000115d4
10001143e:	jmp	0x10001154d
100011443:	movq	(%rbx), %rax
100011446:	movq	16(%rbx), %rsi
10001144a:	movq	%rsi, %r14
10001144d:	subq	8(%rbx), %r14
100011451:	movq	24(%rbx), %rdx
100011455:	movq	%rdx, %rcx
100011458:	subq	%rax, %rcx
10001145b:	cmpq	%rcx, %r14
10001145e:	jae	0x100011487
100011460:	movl	$4032, %edi
100011465:	cmpq	%rsi, %rdx
100011468:	je	0x10001155a
10001146e:	callq	0x100012678 ## symbol stub for: __Znwm
100011473:	leaq	-80(%rbp), %rsi
100011477:	movq	%rax, (%rsi)
10001147a:	movq	%rbx, %rdi
10001147d:	callq	0x1000115d4
100011482:	jmp	0x10001154d
100011487:	sarq	$2, %rcx
10001148b:	cmpq	%rax, %rdx
10001148e:	movl	$1, %esi
100011493:	cmovneq	%rcx, %rsi
100011497:	movq	%rbx, -48(%rbp)
10001149b:	movq	%rbx, %rdi
10001149e:	callq	0x100006e94
1000114a3:	movq	%rax, -80(%rbp)
1000114a7:	addq	%rax, %r14
1000114aa:	movq	%r14, -64(%rbp)
1000114ae:	movq	%r14, -72(%rbp)
1000114b2:	leaq	(%rax,%rdx,8), %rax
1000114b6:	movq	%rax, -56(%rbp)
1000114ba:	movl	$4032, %edi
1000114bf:	callq	0x100012678 ## symbol stub for: __Znwm
1000114c4:	movq	%rax, %r14
1000114c7:	leaq	-88(%rbp), %rsi
1000114cb:	movq	%rax, (%rsi)
1000114ce:	leaq	-80(%rbp), %rdi
1000114d2:	callq	0x1000117ea
1000114d7:	movq	16(%rbx), %r14
1000114db:	movq	$-7, %r12
1000114e2:	subq	%r14, %r12
1000114e5:	leaq	-80(%rbp), %r15
1000114e9:	movq	8(%rbx), %rax
1000114ed:	cmpq	%rax, %r14
1000114f0:	je	0x100011507
1000114f2:	addq	$-8, %r14
1000114f6:	addq	$8, %r12
1000114fa:	movq	%r15, %rdi
1000114fd:	movq	%r14, %rsi
100011500:	callq	0x1000118f6
100011505:	jmp	0x1000114e9
100011507:	movq	(%rbx), %rdi
10001150a:	movaps	-80(%rbp), %xmm0
10001150e:	movq	%rdi, -80(%rbp)
100011512:	movups	%xmm0, (%rbx)
100011515:	movq	%rax, -72(%rbp)
100011519:	movaps	-64(%rbp), %xmm0
10001151d:	movq	16(%rbx), %rax
100011521:	movups	16(%rbx), %xmm1
100011525:	movups	%xmm0, 16(%rbx)
100011529:	movaps	%xmm1, -64(%rbp)
10001152d:	cmpq	%rax, %r14
100011530:	je	0x100011543
100011532:	addq	%rax, %r12
100011535:	negq	%r12
100011538:	andq	$-8, %r12
10001153c:	addq	%rax, %r12
10001153f:	movq	%r12, -64(%rbp)
100011543:	testq	%rdi, %rdi
100011546:	je	0x10001154d
100011548:	callq	0x10001266c ## symbol stub for: __ZdlPv
10001154d:	addq	$64, %rsp
100011551:	popq	%rbx
100011552:	popq	%r12
100011554:	popq	%r14
100011556:	popq	%r15
100011558:	popq	%rbp
100011559:	retq
10001155a:	callq	0x100012678 ## symbol stub for: __Znwm
10001155f:	leaq	-80(%rbp), %r14
100011563:	movq	%rax, (%r14)
100011566:	movq	%rbx, %rdi
100011569:	movq	%r14, %rsi
10001156c:	callq	0x1000116e0
100011571:	movq	8(%rbx), %rax
100011575:	movq	(%rax), %rcx
100011578:	movq	%rcx, (%r14)
10001157b:	addq	$8, %rax
10001157f:	movq	%rax, 8(%rbx)
100011583:	leaq	-80(%rbp), %rsi
100011587:	jmp	0x100011436
10001158c:	movq	%rax, %rbx
10001158f:	movq	%r14, %rdi
100011592:	callq	0x10001266c ## symbol stub for: __ZdlPv
100011597:	jmp	0x10001159e
100011599:	jmp	0x10001159b
10001159b:	movq	%rax, %rbx
10001159e:	movq	-72(%rbp), %rax
1000115a2:	movq	-64(%rbp), %rcx
1000115a6:	cmpq	%rax, %rcx
1000115a9:	je	0x1000115bd
1000115ab:	subq	%rcx, %rax
1000115ae:	addq	$7, %rax
1000115b2:	andq	$-8, %rax
1000115b6:	addq	%rcx, %rax
1000115b9:	movq	%rax, -64(%rbp)
1000115bd:	movq	-80(%rbp), %rdi
1000115c1:	testq	%rdi, %rdi
1000115c4:	je	0x1000115cb
1000115c6:	callq	0x10001266c ## symbol stub for: __ZdlPv
1000115cb:	movq	%rbx, %rdi
1000115ce:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
1000115d3:	nop
1000115d4:	pushq	%rbp
1000115d5:	movq	%rsp, %rbp
1000115d8:	pushq	%r15
1000115da:	pushq	%r14
1000115dc:	pushq	%r13
1000115de:	pushq	%r12
1000115e0:	pushq	%rbx
1000115e1:	pushq	%rax
1000115e2:	movq	%rsi, %r14
1000115e5:	movq	%rdi, %rbx
1000115e8:	movq	16(%rdi), %r15
1000115ec:	cmpq	24(%rdi), %r15
1000115f0:	jne	0x1000116c5
1000115f6:	movq	(%rbx), %rax
1000115f9:	movq	8(%rbx), %rsi
1000115fd:	movq	%rsi, %rcx
100011600:	subq	%rax, %rcx
100011603:	jbe	0x10001164f
100011605:	sarq	$3, %rcx
100011609:	leaq	1(%rcx), %rax
10001160d:	shrq	$63, %rax
100011611:	addq	%rcx, %rax
100011614:	incq	%rax
100011617:	sarq	%rax
10001161a:	movq	%rax, %r13
10001161d:	negq	%r13
100011620:	shlq	$3, %rax
100011624:	movq	%rsi, %r12
100011627:	subq	%rax, %r12
10001162a:	subq	%rsi, %r15
10001162d:	je	0x10001163e
10001162f:	movq	%r12, %rdi
100011632:	movq	%r15, %rdx
100011635:	callq	0x100012744 ## symbol stub for: _memmove
10001163a:	movq	8(%rbx), %rsi
10001163e:	addq	%r12, %r15
100011641:	movq	%r15, 16(%rbx)
100011645:	leaq	(%rsi,%r13,8), %rax
100011649:	movq	%rax, 8(%rbx)
10001164d:	jmp	0x1000116c5
10001164f:	movq	%r15, %rcx
100011652:	subq	%rax, %rcx
100011655:	sarq	$2, %rcx
100011659:	cmpq	%rax, %r15
10001165c:	movl	$1, %r15d
100011662:	cmovneq	%rcx, %r15
100011666:	movq	%rbx, %rdi
100011669:	movq	%r15, %rsi
10001166c:	callq	0x100006e94
100011671:	andq	$-4, %r15
100011675:	leaq	(%rax,%r15,2), %rsi
100011679:	leaq	(%rax,%rdx,8), %rcx
10001167d:	movq	8(%rbx), %rdx
100011681:	movq	16(%rbx), %rdi
100011685:	movq	%rsi, %r15
100011688:	subq	%rdx, %rdi
10001168b:	je	0x1000116a5
10001168d:	leaq	(%rdi,%rsi), %r15
100011691:	xorl	%r8d, %r8d
100011694:	movq	(%rdx,%r8), %r9
100011698:	movq	%r9, (%rsi,%r8)
10001169c:	addq	$8, %r8
1000116a0:	cmpq	%r8, %rdi
1000116a3:	jne	0x100011694
1000116a5:	movq	(%rbx), %rdi
1000116a8:	movq	%rax, (%rbx)
1000116ab:	movq	%rsi, 8(%rbx)
1000116af:	movq	%r15, 16(%rbx)
1000116b3:	movq	%rcx, 24(%rbx)
1000116b7:	testq	%rdi, %rdi
1000116ba:	je	0x1000116c5
1000116bc:	callq	0x10001266c ## symbol stub for: __ZdlPv
1000116c1:	movq	16(%rbx), %r15
1000116c5:	movq	(%r14), %rax
1000116c8:	movq	%rax, (%r15)
1000116cb:	addq	$8, 16(%rbx)
1000116d0:	addq	$8, %rsp
1000116d4:	popq	%rbx
1000116d5:	popq	%r12
1000116d7:	popq	%r13
1000116d9:	popq	%r14
1000116db:	popq	%r15
1000116dd:	popq	%rbp
1000116de:	retq
1000116df:	nop
1000116e0:	pushq	%rbp
1000116e1:	movq	%rsp, %rbp
1000116e4:	pushq	%r15
1000116e6:	pushq	%r14
1000116e8:	pushq	%r12
1000116ea:	pushq	%rbx
1000116eb:	movq	%rsi, %r14
1000116ee:	movq	%rdi, %rbx
1000116f1:	movq	8(%rdi), %rsi
1000116f5:	cmpq	(%rdi), %rsi
1000116f8:	je	0x100011702
1000116fa:	movq	%rsi, %r15
1000116fd:	jmp	0x1000117d4
100011702:	movq	16(%rbx), %rax
100011706:	movq	24(%rbx), %rcx
10001170a:	cmpq	%rcx, %rax
10001170d:	jae	0x100011757
10001170f:	subq	%rax, %rcx
100011712:	sarq	$3, %rcx
100011716:	leaq	1(%rcx), %rdx
10001171a:	shrq	$63, %rdx
10001171e:	leaq	(%rcx,%rdx), %r12
100011722:	incq	%r12
100011725:	sarq	%r12
100011728:	leaq	(%rax,%r12,8), %r15
10001172c:	movq	%rax, %rcx
10001172f:	subq	%rsi, %rcx
100011732:	subq	%rcx, %r15
100011735:	movq	%rax, %rdx
100011738:	subq	%rsi, %rdx
10001173b:	je	0x100011749
10001173d:	movq	%r15, %rdi
100011740:	callq	0x100012744 ## symbol stub for: _memmove
100011745:	movq	16(%rbx), %rax
100011749:	movq	%r15, 8(%rbx)
10001174d:	leaq	(%rax,%r12,8), %rax
100011751:	movq	%rax, 16(%rbx)
100011755:	jmp	0x1000117d4
100011757:	movq	%rcx, %rax
10001175a:	subq	%rsi, %rax
10001175d:	sarq	$2, %rax
100011761:	cmpq	%rsi, %rcx
100011764:	movl	$1, %r15d
10001176a:	cmovneq	%rax, %r15
10001176e:	movq	%rbx, %rdi
100011771:	movq	%r15, %rsi
100011774:	callq	0x100006e94
100011779:	leaq	6(,%r15,2), %r15
100011781:	andq	$-8, %r15
100011785:	addq	%rax, %r15
100011788:	leaq	(%rax,%rdx,8), %rcx
10001178c:	movq	8(%rbx), %rsi
100011790:	movq	16(%rbx), %rdi
100011794:	movq	%r15, %rdx
100011797:	subq	%rsi, %rdi
10001179a:	je	0x1000117b4
10001179c:	leaq	(%rdi,%r15), %rdx
1000117a0:	xorl	%r8d, %r8d
1000117a3:	movq	(%rsi,%r8), %r9
1000117a7:	movq	%r9, (%r15,%r8)
1000117ab:	addq	$8, %r8
1000117af:	cmpq	%r8, %rdi
1000117b2:	jne	0x1000117a3
1000117b4:	movq	(%rbx), %rdi
1000117b7:	movq	%rax, (%rbx)
1000117ba:	movq	%r15, 8(%rbx)
1000117be:	movq	%rdx, 16(%rbx)
1000117c2:	movq	%rcx, 24(%rbx)
1000117c6:	testq	%rdi, %rdi
1000117c9:	je	0x1000117d4
1000117cb:	callq	0x10001266c ## symbol stub for: __ZdlPv
1000117d0:	movq	8(%rbx), %r15
1000117d4:	movq	(%r14), %rax
1000117d7:	movq	%rax, -8(%r15)
1000117db:	addq	$-8, 8(%rbx)
1000117e0:	popq	%rbx
1000117e1:	popq	%r12
1000117e3:	popq	%r14
1000117e5:	popq	%r15
1000117e7:	popq	%rbp
1000117e8:	retq
1000117e9:	nop
1000117ea:	pushq	%rbp
1000117eb:	movq	%rsp, %rbp
1000117ee:	pushq	%r15
1000117f0:	pushq	%r14
1000117f2:	pushq	%r13
1000117f4:	pushq	%r12
1000117f6:	pushq	%rbx
1000117f7:	pushq	%rax
1000117f8:	movq	%rsi, %r14
1000117fb:	movq	%rdi, %rbx
1000117fe:	movq	16(%rdi), %r15
100011802:	cmpq	24(%rdi), %r15
100011806:	jne	0x1000118dc
10001180c:	movq	(%rbx), %rax
10001180f:	movq	8(%rbx), %rsi
100011813:	movq	%rsi, %rcx
100011816:	subq	%rax, %rcx
100011819:	jbe	0x100011865
10001181b:	sarq	$3, %rcx
10001181f:	leaq	1(%rcx), %rax
100011823:	shrq	$63, %rax
100011827:	addq	%rcx, %rax
10001182a:	incq	%rax
10001182d:	sarq	%rax
100011830:	movq	%rax, %r13
100011833:	negq	%r13
100011836:	shlq	$3, %rax
10001183a:	movq	%rsi, %r12
10001183d:	subq	%rax, %r12
100011840:	subq	%rsi, %r15
100011843:	je	0x100011854
100011845:	movq	%r12, %rdi
100011848:	movq	%r15, %rdx
10001184b:	callq	0x100012744 ## symbol stub for: _memmove
100011850:	movq	8(%rbx), %rsi
100011854:	addq	%r12, %r15
100011857:	movq	%r15, 16(%rbx)
10001185b:	leaq	(%rsi,%r13,8), %rax
10001185f:	movq	%rax, 8(%rbx)
100011863:	jmp	0x1000118dc
100011865:	movq	%r15, %rcx
100011868:	subq	%rax, %rcx
10001186b:	sarq	$2, %rcx
10001186f:	cmpq	%rax, %r15
100011872:	movl	$1, %r15d
100011878:	cmovneq	%rcx, %r15
10001187c:	movq	32(%rbx), %rdi
100011880:	movq	%r15, %rsi
100011883:	callq	0x100006e94
100011888:	andq	$-4, %r15
10001188c:	leaq	(%rax,%r15,2), %rsi
100011890:	leaq	(%rax,%rdx,8), %rcx
100011894:	movq	8(%rbx), %rdx
100011898:	movq	16(%rbx), %rdi
10001189c:	movq	%rsi, %r15
10001189f:	subq	%rdx, %rdi
1000118a2:	je	0x1000118bc
1000118a4:	leaq	(%rdi,%rsi), %r15
1000118a8:	xorl	%r8d, %r8d
1000118ab:	movq	(%rdx,%r8), %r9
1000118af:	movq	%r9, (%rsi,%r8)
1000118b3:	addq	$8, %r8
1000118b7:	cmpq	%r8, %rdi
1000118ba:	jne	0x1000118ab
1000118bc:	movq	(%rbx), %rdi
1000118bf:	movq	%rax, (%rbx)
1000118c2:	movq	%rsi, 8(%rbx)
1000118c6:	movq	%r15, 16(%rbx)
1000118ca:	movq	%rcx, 24(%rbx)
1000118ce:	testq	%rdi, %rdi
1000118d1:	je	0x1000118dc
1000118d3:	callq	0x10001266c ## symbol stub for: __ZdlPv
1000118d8:	movq	16(%rbx), %r15
1000118dc:	movq	(%r14), %rax
1000118df:	movq	%rax, (%r15)
1000118e2:	addq	$8, 16(%rbx)
1000118e7:	addq	$8, %rsp
1000118eb:	popq	%rbx
1000118ec:	popq	%r12
1000118ee:	popq	%r13
1000118f0:	popq	%r14
1000118f2:	popq	%r15
1000118f4:	popq	%rbp
1000118f5:	retq
1000118f6:	pushq	%rbp
1000118f7:	movq	%rsp, %rbp
1000118fa:	pushq	%r15
1000118fc:	pushq	%r14
1000118fe:	pushq	%r12
100011900:	pushq	%rbx
100011901:	movq	%rsi, %r14
100011904:	movq	%rdi, %rbx
100011907:	movq	8(%rdi), %rsi
10001190b:	cmpq	(%rdi), %rsi
10001190e:	je	0x100011918
100011910:	movq	%rsi, %r15
100011913:	jmp	0x1000119eb
100011918:	movq	16(%rbx), %rax
10001191c:	movq	24(%rbx), %rcx
100011920:	cmpq	%rcx, %rax
100011923:	jae	0x10001196d
100011925:	subq	%rax, %rcx
100011928:	sarq	$3, %rcx
10001192c:	leaq	1(%rcx), %rdx
100011930:	shrq	$63, %rdx
100011934:	leaq	(%rcx,%rdx), %r12
100011938:	incq	%r12
10001193b:	sarq	%r12
10001193e:	leaq	(%rax,%r12,8), %r15
100011942:	movq	%rax, %rcx
100011945:	subq	%rsi, %rcx
100011948:	subq	%rcx, %r15
10001194b:	movq	%rax, %rdx
10001194e:	subq	%rsi, %rdx
100011951:	je	0x10001195f
100011953:	movq	%r15, %rdi
100011956:	callq	0x100012744 ## symbol stub for: _memmove
10001195b:	movq	16(%rbx), %rax
10001195f:	movq	%r15, 8(%rbx)
100011963:	leaq	(%rax,%r12,8), %rax
100011967:	movq	%rax, 16(%rbx)
10001196b:	jmp	0x1000119eb
10001196d:	movq	%rcx, %rax
100011970:	subq	%rsi, %rax
100011973:	sarq	$2, %rax
100011977:	cmpq	%rsi, %rcx
10001197a:	movl	$1, %r15d
100011980:	cmovneq	%rax, %r15
100011984:	movq	32(%rbx), %rdi
100011988:	movq	%r15, %rsi
10001198b:	callq	0x100006e94
100011990:	leaq	6(,%r15,2), %r15
100011998:	andq	$-8, %r15
10001199c:	addq	%rax, %r15
10001199f:	leaq	(%rax,%rdx,8), %rcx
1000119a3:	movq	8(%rbx), %rsi
1000119a7:	movq	16(%rbx), %rdi
1000119ab:	movq	%r15, %rdx
1000119ae:	subq	%rsi, %rdi
1000119b1:	je	0x1000119cb
1000119b3:	leaq	(%rdi,%r15), %rdx
1000119b7:	xorl	%r8d, %r8d
1000119ba:	movq	(%rsi,%r8), %r9
1000119be:	movq	%r9, (%r15,%r8)
1000119c2:	addq	$8, %r8
1000119c6:	cmpq	%r8, %rdi
1000119c9:	jne	0x1000119ba
1000119cb:	movq	(%rbx), %rdi
1000119ce:	movq	%rax, (%rbx)
1000119d1:	movq	%r15, 8(%rbx)
1000119d5:	movq	%rdx, 16(%rbx)
1000119d9:	movq	%rcx, 24(%rbx)
1000119dd:	testq	%rdi, %rdi
1000119e0:	je	0x1000119eb
1000119e2:	callq	0x10001266c ## symbol stub for: __ZdlPv
1000119e7:	movq	8(%rbx), %r15
1000119eb:	movq	(%r14), %rax
1000119ee:	movq	%rax, -8(%r15)
1000119f2:	addq	$-8, 8(%rbx)
1000119f7:	popq	%rbx
1000119f8:	popq	%r12
1000119fa:	popq	%r14
1000119fc:	popq	%r15
1000119fe:	popq	%rbp
1000119ff:	retq
100011a00:	addb	%al, (%rax)
100011a02:	pushq	%rbp
100011a03:	movq	%rsp, %rbp
100011a06:	pushq	%r14
100011a08:	pushq	%rbx
100011a09:	movq	%rdi, %rbx
100011a0c:	movq	8(%rdi), %rcx
100011a10:	movq	16(%rdi), %rax
100011a14:	movq	40(%rdi), %rdx
100011a18:	movq	%rax, %rdi
100011a1b:	subq	%rcx, %rdi
100011a1e:	sarq	$3, %rdi
100011a22:	imulq	$42, %rdi, %rdi
100011a26:	decq	%rdi
100011a29:	xorl	%r8d, %r8d
100011a2c:	cmpq	%rcx, %rax
100011a2f:	cmovneq	%rdi, %r8
100011a33:	addq	32(%rbx), %rdx
100011a37:	subq	%rdx, %r8
100011a3a:	cmpq	$84, %r8
100011a3e:	setb	%cl
100011a41:	cmpq	$42, %r8
100011a45:	setb	%r14b
100011a49:	orb	%sil, %r14b
100011a4c:	andb	%cl, %r14b
100011a4f:	jne	0x100011a5f
100011a51:	movq	-8(%rax), %rdi
100011a55:	callq	0x10001266c ## symbol stub for: __ZdlPv
100011a5a:	addq	$-8, 16(%rbx)
100011a5f:	xorb	$1, %r14b
100011a63:	movl	%r14d, %eax
100011a66:	popq	%rbx
100011a67:	popq	%r14
100011a69:	popq	%rbp
100011a6a:	retq
100011a6b:	nop
100011a6c:	pushq	%rbp
100011a6d:	movq	%rsp, %rbp
100011a70:	pushq	%r15
100011a72:	pushq	%r14
100011a74:	pushq	%rbx
100011a75:	subq	$56, %rsp
100011a79:	movq	%rdi, %rbx
100011a7c:	movq	8(%rdi), %rax
100011a80:	movq	16(%rdi), %rcx
100011a84:	movq	%rcx, %rdx
100011a87:	subq	%rax, %rdx
100011a8a:	sarq	$3, %rdx
100011a8e:	imulq	$42, %rdx, %rsi
100011a92:	decq	%rsi
100011a95:	xorl	%edi, %edi
100011a97:	movq	%rcx, %rdx
100011a9a:	subq	%rax, %rdx
100011a9d:	cmovneq	%rsi, %rdi
100011aa1:	movq	32(%rbx), %rsi
100011aa5:	movq	40(%rbx), %r8
100011aa9:	addq	%rsi, %r8
100011aac:	subq	%r8, %rdi
100011aaf:	cmpq	$42, %rdi
100011ab3:	jb	0x100011add
100011ab5:	addq	$42, %rsi
100011ab9:	movq	%rsi, 32(%rbx)
100011abd:	movq	-8(%rcx), %rax
100011ac1:	addq	$-8, %rcx
100011ac5:	leaq	-64(%rbp), %rsi
100011ac9:	movq	%rax, (%rsi)
100011acc:	movq	%rcx, 16(%rbx)
100011ad0:	movq	%rbx, %rdi
100011ad3:	callq	0x1000116e0
100011ad8:	jmp	0x100011c50
100011add:	movq	(%rbx), %rcx
100011ae0:	movq	24(%rbx), %rsi
100011ae4:	movq	%rsi, %rdi
100011ae7:	subq	%rcx, %rdi
100011aea:	cmpq	%rdi, %rdx
100011aed:	jae	0x100011b16
100011aef:	movl	$4032, %edi
100011af4:	cmpq	%rcx, %rax
100011af7:	je	0x100011bfb
100011afd:	callq	0x100012678 ## symbol stub for: __Znwm
100011b02:	leaq	-64(%rbp), %rsi
100011b06:	movq	%rax, (%rsi)
100011b09:	movq	%rbx, %rdi
100011b0c:	callq	0x1000116e0
100011b11:	jmp	0x100011c31
100011b16:	sarq	$2, %rdi
100011b1a:	cmpq	%rcx, %rsi
100011b1d:	movl	$1, %esi
100011b22:	cmovneq	%rdi, %rsi
100011b26:	movq	%rbx, -32(%rbp)
100011b2a:	movq	%rbx, %rdi
100011b2d:	callq	0x100006e94
100011b32:	movq	%rax, -64(%rbp)
100011b36:	movq	%rax, -48(%rbp)
100011b3a:	movq	%rax, -56(%rbp)
100011b3e:	leaq	(%rax,%rdx,8), %rax
100011b42:	movq	%rax, -40(%rbp)
100011b46:	movl	$4032, %edi
100011b4b:	callq	0x100012678 ## symbol stub for: __Znwm
100011b50:	movq	%rax, %r14
100011b53:	leaq	-72(%rbp), %rsi
100011b57:	movq	%rax, (%rsi)
100011b5a:	leaq	-64(%rbp), %rdi
100011b5e:	callq	0x1000117ea
100011b63:	movq	8(%rbx), %r14
100011b67:	movq	16(%rbx), %rax
100011b6b:	cmpq	%rax, %r14
100011b6e:	je	0x100011b90
100011b70:	leaq	-64(%rbp), %r15
100011b74:	movq	%r15, %rdi
100011b77:	movq	%r14, %rsi
100011b7a:	callq	0x1000117ea
100011b7f:	addq	$8, %r14
100011b83:	movq	16(%rbx), %rax
100011b87:	cmpq	%rax, %r14
100011b8a:	jne	0x100011b74
100011b8c:	movq	8(%rbx), %r14
100011b90:	movq	(%rbx), %rdi
100011b93:	movq	-56(%rbp), %rcx
100011b97:	movaps	-64(%rbp), %xmm0
100011b9b:	movq	%rdi, -64(%rbp)
100011b9f:	movups	%xmm0, (%rbx)
100011ba2:	movq	%r14, -56(%rbp)
100011ba6:	movq	24(%rbx), %rdx
100011baa:	movq	-48(%rbp), %rsi
100011bae:	subq	%rcx, %rsi
100011bb1:	movaps	-48(%rbp), %xmm0
100011bb5:	movq	%rax, -48(%rbp)
100011bb9:	movups	%xmm0, 16(%rbx)
100011bbd:	movq	%rdx, -40(%rbp)
100011bc1:	movl	$21, %ecx
100011bc6:	cmpq	$8, %rsi
100011bca:	je	0x100011bd4
100011bcc:	movq	32(%rbx), %rcx
100011bd0:	addq	$42, %rcx
100011bd4:	movq	%rcx, 32(%rbx)
100011bd8:	cmpq	%r14, %rax
100011bdb:	je	0x100011bef
100011bdd:	subq	%rax, %r14
100011be0:	addq	$7, %r14
100011be4:	andq	$-8, %r14
100011be8:	addq	%rax, %r14
100011beb:	movq	%r14, -48(%rbp)
100011bef:	testq	%rdi, %rdi
100011bf2:	je	0x100011c50
100011bf4:	callq	0x10001266c ## symbol stub for: __ZdlPv
100011bf9:	jmp	0x100011c50
100011bfb:	callq	0x100012678 ## symbol stub for: __Znwm
100011c00:	leaq	-64(%rbp), %r14
100011c04:	movq	%rax, (%r14)
100011c07:	movq	%rbx, %rdi
100011c0a:	movq	%r14, %rsi
100011c0d:	callq	0x1000115d4
100011c12:	movq	16(%rbx), %rax
100011c16:	movq	-8(%rax), %rcx
100011c1a:	addq	$-8, %rax
100011c1e:	movq	%rcx, (%r14)
100011c21:	movq	%rax, 16(%rbx)
100011c25:	leaq	-64(%rbp), %rsi
100011c29:	movq	%rbx, %rdi
100011c2c:	callq	0x1000116e0
100011c31:	movq	16(%rbx), %rcx
100011c35:	subq	8(%rbx), %rcx
100011c39:	movl	$21, %eax
100011c3e:	cmpq	$8, %rcx
100011c42:	je	0x100011c4c
100011c44:	movq	32(%rbx), %rax
100011c48:	addq	$42, %rax
100011c4c:	movq	%rax, 32(%rbx)
100011c50:	addq	$56, %rsp
100011c54:	popq	%rbx
100011c55:	popq	%r14
100011c57:	popq	%r15
100011c59:	popq	%rbp
100011c5a:	retq
100011c5b:	movq	%rax, %rbx
100011c5e:	movq	%r14, %rdi
100011c61:	callq	0x10001266c ## symbol stub for: __ZdlPv
100011c66:	jmp	0x100011c6d
100011c68:	jmp	0x100011c6a
100011c6a:	movq	%rax, %rbx
100011c6d:	movq	-56(%rbp), %rax
100011c71:	movq	-48(%rbp), %rcx
100011c75:	cmpq	%rax, %rcx
100011c78:	je	0x100011c8c
100011c7a:	subq	%rcx, %rax
100011c7d:	addq	$7, %rax
100011c81:	andq	$-8, %rax
100011c85:	addq	%rcx, %rax
100011c88:	movq	%rax, -48(%rbp)
100011c8c:	movq	-64(%rbp), %rdi
100011c90:	testq	%rdi, %rdi
100011c93:	je	0x100011c9a
100011c95:	callq	0x10001266c ## symbol stub for: __ZdlPv
100011c9a:	movq	%rbx, %rdi
100011c9d:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
100011ca2:	addb	%al, (%rax)
100011ca4:	pushq	%rbp
100011ca5:	movq	%rsp, %rbp
100011ca8:	pushq	%r15
100011caa:	pushq	%r14
100011cac:	pushq	%r13
100011cae:	pushq	%r12
100011cb0:	pushq	%rbx
100011cb1:	pushq	%rax
100011cb2:	movq	%rdi, %rbx
100011cb5:	movq	8(%rdi), %r15
100011cb9:	movq	16(%rdi), %r12
100011cbd:	cmpq	%r15, %r12
100011cc0:	je	0x100011d64
100011cc6:	movq	32(%rbx), %rsi
100011cca:	movq	%rsi, %rax
100011ccd:	shrq	%rax
100011cd0:	movabsq	$-4392081922311798003, %rdi
100011cda:	mulq	%rdi
100011cdd:	movq	%rdx, %rcx
100011ce0:	shrq	$4, %rcx
100011ce4:	imulq	$42, %rcx, %rax
100011ce8:	movq	%rsi, %rdx
100011ceb:	subq	%rax, %rdx
100011cee:	leaq	(%rdx,%rdx,2), %r14
100011cf2:	shlq	$5, %r14
100011cf6:	addq	(%r15,%rcx,8), %r14
100011cfa:	leaq	40(%rbx), %r8
100011cfe:	addq	40(%rbx), %rsi
100011d02:	movq	%rsi, %rax
100011d05:	shrq	%rax
100011d08:	mulq	%rdi
100011d0b:	shrq	$4, %rdx
100011d0f:	imulq	$42, %rdx, %rax
100011d13:	subq	%rax, %rsi
100011d16:	leaq	(%rsi,%rsi,2), %r13
100011d1a:	shlq	$5, %r13
100011d1e:	addq	(%r15,%rdx,8), %r13
100011d22:	cmpq	%r13, %r14
100011d25:	je	0x100011d6b
100011d27:	movq	%r8, -48(%rbp)
100011d2b:	leaq	(%r15,%rcx,8), %r15
100011d2f:	movq	%r14, %rdi
100011d32:	callq	0x1000091fe
100011d37:	addq	$96, %r14
100011d3b:	movq	%r14, %rax
100011d3e:	subq	(%r15), %rax
100011d41:	cmpq	$4032, %rax
100011d47:	jne	0x100011d51
100011d49:	movq	8(%r15), %r14
100011d4d:	addq	$8, %r15
100011d51:	cmpq	%r13, %r14
100011d54:	jne	0x100011d2f
100011d56:	movq	8(%rbx), %r15
100011d5a:	movq	16(%rbx), %r12
100011d5e:	movq	-48(%rbp), %r8
100011d62:	jmp	0x100011d6b
100011d64:	leaq	40(%rbx), %r8
100011d68:	movq	%r15, %r12
100011d6b:	movq	$0, (%r8)
100011d72:	movq	%r12, %rax
100011d75:	subq	%r15, %rax
100011d78:	sarq	$3, %rax
100011d7c:	cmpq	$3, %rax
100011d80:	jb	0x100011daa
100011d82:	movq	(%r15), %rdi
100011d85:	callq	0x10001266c ## symbol stub for: __ZdlPv
100011d8a:	movq	8(%rbx), %r15
100011d8e:	movq	16(%rbx), %r12
100011d92:	addq	$8, %r15
100011d96:	movq	%r15, 8(%rbx)
100011d9a:	movq	%r12, %rax
100011d9d:	subq	%r15, %rax
100011da0:	sarq	$3, %rax
100011da4:	cmpq	$2, %rax
100011da8:	ja	0x100011d82
100011daa:	cmpq	$1, %rax
100011dae:	je	0x100011dbd
100011db0:	cmpq	$2, %rax
100011db4:	jne	0x100011dd4
100011db6:	movl	$42, %eax
100011dbb:	jmp	0x100011dc2
100011dbd:	movl	$21, %eax
100011dc2:	movq	%rax, 32(%rbx)
100011dc6:	jmp	0x100011dd4
100011dc8:	movq	(%r15), %rdi
100011dcb:	callq	0x10001266c ## symbol stub for: __ZdlPv
100011dd0:	addq	$8, %r15
100011dd4:	cmpq	%r12, %r15
100011dd7:	jne	0x100011dc8
100011dd9:	movq	%rbx, %rdi
100011ddc:	addq	$8, %rsp
100011de0:	popq	%rbx
100011de1:	popq	%r12
100011de3:	popq	%r13
100011de5:	popq	%r14
100011de7:	popq	%r15
100011de9:	popq	%rbp
100011dea:	jmp	0x100011df0
100011def:	nop
100011df0:	pushq	%rbp
100011df1:	movq	%rsp, %rbp
100011df4:	movq	8(%rdi), %rax
100011df8:	movq	16(%rdi), %rcx
100011dfc:	cmpq	%rax, %rcx
100011dff:	je	0x100011e13
100011e01:	subq	%rcx, %rax
100011e04:	addq	$7, %rax
100011e08:	andq	$-8, %rax
100011e0c:	addq	%rcx, %rax
100011e0f:	movq	%rax, 16(%rdi)
100011e13:	movq	(%rdi), %rdi
100011e16:	testq	%rdi, %rdi
100011e19:	je	0x100011e21
100011e1b:	popq	%rbp
100011e1c:	jmp	0x10001266c ## symbol stub for: __ZdlPv
100011e21:	popq	%rbp
100011e22:	retq
100011e23:	nop
100011e24:	pushq	%rbp
100011e25:	movq	%rsp, %rbp
100011e28:	pushq	%r15
100011e2a:	pushq	%r14
100011e2c:	pushq	%r13
100011e2e:	pushq	%r12
100011e30:	pushq	%rbx
100011e31:	pushq	%rax
100011e32:	movq	%rcx, %r12
100011e35:	movq	%rdx, %r14
100011e38:	movq	%rsi, %r15
100011e3b:	movq	%rdi, %rbx
100011e3e:	movq	(%rdi), %rdi
100011e41:	movq	16(%rbx), %rax
100011e45:	movq	%rax, %rcx
100011e48:	subq	%rdi, %rcx
100011e4b:	sarq	$3, %rcx
100011e4f:	movabsq	$-6148914691236517205, %r13
100011e59:	imulq	%r13, %rcx
100011e5d:	cmpq	%r12, %rcx
100011e60:	jae	0x100011ee9
100011e66:	testq	%rdi, %rdi
100011e69:	je	0x100011e84
100011e6b:	movq	%rdi, 8(%rbx)
100011e6f:	callq	0x10001266c ## symbol stub for: __ZdlPv
100011e74:	xorps	%xmm0, %xmm0
100011e77:	movups	%xmm0, (%rbx)
100011e7a:	movq	$0, 16(%rbx)
100011e82:	xorl	%eax, %eax
100011e84:	movabsq	$768614336404564650, %rsi
100011e8e:	cmpq	%rsi, %r12
100011e91:	ja	0x100011fac
100011e97:	sarq	$3, %rax
100011e9b:	imulq	%r13, %rax
100011e9f:	leaq	(%rax,%rax), %rcx
100011ea3:	cmpq	%r12, %rcx
100011ea6:	cmovaq	%rcx, %r12
100011eaa:	movabsq	$384307168202282325, %rcx
100011eb4:	cmpq	%rcx, %rax
100011eb7:	cmovbq	%r12, %rsi
100011ebb:	movq	%rbx, %rdi
100011ebe:	callq	0x1000090ea
100011ec3:	movq	8(%rbx), %rax
100011ec7:	cmpq	%r14, %r15
100011eca:	je	0x100011f60
100011ed0:	movq	16(%r15), %rcx
100011ed4:	movq	%rcx, 16(%rax)
100011ed8:	movups	(%r15), %xmm0
100011edc:	movups	%xmm0, (%rax)
100011edf:	addq	$24, %r15
100011ee3:	addq	$24, %rax
100011ee7:	jmp	0x100011ec7
100011ee9:	movq	8(%rbx), %rax
100011eed:	movq	%rax, %rcx
100011ef0:	subq	%rdi, %rcx
100011ef3:	movq	%rcx, %rdx
100011ef6:	sarq	$3, %rdx
100011efa:	imulq	%r13, %rdx
100011efe:	cmpq	%r12, %rdx
100011f01:	jae	0x100011f66
100011f03:	addq	%r15, %rcx
100011f06:	cmpq	%rdi, %rax
100011f09:	je	0x100011f2f
100011f0b:	xorl	%edx, %edx
100011f0d:	leaq	(%r15,%rdx), %rsi
100011f11:	addq	$24, %rsi
100011f15:	movups	-24(%rsi), %xmm0
100011f19:	movups	%xmm0, (%rdi,%rdx)
100011f1d:	movb	-8(%rsi), %r8b
100011f21:	movb	%r8b, 16(%rdi,%rdx)
100011f26:	addq	$24, %rdx
100011f2a:	cmpq	%rcx, %rsi
100011f2d:	jne	0x100011f0d
100011f2f:	cmpq	%r14, %rcx
100011f32:	je	0x100011f96
100011f34:	subq	%rdi, %r15
100011f37:	movq	%rax, %rcx
100011f3a:	leaq	(%r15,%rcx), %rdx
100011f3e:	addq	$24, %rdx
100011f42:	movq	-8(%rdx), %rsi
100011f46:	movq	%rsi, 16(%rax)
100011f4a:	movups	-24(%rdx), %xmm0
100011f4e:	movups	%xmm0, (%rax)
100011f51:	addq	$24, %rax
100011f55:	addq	$24, %rcx
100011f59:	cmpq	%r14, %rdx
100011f5c:	jne	0x100011f3a
100011f5e:	jmp	0x100011f99
100011f60:	movq	%rax, 8(%rbx)
100011f64:	jmp	0x100011f9d
100011f66:	cmpq	%r14, %r15
100011f69:	je	0x100011f90
100011f6b:	xorl	%eax, %eax
100011f6d:	leaq	(%r15,%rax), %rcx
100011f71:	addq	$24, %rcx
100011f75:	movups	-24(%rcx), %xmm0
100011f79:	movups	%xmm0, (%rdi,%rax)
100011f7d:	movb	-8(%rcx), %dl
100011f80:	movb	%dl, 16(%rdi,%rax)
100011f84:	addq	$24, %rax
100011f88:	cmpq	%r14, %rcx
100011f8b:	jne	0x100011f6d
100011f8d:	addq	%rax, %rdi
100011f90:	movq	%rdi, 8(%rbx)
100011f94:	jmp	0x100011f9d
100011f96:	movq	%rax, %rcx
100011f99:	movq	%rcx, 8(%rbx)
100011f9d:	addq	$8, %rsp
100011fa1:	popq	%rbx
100011fa2:	popq	%r12
100011fa4:	popq	%r13
100011fa6:	popq	%r14
100011fa8:	popq	%r15
100011faa:	popq	%rbp
100011fab:	retq
100011fac:	callq	0x100009126
100011fb1:	nop
100011fb2:	pushq	%rbp
100011fb3:	movq	%rsp, %rbp
100011fb6:	pushq	%r15
100011fb8:	pushq	%r14
100011fba:	pushq	%r12
100011fbc:	pushq	%rbx
100011fbd:	movq	%rcx, %r12
100011fc0:	movq	%rdx, %r14
100011fc3:	movq	%rsi, %r15
100011fc6:	movq	%rdi, %rbx
100011fc9:	movq	(%rdi), %rdi
100011fcc:	movq	16(%rbx), %rax
100011fd0:	movq	%rax, %rcx
100011fd3:	subq	%rdi, %rcx
100011fd6:	sarq	$4, %rcx
100011fda:	cmpq	%r12, %rcx
100011fdd:	jae	0x100012055
100011fdf:	testq	%rdi, %rdi
100011fe2:	je	0x100011ffd
100011fe4:	movq	%rdi, 8(%rbx)
100011fe8:	callq	0x10001266c ## symbol stub for: __ZdlPv
100011fed:	xorps	%xmm0, %xmm0
100011ff0:	movups	%xmm0, (%rbx)
100011ff3:	movq	$0, 16(%rbx)
100011ffb:	xorl	%eax, %eax
100011ffd:	movq	%r12, %rcx
100012000:	shrq	$60, %rcx
100012004:	jne	0x100012108
10001200a:	movabsq	$1152921504606846975, %rcx
100012014:	movq	%rax, %rsi
100012017:	sarq	$3, %rsi
10001201b:	cmpq	%r12, %rsi
10001201e:	cmovbeq	%r12, %rsi
100012022:	movabsq	$9223372036854775792, %rdx
10001202c:	cmpq	%rdx, %rax
10001202f:	cmovaeq	%rcx, %rsi
100012033:	movq	%rbx, %rdi
100012036:	callq	0x100009992
10001203b:	movq	8(%rbx), %rax
10001203f:	cmpq	%r14, %r15
100012042:	je	0x1000120c0
100012044:	movups	(%r15), %xmm0
100012048:	movups	%xmm0, (%rax)
10001204b:	addq	$16, %r15
10001204f:	addq	$16, %rax
100012053:	jmp	0x10001203f
100012055:	movq	8(%rbx), %rax
100012059:	movq	%rax, %rcx
10001205c:	subq	%rdi, %rcx
10001205f:	movq	%rcx, %rdx
100012062:	sarq	$4, %rdx
100012066:	cmpq	%r12, %rdx
100012069:	jae	0x1000120c6
10001206b:	addq	%r15, %rcx
10001206e:	cmpq	%rdi, %rax
100012071:	je	0x100012097
100012073:	xorl	%edx, %edx
100012075:	leaq	(%r15,%rdx), %rsi
100012079:	addq	$16, %rsi
10001207d:	movq	-16(%rsi), %r8
100012081:	movq	%r8, (%rdi,%rdx)
100012085:	movq	-8(%rsi), %r8
100012089:	movq	%r8, 8(%rdi,%rdx)
10001208e:	addq	$16, %rdx
100012092:	cmpq	%rcx, %rsi
100012095:	jne	0x100012075
100012097:	cmpq	%r14, %rcx
10001209a:	je	0x1000120f8
10001209c:	subq	%rdi, %r15
10001209f:	movq	%rax, %rcx
1000120a2:	leaq	(%r15,%rcx), %rdx
1000120a6:	addq	$16, %rdx
1000120aa:	movups	-16(%rdx), %xmm0
1000120ae:	movups	%xmm0, (%rax)
1000120b1:	addq	$16, %rax
1000120b5:	addq	$16, %rcx
1000120b9:	cmpq	%r14, %rdx
1000120bc:	jne	0x1000120a2
1000120be:	jmp	0x1000120fb
1000120c0:	movq	%rax, 8(%rbx)
1000120c4:	jmp	0x1000120ff
1000120c6:	cmpq	%r14, %r15
1000120c9:	je	0x1000120f2
1000120cb:	xorl	%eax, %eax
1000120cd:	leaq	(%r15,%rax), %rcx
1000120d1:	addq	$16, %rcx
1000120d5:	movq	-16(%rcx), %rdx
1000120d9:	movq	%rdx, (%rdi,%rax)
1000120dd:	movq	-8(%rcx), %rdx
1000120e1:	movq	%rdx, 8(%rdi,%rax)
1000120e6:	addq	$16, %rax
1000120ea:	cmpq	%r14, %rcx
1000120ed:	jne	0x1000120cd
1000120ef:	addq	%rax, %rdi
1000120f2:	movq	%rdi, 8(%rbx)
1000120f6:	jmp	0x1000120ff
1000120f8:	movq	%rax, %rcx
1000120fb:	movq	%rcx, 8(%rbx)
1000120ff:	popq	%rbx
100012100:	popq	%r12
100012102:	popq	%r14
100012104:	popq	%r15
100012106:	popq	%rbp
100012107:	retq
100012108:	callq	0x100009880
10001210d:	nop
10001210e:	pushq	%rbp
10001210f:	movq	%rsp, %rbp
100012112:	movq	(%rdi), %rcx
100012115:	movq	8(%rdi), %rax
100012119:	subq	%rcx, %rax
10001211c:	sarq	$3, %rax
100012120:	movabsq	$-6148914691236517205, %rdx
10001212a:	imulq	%rax, %rdx
10001212e:	movq	%rsi, %rax
100012131:	subq	%rdx, %rax
100012134:	jbe	0x10001213f
100012136:	movq	%rax, %rsi
100012139:	popq	%rbp
10001213a:	jmp	0x100012150
10001213f:	jae	0x10001214d
100012141:	leaq	(%rsi,%rsi,2), %rax
100012145:	leaq	(%rcx,%rax,8), %rax
100012149:	movq	%rax, 8(%rdi)
10001214d:	popq	%rbp
10001214e:	retq
10001214f:	nop
100012150:	pushq	%rbp
100012151:	movq	%rsp, %rbp
100012154:	pushq	%r15
100012156:	pushq	%r14
100012158:	pushq	%rbx
100012159:	pushq	%rax
10001215a:	movq	%rsi, %r14
10001215d:	movq	%rdi, %rbx
100012160:	movq	8(%rdi), %r15
100012164:	movq	16(%rdi), %rax
100012168:	movq	%rax, %rdx
10001216b:	subq	%r15, %rdx
10001216e:	sarq	$3, %rdx
100012172:	movabsq	$-6148914691236517205, %rcx
10001217c:	imulq	%rcx, %rdx
100012180:	cmpq	%rsi, %rdx
100012183:	jae	0x1000121e0
100012185:	movabsq	$768614336404564650, %rsi
10001218f:	movq	(%rbx), %rdi
100012192:	subq	%rdi, %r15
100012195:	sarq	$3, %r15
100012199:	imulq	%rcx, %r15
10001219d:	leaq	(%r15,%r14), %rdx
1000121a1:	cmpq	%rsi, %rdx
1000121a4:	ja	0x1000122b2
1000121aa:	subq	%rdi, %rax
1000121ad:	sarq	$3, %rax
1000121b1:	imulq	%rcx, %rax
1000121b5:	leaq	(%rax,%rax), %rcx
1000121b9:	cmpq	%rdx, %rcx
1000121bc:	cmovaq	%rcx, %rdx
1000121c0:	movabsq	$384307168202282325, %rcx
1000121ca:	cmpq	%rcx, %rax
1000121cd:	cmovbq	%rdx, %rsi
1000121d1:	testq	%rsi, %rsi
1000121d4:	je	0x10001221a
1000121d6:	movq	%rbx, %rdi
1000121d9:	callq	0x100009136
1000121de:	jmp	0x10001221e
1000121e0:	testq	%r14, %r14
1000121e3:	je	0x100012211
1000121e5:	leaq	(%r14,%r14,2), %rax
1000121e9:	leaq	(%r15,%rax,8), %rax
1000121ed:	shlq	$3, %r14
1000121f1:	leaq	(%r14,%r14,2), %rcx
1000121f5:	xorl	%edx, %edx
1000121f7:	xorps	%xmm0, %xmm0
1000121fa:	movups	%xmm0, (%r15,%rdx)
1000121ff:	movb	$0, 16(%r15,%rdx)
100012205:	addq	$24, %rdx
100012209:	cmpq	%rdx, %rcx
10001220c:	jne	0x1000121fa
10001220e:	movq	%rax, %r15
100012211:	movq	%r15, 8(%rbx)
100012215:	jmp	0x1000122a7
10001221a:	xorl	%eax, %eax
10001221c:	xorl	%edx, %edx
10001221e:	leaq	(%r15,%r15,2), %rcx
100012222:	leaq	(%rax,%rcx,8), %rsi
100012226:	shlq	$3, %r14
10001222a:	leaq	(%r14,%r14,2), %rdi
10001222e:	leaq	(%rsi,%rdi), %rcx
100012232:	xorl	%r8d, %r8d
100012235:	xorps	%xmm0, %xmm0
100012238:	movups	%xmm0, (%rsi,%r8)
10001223d:	movb	$0, 16(%rsi,%r8)
100012243:	addq	$24, %r8
100012247:	cmpq	%r8, %rdi
10001224a:	jne	0x100012238
10001224c:	leaq	(%rdx,%rdx,2), %rdx
100012250:	leaq	(%rax,%rdx,8), %rax
100012254:	movq	(%rbx), %rdi
100012257:	movq	8(%rbx), %r8
10001225b:	movq	%rdi, %rdx
10001225e:	subq	%r8, %rdx
100012261:	leaq	(%rsi,%rdx), %rdx
100012265:	je	0x100012288
100012267:	movq	%rdx, %rsi
10001226a:	movq	16(%rdi), %r9
10001226e:	movq	%r9, 16(%rsi)
100012272:	movups	(%rdi), %xmm0
100012275:	movups	%xmm0, (%rsi)
100012278:	addq	$24, %rdi
10001227c:	addq	$24, %rsi
100012280:	cmpq	%r8, %rdi
100012283:	jne	0x10001226a
100012285:	movq	(%rbx), %rdi
100012288:	movq	%rdx, (%rbx)
10001228b:	movq	%rcx, 8(%rbx)
10001228f:	movq	%rax, 16(%rbx)
100012293:	testq	%rdi, %rdi
100012296:	je	0x1000122a7
100012298:	addq	$8, %rsp
10001229c:	popq	%rbx
10001229d:	popq	%r14
10001229f:	popq	%r15
1000122a1:	popq	%rbp
1000122a2:	jmp	0x10001266c ## symbol stub for: __ZdlPv
1000122a7:	addq	$8, %rsp
1000122ab:	popq	%rbx
1000122ac:	popq	%r14
1000122ae:	popq	%r15
1000122b0:	popq	%rbp
1000122b1:	retq
1000122b2:	callq	0x1000122b8
1000122b7:	nop
1000122b8:	pushq	%rbp
1000122b9:	movq	%rsp, %rbp
1000122bc:	leaq	6051(%rip), %rdi ## literal pool for: "vector"
1000122c3:	callq	0x100000bdc
1000122c8:	pushq	%rbp
1000122c9:	movq	%rsp, %rbp
1000122cc:	pushq	%rbx
1000122cd:	pushq	%rax
1000122ce:	movq	(%rdi), %rbx
1000122d1:	movq	%rsi, (%rdi)
1000122d4:	testq	%rbx, %rbx
1000122d7:	je	0x1000122ef
1000122d9:	movq	%rbx, %rdi
1000122dc:	callq	0x1000125d0 ## symbol stub for: __ZNSt3__115__thread_structD1Ev
1000122e1:	movq	%rbx, %rdi
1000122e4:	addq	$8, %rsp
1000122e8:	popq	%rbx
1000122e9:	popq	%rbp
1000122ea:	jmp	0x10001266c ## symbol stub for: __ZdlPv
1000122ef:	addq	$8, %rsp
1000122f3:	popq	%rbx
1000122f4:	popq	%rbp
1000122f5:	retq
1000122f6:	pushq	%rbp
1000122f7:	movq	%rsp, %rbp
1000122fa:	pushq	%r15
1000122fc:	pushq	%r14
1000122fe:	pushq	%rbx
1000122ff:	subq	$104, %rsp
100012303:	movq	11702(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
10001230a:	movq	(%rax), %rax
10001230d:	movq	%rax, -32(%rbp)
100012311:	movl	$3270016948, %eax
100012316:	leaq	-128(%rbp), %rsi
10001231a:	movl	%eax, (%rsi)
10001231c:	movl	$2711056609, %eax
100012321:	movl	%eax, 4(%rsi)
100012324:	movl	$265381895, %eax
100012329:	movl	%eax, 8(%rsi)
10001232c:	movl	$600208800, %eax
100012331:	movl	%eax, 12(%rsi)
100012334:	movl	$3660273336, %eax
100012339:	movl	%eax, 16(%rsi)
10001233c:	movl	$103805611, %ecx
100012341:	movl	%ecx, 20(%rsi)
100012344:	movl	$2096371062, %edx
100012349:	movl	%edx, 24(%rsi)
10001234c:	movl	$143739593, %edi
100012351:	movl	%edi, 28(%rsi)
100012354:	movl	$2477788100, %r8d
10001235a:	leaq	-64(%rbp), %r9
10001235e:	movl	%r8d, (%r9)
100012361:	movl	$3825147063, %r8d
100012367:	movl	%r8d, 4(%r9)
10001236b:	movl	$1551962722, %r8d
100012371:	movl	%r8d, 8(%r9)
100012375:	movl	$1823022309, %r8d
10001237b:	movl	%r8d, 12(%r9)
10001237f:	movl	%eax, 16(%r9)
100012383:	movl	%ecx, 20(%r9)
100012387:	movl	%edx, 24(%r9)
10001238b:	movl	%edi, 28(%r9)
10001238f:	movaps	(%r9), %xmm0
100012393:	xorps	(%rsi), %xmm0
100012396:	movaps	%xmm0, (%rsi)
100012399:	movaps	16(%r9), %xmm0
10001239e:	xorps	16(%rsi), %xmm0
1000123a2:	movaps	%xmm0, 16(%rsi)
1000123a6:	leaq	-88(%rbp), %rdi
1000123aa:	callq	0x100000b40
1000123af:	leaq	16410(%rip), %rdi
1000123b6:	leaq	-88(%rbp), %rsi
1000123ba:	callq	0x100005696
1000123bf:	testb	$1, -88(%rbp)
1000123c3:	je	0x1000123ce
1000123c5:	movq	-72(%rbp), %rdi
1000123c9:	callq	0x10001266c ## symbol stub for: __ZdlPv
1000123ce:	xorps	%xmm0, %xmm0
1000123d1:	movups	%xmm0, 16648(%rip)
1000123d8:	xorl	%r15d, %r15d
1000123db:	movq	%r15, 16654(%rip)
1000123e2:	leaq	16631(%rip), %rsi
1000123e9:	leaq	-71588(%rip), %r14
1000123f0:	leaq	__mh_execute_header(%rip), %rbx
1000123f7:	movq	%r14, %rdi
1000123fa:	movq	%rbx, %rdx
1000123fd:	callq	0x10001268a ## symbol stub for: ___cxa_atexit
100012402:	xorps	%xmm0, %xmm0
100012405:	movups	%xmm0, 16620(%rip)
10001240c:	movq	%r15, 16629(%rip)
100012413:	leaq	16606(%rip), %rsi
10001241a:	movq	%r14, %rdi
10001241d:	movq	%rbx, %rdx
100012420:	callq	0x10001268a ## symbol stub for: ___cxa_atexit
100012425:	xorps	%xmm0, %xmm0
100012428:	movups	%xmm0, 16609(%rip)
10001242f:	movq	%r15, 16618(%rip)
100012436:	leaq	16595(%rip), %rsi
10001243d:	movq	%r14, %rdi
100012440:	movq	%rbx, %rdx
100012443:	callq	0x10001268a ## symbol stub for: ___cxa_atexit
100012448:	leaq	-71661(%rip), %rdi
10001244f:	leaq	16602(%rip), %rsi
100012456:	movq	%rbx, %rdx
100012459:	callq	0x10001268a ## symbol stub for: ___cxa_atexit
10001245e:	movq	11219(%rip), %rdi ## literal pool symbol address: __ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEED1Ev
100012465:	leaq	16604(%rip), %rsi
10001246c:	movq	%rbx, %rdx
10001246f:	callq	0x10001268a ## symbol stub for: ___cxa_atexit
100012474:	xorps	%xmm0, %xmm0
100012477:	movups	%xmm0, 16618(%rip)
10001247e:	movups	%xmm0, 16627(%rip)
100012485:	leaq	16604(%rip), %rsi
10001248c:	movl	$1065353216, 16626(%rip)
100012496:	leaq	-71709(%rip), %rdi
10001249d:	movq	%rbx, %rdx
1000124a0:	callq	0x10001268a ## symbol stub for: ___cxa_atexit
1000124a5:	leaq	-71714(%rip), %rdi
1000124ac:	leaq	16605(%rip), %rsi
1000124b3:	movq	%rbx, %rdx
1000124b6:	callq	0x10001268a ## symbol stub for: ___cxa_atexit
1000124bb:	movq	11158(%rip), %rdi ## literal pool symbol address: __ZNSt3__15mutexD1Ev
1000124c2:	leaq	16055(%rip), %rsi
1000124c9:	movq	%rbx, %rdx
1000124cc:	callq	0x10001268a ## symbol stub for: ___cxa_atexit
1000124d1:	movq	11240(%rip), %rax ## literal pool symbol address: ___stack_chk_guard
1000124d8:	movq	(%rax), %rax
1000124db:	cmpq	-32(%rbp), %rax
1000124df:	jne	0x1000124ec
1000124e1:	addq	$104, %rsp
1000124e5:	popq	%rbx
1000124e6:	popq	%r14
1000124e8:	popq	%r15
1000124ea:	popq	%rbp
1000124eb:	retq
1000124ec:	callq	0x1000126b4 ## symbol stub for: ___stack_chk_fail
1000124f1:	movq	%rax, %rbx
1000124f4:	testb	$1, -88(%rbp)
1000124f8:	je	0x100012508
1000124fa:	movq	-72(%rbp), %rdi
1000124fe:	callq	0x10001266c ## symbol stub for: __ZdlPv
100012503:	jmp	0x100012508
100012505:	movq	%rax, %rbx
100012508:	movq	%rbx, %rdi
10001250b:	callq	0x100012510 ## symbol stub for: __Unwind_Resume
