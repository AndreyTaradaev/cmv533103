    25f0:	0b 7f       	andi	r16, 0xFB	; 251
    25f2:	00 83       	st	Z, r16
    25f4:	00 91 cc 00 	lds	r16, 0x00CC	;  0x8000cc
    25f8:	00 23       	and	r16, r16
    25fa:	ed eb       	ldi	r30, 0xBD	; 189
    25fc:	f0 e0       	ldi	r31, 0x00	; 0
    25fe:	00 81       	ld	r16, Z
    2600:	11 f0       	breq	.+4      	;  0x2606
    2602:	01 60       	ori	r16, 0x01	; 1
    2604:	01 c0       	rjmp	.+2      	;  0x2608
    2606:	0e 7f       	andi	r16, 0xFE	; 254
    2608:	00 83       	st	Z, r16
    260a:	08 95       	ret
    260c:	00 91 bf 00 	lds	r16, 0x00BF	;  0x8000bf
    2610:	00 fd       	sbrc	r16, 0
    2612:	97 c2       	rjmp	.+1326   	;  0x2b42
    2614:	00 91 c0 00 	lds	r16, 0x00C0	;  0x8000c0
    2618:	03 ff       	sbrs	r16, 3
    261a:	5e c0       	rjmp	.+188    	;  0x26d8
    261c:	0e ef       	ldi	r16, 0xFE	; 254
    261e:	00 93 d7 00 	sts	0x00D7, r16	;  0x8000d7
    2622:	0f ef       	ldi	r16, 0xFF	; 255
    2624:	00 93 d8 00 	sts	0x00D8, r16	;  0x8000d8
    2628:	00 93 d9 00 	sts	0x00D9, r16	;  0x8000d9
    262c:	00 93 da 00 	sts	0x00DA, r16	;  0x8000da
    2630:	00 93 db 00 	sts	0x00DB, r16	;  0x8000db
    2634:	00 93 dc 00 	sts	0x00DC, r16	;  0x8000dc
    2638:	00 93 dd 00 	sts	0x00DD, r16	;  0x8000dd
    263c:	00 93 de 00 	sts	0x00DE, r16	;  0x8000de
    2640:	00 91 1f 02 	lds	r16, 0x021F	;  0x80021f
    2644:	01 30       	cpi	r16, 0x01	; 1
    2646:	09 f0       	breq	.+2      	;  0x264a
    2648:	43 c0       	rjmp	.+134    	;  0x26d0
    264a:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    264e:	03 ff       	sbrs	r16, 3
    2650:	04 c0       	rjmp	.+8      	;  0x265a
    2652:	e7 ed       	ldi	r30, 0xD7	; 215
    2654:	f0 e0       	ldi	r31, 0x00	; 0
    2656:	0e e1       	ldi	r16, 0x1E	; 30
    2658:	00 83       	st	Z, r16
    265a:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    265e:	02 ff       	sbrs	r16, 2
    2660:	04 c0       	rjmp	.+8      	;  0x266a
    2662:	e8 ed       	ldi	r30, 0xD8	; 216
    2664:	f0 e0       	ldi	r31, 0x00	; 0
    2666:	0f e1       	ldi	r16, 0x1F	; 31
    2668:	00 83       	st	Z, r16
    266a:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    266e:	00 ff       	sbrs	r16, 0
    2670:	04 c0       	rjmp	.+8      	;  0x267a
    2672:	ee ed       	ldi	r30, 0xDE	; 222
    2674:	f0 e0       	ldi	r31, 0x00	; 0
    2676:	0f e1       	ldi	r16, 0x1F	; 31
    2678:	00 83       	st	Z, r16
    267a:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    267e:	04 ff       	sbrs	r16, 4
    2680:	04 c0       	rjmp	.+8      	;  0x268a
    2682:	ed ed       	ldi	r30, 0xDD	; 221
    2684:	f0 e0       	ldi	r31, 0x00	; 0
    2686:	0f e1       	ldi	r16, 0x1F	; 31
    2688:	00 83       	st	Z, r16
    268a:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    268e:	07 ff       	sbrs	r16, 7
    2690:	04 c0       	rjmp	.+8      	;  0x269a
    2692:	ec ed       	ldi	r30, 0xDC	; 220
    2694:	f0 e0       	ldi	r31, 0x00	; 0
    2696:	0f e1       	ldi	r16, 0x1F	; 31
    2698:	00 83       	st	Z, r16
    269a:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    269e:	06 fd       	sbrc	r16, 6
    26a0:	04 c0       	rjmp	.+8      	;  0x26aa
    26a2:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    26a6:	06 ff       	sbrs	r16, 6
    26a8:	05 c0       	rjmp	.+10     	;  0x26b4
    26aa:	e7 ed       	ldi	r30, 0xD7	; 215
    26ac:	f0 e0       	ldi	r31, 0x00	; 0
    26ae:	00 81       	ld	r16, Z
    26b0:	0d 7f       	andi	r16, 0xFD	; 253
    26b2:	04 c0       	rjmp	.+8      	;  0x26bc
    26b4:	e7 ed       	ldi	r30, 0xD7	; 215
    26b6:	f0 e0       	ldi	r31, 0x00	; 0
    26b8:	00 81       	ld	r16, Z
    26ba:	02 60       	ori	r16, 0x02	; 2
    26bc:	00 83       	st	Z, r16
    26be:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    26c2:	00 23       	and	r16, r16
    26c4:	00 81       	ld	r16, Z
    26c6:	11 f0       	breq	.+4      	;  0x26cc
    26c8:	0d 7f       	andi	r16, 0xFD	; 253
    26ca:	3a c2       	rjmp	.+1140   	;  0x2b40
    26cc:	02 60       	ori	r16, 0x02	; 2
    26ce:	38 c2       	rjmp	.+1136   	;  0x2b40
    26d0:	00 23       	and	r16, r16
    26d2:	09 f0       	breq	.+2      	;  0x26d6
    26d4:	36 c2       	rjmp	.+1132   	;  0x2b42
    26d6:	35 c2       	rjmp	.+1130   	;  0x2b42
    26d8:	0f e1       	ldi	r16, 0x1F	; 31
    26da:	00 93 d7 00 	sts	0x00D7, r16	;  0x8000d7
    26de:	00 93 d8 00 	sts	0x00D8, r16	;  0x8000d8
    26e2:	00 93 d9 00 	sts	0x00D9, r16	;  0x8000d9
    26e6:	00 93 da 00 	sts	0x00DA, r16	;  0x8000da
    26ea:	00 93 db 00 	sts	0x00DB, r16	;  0x8000db
    26ee:	00 93 dc 00 	sts	0x00DC, r16	;  0x8000dc
    26f2:	00 93 dd 00 	sts	0x00DD, r16	;  0x8000dd
    26f6:	00 93 de 00 	sts	0x00DE, r16	;  0x8000de
    26fa:	e9 ed       	ldi	r30, 0xD9	; 217
    26fc:	f0 e0       	ldi	r31, 0x00	; 0
    26fe:	0e e1       	ldi	r16, 0x1E	; 30
    2700:	00 83       	st	Z, r16
    2702:	00 91 c2 00 	lds	r16, 0x00C2	;  0x8000c2
    2706:	0a 95       	dec	r16
    2708:	39 f0       	breq	.+14     	;  0x2718
    270a:	0a 95       	dec	r16
    270c:	41 f0       	breq	.+16     	;  0x271e
    270e:	0a 95       	dec	r16
    2710:	49 f0       	breq	.+18     	;  0x2724
    2712:	ee ed       	ldi	r30, 0xDE	; 222
    2714:	f0 e0       	ldi	r31, 0x00	; 0
    2716:	08 c0       	rjmp	.+16     	;  0x2728
    2718:	ed ed       	ldi	r30, 0xDD	; 221
    271a:	f0 e0       	ldi	r31, 0x00	; 0
    271c:	05 c0       	rjmp	.+10     	;  0x2728
    271e:	ec ed       	ldi	r30, 0xDC	; 220
    2720:	f0 e0       	ldi	r31, 0x00	; 0
    2722:	02 c0       	rjmp	.+4      	;  0x2728
    2724:	eb ed       	ldi	r30, 0xDB	; 219
    2726:	f0 e0       	ldi	r31, 0x00	; 0
    2728:	0f e0       	ldi	r16, 0x0F	; 15
    272a:	00 83       	st	Z, r16
    272c:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    2730:	01 ff       	sbrs	r16, 1
    2732:	04 c0       	rjmp	.+8      	;  0x273c
    2734:	ea ed       	ldi	r30, 0xDA	; 218
    2736:	f0 e0       	ldi	r31, 0x00	; 0
    2738:	0d e1       	ldi	r16, 0x1D	; 29
    273a:	00 83       	st	Z, r16
    273c:	00 91 c0 00 	lds	r16, 0x00C0	;  0x8000c0
    2740:	02 ff       	sbrs	r16, 2
    2742:	04 c0       	rjmp	.+8      	;  0x274c
    2744:	e7 ed       	ldi	r30, 0xD7	; 215
    2746:	f0 e0       	ldi	r31, 0x00	; 0
    2748:	0e e1       	ldi	r16, 0x1E	; 30
    274a:	00 83       	st	Z, r16
    274c:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    2750:	00 ff       	sbrs	r16, 0
    2752:	04 c0       	rjmp	.+8      	;  0x275c
    2754:	e9 ed       	ldi	r30, 0xD9	; 217
    2756:	f0 e0       	ldi	r31, 0x00	; 0
    2758:	0c e1       	ldi	r16, 0x1C	; 28
    275a:	00 83       	st	Z, r16
    275c:	00 91 c3 00 	lds	r16, 0x00C3	;  0x8000c3
    2760:	0a 95       	dec	r16
    2762:	b9 f0       	breq	.+46     	;  0x2792
    2764:	0a 95       	dec	r16
    2766:	f9 f0       	breq	.+62     	;  0x27a6
    2768:	0a 95       	dec	r16
    276a:	e7 ed       	ldi	r30, 0xD7	; 215
    276c:	f0 e0       	ldi	r31, 0x00	; 0
    276e:	00 81       	ld	r16, Z
    2770:	69 f1       	breq	.+90     	;  0x27cc
    2772:	00 61       	ori	r16, 0x10	; 16
    2774:	00 83       	st	Z, r16
    2776:	e9 ed       	ldi	r30, 0xD9	; 217
    2778:	f0 e0       	ldi	r31, 0x00	; 0
    277a:	00 81       	ld	r16, Z
    277c:	00 61       	ori	r16, 0x10	; 16
    277e:	00 83       	st	Z, r16
    2780:	ea ed       	ldi	r30, 0xDA	; 218
    2782:	f0 e0       	ldi	r31, 0x00	; 0
    2784:	00 81       	ld	r16, Z
    2786:	0f 7e       	andi	r16, 0xEF	; 239
    2788:	00 83       	st	Z, r16
    278a:	e8 ed       	ldi	r30, 0xD8	; 216
    278c:	f0 e0       	ldi	r31, 0x00	; 0
    278e:	0d e1       	ldi	r16, 0x1D	; 29
    2790:	28 c0       	rjmp	.+80     	;  0x27e2
    2792:	e7 ed       	ldi	r30, 0xD7	; 215
    2794:	f0 e0       	ldi	r31, 0x00	; 0
    2796:	00 81       	ld	r16, Z
    2798:	00 61       	ori	r16, 0x10	; 16
    279a:	00 83       	st	Z, r16
    279c:	e9 ed       	ldi	r30, 0xD9	; 217
    279e:	f0 e0       	ldi	r31, 0x00	; 0
    27a0:	00 81       	ld	r16, Z
    27a2:	0f 7e       	andi	r16, 0xEF	; 239
    27a4:	19 c0       	rjmp	.+50     	;  0x27d8
    27a6:	e7 ed       	ldi	r30, 0xD7	; 215
    27a8:	f0 e0       	ldi	r31, 0x00	; 0
    27aa:	00 81       	ld	r16, Z
    27ac:	00 61       	ori	r16, 0x10	; 16
    27ae:	00 83       	st	Z, r16
    27b0:	e9 ed       	ldi	r30, 0xD9	; 217
    27b2:	f0 e0       	ldi	r31, 0x00	; 0
    27b4:	00 81       	ld	r16, Z
    27b6:	00 61       	ori	r16, 0x10	; 16
    27b8:	00 83       	st	Z, r16
    27ba:	ea ed       	ldi	r30, 0xDA	; 218
    27bc:	f0 e0       	ldi	r31, 0x00	; 0
    27be:	00 81       	ld	r16, Z
    27c0:	00 61       	ori	r16, 0x10	; 16
    27c2:	00 83       	st	Z, r16
    27c4:	e8 ed       	ldi	r30, 0xD8	; 216
    27c6:	f0 e0       	ldi	r31, 0x00	; 0
    27c8:	0f e0       	ldi	r16, 0x0F	; 15
    27ca:	0b c0       	rjmp	.+22     	;  0x27e2
    27cc:	0f 7e       	andi	r16, 0xEF	; 239
    27ce:	00 83       	st	Z, r16
    27d0:	e9 ed       	ldi	r30, 0xD9	; 217
    27d2:	f0 e0       	ldi	r31, 0x00	; 0
    27d4:	00 81       	ld	r16, Z
    27d6:	00 61       	ori	r16, 0x10	; 16
    27d8:	00 83       	st	Z, r16
    27da:	ea ed       	ldi	r30, 0xDA	; 218
    27dc:	f0 e0       	ldi	r31, 0x00	; 0
    27de:	00 81       	ld	r16, Z
    27e0:	00 61       	ori	r16, 0x10	; 16
    27e2:	00 83       	st	Z, r16
    27e4:	00 91 1f 02 	lds	r16, 0x021F	;  0x80021f
    27e8:	01 30       	cpi	r16, 0x01	; 1
    27ea:	f1 f5       	brne	.+124    	;  0x2868
    27ec:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    27f0:	03 ff       	sbrs	r16, 3
    27f2:	05 c0       	rjmp	.+10     	;  0x27fe
    27f4:	e7 ed       	ldi	r30, 0xD7	; 215
    27f6:	f0 e0       	ldi	r31, 0x00	; 0
    27f8:	00 81       	ld	r16, Z
    27fa:	00 6e       	ori	r16, 0xE0	; 224
    27fc:	00 83       	st	Z, r16
    27fe:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    2802:	02 ff       	sbrs	r16, 2
    2804:	05 c0       	rjmp	.+10     	;  0x2810
    2806:	e8 ed       	ldi	r30, 0xD8	; 216
    2808:	f0 e0       	ldi	r31, 0x00	; 0
    280a:	00 81       	ld	r16, Z
    280c:	00 6e       	ori	r16, 0xE0	; 224
    280e:	00 83       	st	Z, r16
    2810:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    2814:	00 ff       	sbrs	r16, 0
    2816:	05 c0       	rjmp	.+10     	;  0x2822
    2818:	ee ed       	ldi	r30, 0xDE	; 222
    281a:	f0 e0       	ldi	r31, 0x00	; 0
    281c:	00 81       	ld	r16, Z
    281e:	00 6e       	ori	r16, 0xE0	; 224
    2820:	00 83       	st	Z, r16
    2822:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    2826:	04 ff       	sbrs	r16, 4
    2828:	05 c0       	rjmp	.+10     	;  0x2834
    282a:	ed ed       	ldi	r30, 0xDD	; 221
    282c:	f0 e0       	ldi	r31, 0x00	; 0
    282e:	00 81       	ld	r16, Z
    2830:	00 6e       	ori	r16, 0xE0	; 224
    2832:	00 83       	st	Z, r16
    2834:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    2838:	07 ff       	sbrs	r16, 7
    283a:	05 c0       	rjmp	.+10     	;  0x2846
    283c:	ec ed       	ldi	r30, 0xDC	; 220
    283e:	f0 e0       	ldi	r31, 0x00	; 0
    2840:	00 81       	ld	r16, Z
    2842:	00 6e       	ori	r16, 0xE0	; 224
    2844:	00 83       	st	Z, r16
    2846:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    284a:	06 fd       	sbrc	r16, 6
    284c:	04 c0       	rjmp	.+8      	;  0x2856
    284e:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    2852:	06 ff       	sbrs	r16, 6
    2854:	05 c0       	rjmp	.+10     	;  0x2860
    2856:	e7 ed       	ldi	r30, 0xD7	; 215
    2858:	f0 e0       	ldi	r31, 0x00	; 0
    285a:	00 81       	ld	r16, Z
    285c:	0d 7f       	andi	r16, 0xFD	; 253
    285e:	2c c0       	rjmp	.+88     	;  0x28b8
    2860:	e7 ed       	ldi	r30, 0xD7	; 215
    2862:	f0 e0       	ldi	r31, 0x00	; 0
    2864:	00 81       	ld	r16, Z
    2866:	27 c0       	rjmp	.+78     	;  0x28b6
    2868:	00 23       	and	r16, r16
    286a:	39 f5       	brne	.+78     	;  0x28ba
    286c:	e7 ed       	ldi	r30, 0xD7	; 215
    286e:	f0 e0       	ldi	r31, 0x00	; 0
    2870:	00 81       	ld	r16, Z
    2872:	0f 71       	andi	r16, 0x1F	; 31
    2874:	00 83       	st	Z, r16
    2876:	e8 ed       	ldi	r30, 0xD8	; 216
    2878:	f0 e0       	ldi	r31, 0x00	; 0
    287a:	00 81       	ld	r16, Z
    287c:	0f 71       	andi	r16, 0x1F	; 31
    287e:	00 83       	st	Z, r16
    2880:	e9 ed       	ldi	r30, 0xD9	; 217
    2882:	f0 e0       	ldi	r31, 0x00	; 0
    2884:	00 81       	ld	r16, Z
    2886:	0f 71       	andi	r16, 0x1F	; 31
    2888:	00 83       	st	Z, r16
    288a:	ed ed       	ldi	r30, 0xDD	; 221
    288c:	f0 e0       	ldi	r31, 0x00	; 0
    288e:	00 81       	ld	r16, Z
    2890:	0f 71       	andi	r16, 0x1F	; 31
    2892:	00 83       	st	Z, r16
    2894:	ee ed       	ldi	r30, 0xDE	; 222
    2896:	f0 e0       	ldi	r31, 0x00	; 0
    2898:	00 81       	ld	r16, Z
    289a:	0f 71       	andi	r16, 0x1F	; 31
    289c:	00 83       	st	Z, r16
    289e:	ec ed       	ldi	r30, 0xDC	; 220
    28a0:	f0 e0       	ldi	r31, 0x00	; 0
    28a2:	00 81       	ld	r16, Z
    28a4:	0f 71       	andi	r16, 0x1F	; 31
    28a6:	00 83       	st	Z, r16
    28a8:	00 91 bc 00 	lds	r16, 0x00BC	;  0x8000bc
    28ac:	00 23       	and	r16, r16
    28ae:	e7 ed       	ldi	r30, 0xD7	; 215
    28b0:	f0 e0       	ldi	r31, 0x00	; 0
    28b2:	00 81       	ld	r16, Z
    28b4:	99 f6       	brne	.-90     	;  0x285c
    28b6:	02 60       	ori	r16, 0x02	; 2
    28b8:	00 83       	st	Z, r16
    28ba:	00 91 c2 00 	lds	r16, 0x00C2	;  0x8000c2
    28be:	00 23       	and	r16, r16
    28c0:	21 f0       	breq	.+8      	;  0x28ca
    28c2:	00 91 bd 00 	lds	r16, 0x00BD	;  0x8000bd
    28c6:	02 ff       	sbrs	r16, 2
    28c8:	09 c0       	rjmp	.+18     	;  0x28dc
    28ca:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    28ce:	01 72       	andi	r16, 0x21	; 33
    28d0:	29 f4       	brne	.+10     	;  0x28dc
    28d2:	e8 ed       	ldi	r30, 0xD8	; 216
    28d4:	f0 e0       	ldi	r31, 0x00	; 0
    28d6:	00 81       	ld	r16, Z
    28d8:	0d 7f       	andi	r16, 0xFD	; 253
    28da:	04 c0       	rjmp	.+8      	;  0x28e4
    28dc:	e8 ed       	ldi	r30, 0xD8	; 216
    28de:	f0 e0       	ldi	r31, 0x00	; 0
    28e0:	00 81       	ld	r16, Z
    28e2:	02 60       	ori	r16, 0x02	; 2
    28e4:	00 83       	st	Z, r16
    28e6:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    28ea:	e7 ed       	ldi	r30, 0xD7	; 215
    28ec:	f0 e0       	ldi	r31, 0x00	; 0
    28ee:	05 ff       	sbrs	r16, 5
    28f0:	04 c0       	rjmp	.+8      	;  0x28fa
    28f2:	00 81       	ld	r16, Z
    28f4:	0b 7f       	andi	r16, 0xFB	; 251
    28f6:	08 60       	ori	r16, 0x08	; 8
    28f8:	02 c0       	rjmp	.+4      	;  0x28fe
    28fa:	00 81       	ld	r16, Z
    28fc:	0c 60       	ori	r16, 0x0C	; 12
    28fe:	00 83       	st	Z, r16
    2900:	e8 ed       	ldi	r30, 0xD8	; 216
    2902:	f0 e0       	ldi	r31, 0x00	; 0
    2904:	00 81       	ld	r16, Z
    2906:	08 60       	ori	r16, 0x08	; 8
    2908:	00 83       	st	Z, r16
    290a:	e9 ed       	ldi	r30, 0xD9	; 217
    290c:	f0 e0       	ldi	r31, 0x00	; 0
    290e:	00 81       	ld	r16, Z
    2910:	08 60       	ori	r16, 0x08	; 8
    2912:	00 83       	st	Z, r16
    2914:	ea ed       	ldi	r30, 0xDA	; 218
    2916:	f0 e0       	ldi	r31, 0x00	; 0
    2918:	00 81       	ld	r16, Z
    291a:	08 60       	ori	r16, 0x08	; 8
    291c:	00 83       	st	Z, r16
    291e:	00 91 bc 01 	lds	r16, 0x01BC	;  0x8001bc
    2922:	e8 ed       	ldi	r30, 0xD8	; 216
    2924:	f0 e0       	ldi	r31, 0x00	; 0
    2926:	00 ff       	sbrs	r16, 0
    2928:	03 c0       	rjmp	.+6      	;  0x2930
    292a:	00 81       	ld	r16, Z
    292c:	0b 7f       	andi	r16, 0xFB	; 251
    292e:	02 c0       	rjmp	.+4      	;  0x2934
    2930:	00 81       	ld	r16, Z
    2932:	04 60       	ori	r16, 0x04	; 4
    2934:	00 83       	st	Z, r16
    2936:	eb ed       	ldi	r30, 0xDB	; 219
    2938:	f0 e0       	ldi	r31, 0x00	; 0
    293a:	00 81       	ld	r16, Z
    293c:	08 60       	ori	r16, 0x08	; 8
    293e:	00 83       	st	Z, r16
    2940:	ec ed       	ldi	r30, 0xDC	; 220
    2942:	f0 e0       	ldi	r31, 0x00	; 0
    2944:	00 81       	ld	r16, Z
    2946:	08 60       	ori	r16, 0x08	; 8
    2948:	00 83       	st	Z, r16
    294a:	ed ed       	ldi	r30, 0xDD	; 221
    294c:	f0 e0       	ldi	r31, 0x00	; 0
    294e:	00 81       	ld	r16, Z
    2950:	08 60       	ori	r16, 0x08	; 8
    2952:	00 83       	st	Z, r16
    2954:	ee ed       	ldi	r30, 0xDE	; 222
    2956:	f0 e0       	ldi	r31, 0x00	; 0
    2958:	00 81       	ld	r16, Z
    295a:	08 60       	ori	r16, 0x08	; 8
    295c:	00 83       	st	Z, r16
    295e:	ec eb       	ldi	r30, 0xBC	; 188
    2960:	f1 e0       	ldi	r31, 0x01	; 1
    2962:	00 81       	ld	r16, Z
    2964:	01 72       	andi	r16, 0x21	; 33
    2966:	01 32       	cpi	r16, 0x21	; 33
    2968:	c1 f4       	brne	.+48     	;  0x299a
    296a:	00 91 eb 01 	lds	r16, 0x01EB	;  0x8001eb
    296e:	02 30       	cpi	r16, 0x02	; 2
    2970:	a1 f4       	brne	.+40     	;  0x299a
    2972:	e7 ed       	ldi	r30, 0xD7	; 215
    2974:	f0 e0       	ldi	r31, 0x00	; 0
    2976:	00 81       	ld	r16, Z
    2978:	03 7f       	andi	r16, 0xF3	; 243
    297a:	00 83       	st	Z, r16
    297c:	e9 ed       	ldi	r30, 0xD9	; 217
    297e:	f0 e0       	ldi	r31, 0x00	; 0
    2980:	00 81       	ld	r16, Z
    2982:	08 60       	ori	r16, 0x08	; 8
    2984:	00 83       	st	Z, r16
    2986:	ea ed       	ldi	r30, 0xDA	; 218
    2988:	f0 e0       	ldi	r31, 0x00	; 0
    298a:	00 81       	ld	r16, Z
    298c:	08 60       	ori	r16, 0x08	; 8
    298e:	00 83       	st	Z, r16
    2990:	e8 ed       	ldi	r30, 0xD8	; 216
    2992:	f0 e0       	ldi	r31, 0x00	; 0
    2994:	00 81       	ld	r16, Z
    2996:	03 7f       	andi	r16, 0xF3	; 243
    2998:	41 c0       	rjmp	.+130    	;  0x2a1c
    299a:	00 81       	ld	r16, Z
    299c:	05 ff       	sbrs	r16, 5
    299e:	23 c0       	rjmp	.+70     	;  0x29e6
    29a0:	00 91 eb 01 	lds	r16, 0x01EB	;  0x8001eb
    29a4:	02 30       	cpi	r16, 0x02	; 2
    29a6:	f9 f4       	brne	.+62     	;  0x29e6
    29a8:	e7 ed       	ldi	r30, 0xD7	; 215
    29aa:	f0 e0       	ldi	r31, 0x00	; 0
    29ac:	00 81       	ld	r16, Z
    29ae:	03 7f       	andi	r16, 0xF3	; 243
    29b0:	00 83       	st	Z, r16
    29b2:	e9 ed       	ldi	r30, 0xD9	; 217
    29b4:	f0 e0       	ldi	r31, 0x00	; 0
    29b6:	00 81       	ld	r16, Z
    29b8:	08 60       	ori	r16, 0x08	; 8
    29ba:	00 83       	st	Z, r16
    29bc:	ea ed       	ldi	r30, 0xDA	; 218
    29be:	f0 e0       	ldi	r31, 0x00	; 0
    29c0:	00 81       	ld	r16, Z
    29c2:	08 60       	ori	r16, 0x08	; 8
    29c4:	00 83       	st	Z, r16
    29c6:	e8 ed       	ldi	r30, 0xD8	; 216
    29c8:	f0 e0       	ldi	r31, 0x00	; 0
    29ca:	00 81       	ld	r16, Z
    29cc:	07 7f       	andi	r16, 0xF7	; 247
    29ce:	04 60       	ori	r16, 0x04	; 4
    29d0:	00 83       	st	Z, r16
    29d2:	eb ed       	ldi	r30, 0xDB	; 219
    29d4:	f0 e0       	ldi	r31, 0x00	; 0
    29d6:	00 81       	ld	r16, Z
    29d8:	08 60       	ori	r16, 0x08	; 8
    29da:	00 83       	st	Z, r16
    29dc:	ec ed       	ldi	r30, 0xDC	; 220
    29de:	f0 e0       	ldi	r31, 0x00	; 0
    29e0:	00 81       	ld	r16, Z
    29e2:	08 60       	ori	r16, 0x08	; 8
    29e4:	25 c0       	rjmp	.+74     	;  0x2a30
    29e6:	00 81       	ld	r16, Z
    29e8:	00 ff       	sbrs	r16, 0
    29ea:	2d c0       	rjmp	.+90     	;  0x2a46
    29ec:	00 91 eb 01 	lds	r16, 0x01EB	;  0x8001eb
    29f0:	02 30       	cpi	r16, 0x02	; 2
    29f2:	49 f5       	brne	.+82     	;  0x2a46
    29f4:	e7 ed       	ldi	r30, 0xD7	; 215
    29f6:	f0 e0       	ldi	r31, 0x00	; 0
    29f8:	00 81       	ld	r16, Z
    29fa:	0c 60       	ori	r16, 0x0C	; 12
    29fc:	00 83       	st	Z, r16
    29fe:	e9 ed       	ldi	r30, 0xD9	; 217
    2a00:	f0 e0       	ldi	r31, 0x00	; 0
    2a02:	00 81       	ld	r16, Z
    2a04:	08 60       	ori	r16, 0x08	; 8
    2a06:	00 83       	st	Z, r16
    2a08:	ea ed       	ldi	r30, 0xDA	; 218
    2a0a:	f0 e0       	ldi	r31, 0x00	; 0
    2a0c:	00 81       	ld	r16, Z
    2a0e:	08 60       	ori	r16, 0x08	; 8
    2a10:	00 83       	st	Z, r16
    2a12:	e8 ed       	ldi	r30, 0xD8	; 216
    2a14:	f0 e0       	ldi	r31, 0x00	; 0
    2a16:	00 81       	ld	r16, Z
    2a18:	0b 7f       	andi	r16, 0xFB	; 251
    2a1a:	08 60       	ori	r16, 0x08	; 8
    2a1c:	00 83       	st	Z, r16
    2a1e:	eb ed       	ldi	r30, 0xDB	; 219
    2a20:	f0 e0       	ldi	r31, 0x00	; 0
    2a22:	00 81       	ld	r16, Z
    2a24:	07 7f       	andi	r16, 0xF7	; 247
    2a26:	00 83       	st	Z, r16
    2a28:	ec ed       	ldi	r30, 0xDC	; 220
    2a2a:	f0 e0       	ldi	r31, 0x00	; 0
    2a2c:	00 81       	ld	r16, Z
    2a2e:	07 7f       	andi	r16, 0xF7	; 247
    2a30:	00 83       	st	Z, r16
    2a32:	ed ed       	ldi	r30, 0xDD	; 221
    2a34:	f0 e0       	ldi	r31, 0x00	; 0
    2a36:	00 81       	ld	r16, Z
    2a38:	08 60       	ori	r16, 0x08	; 8
    2a3a:	00 83       	st	Z, r16
    2a3c:	ee ed       	ldi	r30, 0xDE	; 222
    2a3e:	f0 e0       	ldi	r31, 0x00	; 0
    2a40:	00 81       	ld	r16, Z
    2a42:	08 60       	ori	r16, 0x08	; 8
    2a44:	00 83       	st	Z, r16
    2a46:	ec eb       	ldi	r30, 0xBC	; 188
    2a48:	f1 e0       	ldi	r31, 0x01	; 1
    2a4a:	00 81       	ld	r16, Z
    2a4c:	01 72       	andi	r16, 0x21	; 33
    2a4e:	01 32       	cpi	r16, 0x21	; 33
    2a50:	c1 f4       	brne	.+48     	;  0x2a82
    2a52:	00 91 eb 01 	lds	r16, 0x01EB	;  0x8001eb
    2a56:	01 30       	cpi	r16, 0x01	; 1
    2a58:	a1 f4       	brne	.+40     	;  0x2a82
    2a5a:	e7 ed       	ldi	r30, 0xD7	; 215
    2a5c:	f0 e0       	ldi	r31, 0x00	; 0
    2a5e:	00 81       	ld	r16, Z
    2a60:	03 7f       	andi	r16, 0xF3	; 243
    2a62:	00 83       	st	Z, r16
    2a64:	e9 ed       	ldi	r30, 0xD9	; 217
    2a66:	f0 e0       	ldi	r31, 0x00	; 0
    2a68:	00 81       	ld	r16, Z
    2a6a:	07 7f       	andi	r16, 0xF7	; 247
    2a6c:	00 83       	st	Z, r16
    2a6e:	ea ed       	ldi	r30, 0xDA	; 218
    2a70:	f0 e0       	ldi	r31, 0x00	; 0
    2a72:	00 81       	ld	r16, Z
    2a74:	07 7f       	andi	r16, 0xF7	; 247
    2a76:	00 83       	st	Z, r16
    2a78:	e8 ed       	ldi	r30, 0xD8	; 216
    2a7a:	f0 e0       	ldi	r31, 0x00	; 0
    2a7c:	00 81       	ld	r16, Z
    2a7e:	03 7f       	andi	r16, 0xF3	; 243
    2a80:	4b c0       	rjmp	.+150    	;  0x2b18
    2a82:	00 81       	ld	r16, Z
    2a84:	05 ff       	sbrs	r16, 5
    2a86:	2d c0       	rjmp	.+90     	;  0x2ae2
    2a88:	00 91 eb 01 	lds	r16, 0x01EB	;  0x8001eb
    2a8c:	01 30       	cpi	r16, 0x01	; 1
    2a8e:	49 f5       	brne	.+82     	;  0x2ae2
    2a90:	e7 ed       	ldi	r30, 0xD7	; 215
    2a92:	f0 e0       	ldi	r31, 0x00	; 0
    2a94:	00 81       	ld	r16, Z
    2a96:	03 7f       	andi	r16, 0xF3	; 243
    2a98:	00 83       	st	Z, r16
    2a9a:	e9 ed       	ldi	r30, 0xD9	; 217
    2a9c:	f0 e0       	ldi	r31, 0x00	; 0
    2a9e:	00 81       	ld	r16, Z
    2aa0:	07 7f       	andi	r16, 0xF7	; 247
    2aa2:	00 83       	st	Z, r16
    2aa4:	ea ed       	ldi	r30, 0xDA	; 218
    2aa6:	f0 e0       	ldi	r31, 0x00	; 0
    2aa8:	00 81       	ld	r16, Z
    2aaa:	07 7f       	andi	r16, 0xF7	; 247
    2aac:	00 83       	st	Z, r16
    2aae:	e8 ed       	ldi	r30, 0xD8	; 216
    2ab0:	f0 e0       	ldi	r31, 0x00	; 0
    2ab2:	00 81       	ld	r16, Z
    2ab4:	07 7f       	andi	r16, 0xF7	; 247
    2ab6:	04 60       	ori	r16, 0x04	; 4
    2ab8:	00 83       	st	Z, r16
    2aba:	eb ed       	ldi	r30, 0xDB	; 219
    2abc:	f0 e0       	ldi	r31, 0x00	; 0
    2abe:	00 81       	ld	r16, Z
    2ac0:	08 60       	ori	r16, 0x08	; 8
    2ac2:	00 83       	st	Z, r16
    2ac4:	ec ed       	ldi	r30, 0xDC	; 220
    2ac6:	f0 e0       	ldi	r31, 0x00	; 0
    2ac8:	00 81       	ld	r16, Z
    2aca:	08 60       	ori	r16, 0x08	; 8
    2acc:	00 83       	st	Z, r16
    2ace:	ed ed       	ldi	r30, 0xDD	; 221
    2ad0:	f0 e0       	ldi	r31, 0x00	; 0
    2ad2:	00 81       	ld	r16, Z
    2ad4:	08 60       	ori	r16, 0x08	; 8
    2ad6:	00 83       	st	Z, r16
    2ad8:	ee ed       	ldi	r30, 0xDE	; 222
    2ada:	f0 e0       	ldi	r31, 0x00	; 0
    2adc:	00 81       	ld	r16, Z
    2ade:	08 60       	ori	r16, 0x08	; 8
    2ae0:	2f c0       	rjmp	.+94     	;  0x2b40
    2ae2:	00 81       	ld	r16, Z
    2ae4:	00 ff       	sbrs	r16, 0
    2ae6:	2d c0       	rjmp	.+90     	;  0x2b42
    2ae8:	00 91 eb 01 	lds	r16, 0x01EB	;  0x8001eb
    2aec:	01 30       	cpi	r16, 0x01	; 1
    2aee:	49 f5       	brne	.+82     	;  0x2b42
    2af0:	e7 ed       	ldi	r30, 0xD7	; 215
    2af2:	f0 e0       	ldi	r31, 0x00	; 0
    2af4:	00 81       	ld	r16, Z
    2af6:	0c 60       	ori	r16, 0x0C	; 12
    2af8:	00 83       	st	Z, r16
    2afa:	e9 ed       	ldi	r30, 0xD9	; 217
    2afc:	f0 e0       	ldi	r31, 0x00	; 0
    2afe:	00 81       	ld	r16, Z
    2b00:	08 60       	ori	r16, 0x08	; 8
    2b02:	00 83       	st	Z, r16
    2b04:	ea ed       	ldi	r30, 0xDA	; 218
    2b06:	f0 e0       	ldi	r31, 0x00	; 0
    2b08:	00 81       	ld	r16, Z
    2b0a:	08 60       	ori	r16, 0x08	; 8
    2b0c:	00 83       	st	Z, r16
    2b0e:	e8 ed       	ldi	r30, 0xD8	; 216
    2b10:	f0 e0       	ldi	r31, 0x00	; 0
    2b12:	00 81       	ld	r16, Z
    2b14:	0b 7f       	andi	r16, 0xFB	; 251
    2b16:	08 60       	ori	r16, 0x08	; 8
    2b18:	00 83       	st	Z, r16
    2b1a:	eb ed       	ldi	r30, 0xDB	; 219
    2b1c:	f0 e0       	ldi	r31, 0x00	; 0
    2b1e:	00 81       	ld	r16, Z
    2b20:	07 7f       	andi	r16, 0xF7	; 247
    2b22:	00 83       	st	Z, r16
    2b24:	ec ed       	ldi	r30, 0xDC	; 220
    2b26:	f0 e0       	ldi	r31, 0x00	; 0
    2b28:	00 81       	ld	r16, Z
    2b2a:	07 7f       	andi	r16, 0xF7	; 247
    2b2c:	00 83       	st	Z, r16
    2b2e:	ed ed       	ldi	r30, 0xDD	; 221
    2b30:	f0 e0       	ldi	r31, 0x00	; 0
    2b32:	00 81       	ld	r16, Z
    2b34:	07 7f       	andi	r16, 0xF7	; 247
    2b36:	00 83       	st	Z, r16
    2b38:	ee ed       	ldi	r30, 0xDE	; 222
    2b3a:	f0 e0       	ldi	r31, 0x00	; 0
    2b3c:	00 81       	ld	r16, Z
    2b3e:	07 7f       	andi	r16, 0xF7	; 247
    2b40:	00 83       	st	Z, r16
    2b42:	00 91 d7 00 	lds	r16, 0x00D7	;  0x8000d7
    2b46:	00 93 0b 02 	sts	0x020B, r16	;  0x80020b
    2b4a:	00 91 d8 00 	lds	r16, 0x00D8	;  0x8000d8
    2b4e:	00 93 0c 02 	sts	0x020C, r16	;  0x80020c
    2b52:	00 91 d9 00 	lds	r16, 0x00D9	;  0x8000d9
    2b56:	00 93 0d 02 	sts	0x020D, r16	;  0x80020d
    2b5a:	00 91 da 00 	lds	r16, 0x00DA	;  0x8000da
    2b5e:	00 93 0e 02 	sts	0x020E, r16	;  0x80020e
    2b62:	00 91 db 00 	lds	r16, 0x00DB	;  0x8000db
    2b66:	00 93 0f 02 	sts	0x020F, r16	;  0x80020f
    2b6a:	00 91 dc 00 	lds	r16, 0x00DC	;  0x8000dc
    2b6e:	00 93 10 02 	sts	0x0210, r16	;  0x800210
    2b72:	00 91 dd 00 	lds	r16, 0x00DD	;  0x8000dd
    2b76:	00 93 11 02 	sts	0x0211, r16	;  0x800211
    2b7a:	00 91 de 00 	lds	r16, 0x00DE	;  0x8000de
    2b7e:	00 93 12 02 	sts	0x0212, r16	;  0x800212
    2b82:	08 e0       	ldi	r16, 0x08	; 8
    2b84:	00 93 f3 01 	sts	0x01F3, r16	;  0x8001f3
    2b88:	e4 ea       	ldi	r30, 0xA4	; 164
    2b8a:	f0 e0       	ldi	r31, 0x00	; 0
    2b8c:	00 81       	ld	r16, Z
    2b8e:	11 81       	ldd	r17, Z+1	; 0x01
    2b90:	22 81       	ldd	r18, Z+2	; 0x02