<cfscript>
	// the discriminator: 24 declared args plus two keys beyond the declaration.
	// A scope presized to the hint holds 24 slots and resizes on the 25th key; headroom presizes to 32 and doesn't.
	function wideOverflow( a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24 ) {
		arguments.k25 = 25;
		arguments.k26 = 26;
		return arguments.k26;
	}

	for ( i = 1; i <= 500; i++ ) {
		wideOverflow( 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24 );
	}
</cfscript>
