	.file	"main.c"
	.text
	.globl	main
	.type	main, @function
main:
.LFB0:
	.cfi_startproc
	endbr64
	pushq	%rbp                    /* в стек кладётся старый адрес из %rbp и сдвигается %rsp на 8 байт вниз*/
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp              /* %rbp присваивается значение из %rsp (оба регистра начинают указывать в одну и ту же точку) */
	.cfi_def_cfa_register 6
	pxor	%xmm0, %xmm0 			/* обнуление 128 бит %xmm0. (используется для чисел с плавающей точкой) */
	movsd	%xmm0, -16(%rbp)        /* скопировать double число из %xmm0 в стек по адресу %rbp - 16 */
	movsd	.LC1(%rip), %xmm0       /* скопировать double число из .LC1 в %xmm0 */
	movsd	%xmm0, -8(%rbp)         /* скопировать значение из %xmm0 в стек по адресу %rbp - 8 */
	movl	$1000, -20(%rbp)        /* скопировать 1000 в стек по адресу %rbp - 20 */
	movb	$10, -21(%rbp)          /* скопировать 10 в стек по адресу %rbp - 21 */
	movsbl	-21(%rbp), %eax         /* байт по адресу стека %rbp - 21 расширяется до 4 байт и записывается в %eax */
	imull	-20(%rbp), %eax         /* умножение из адреса %rbp - 20 на %eax и запись обратно в %eax*/
	pxor	%xmm0, %xmm0            /* обнуление 128 бит %xmm0 */
	cvtsi2sdl	%eax, %xmm0         /* преобразование числа из %eax в double и запись в %xmm0 */
	movsd	-8(%rbp), %xmm1         /* скопировать значение по адресу стека %rbp - 8 в %xmm1 */
	mulsd	%xmm1, %xmm0            /* умножение %xmm1 на %xmm0 и запись в %xmm0 */
	movsd	%xmm0, -16(%rbp)        /* скопировать значение из %xmm0 по адресу стека %rbp - 16 */
	movl	$0, %eax                /* скопировать 0 в %eax */
	popq	%rbp                    /* возврат старого значения в %rbp */
	.cfi_def_cfa 7, 8
	ret                             /* возврат из функции берет в возвращаемое значение из %eax */
	.cfi_endproc
.LFE0:
	.size	main, .-main
	.section	.rodata
	.align 8
.LC1:                    /* Local Constant 1 (константы которые нельзя загрузить одной инструкцией) */
	.long	-755914244
	.long	1063281229
	.ident	"GCC: (Ubuntu 15.2.0-16ubuntu1) 15.2.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
