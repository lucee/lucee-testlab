<cfscript>
	// sizing at the wide end: 24 declared args, read positionally, so no bind happens and only presize is measured.
	// Wheels hint max 24, Preside 32 — this is the size where presizing to the hint vs hint*2 costs money.
	function wide( a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13, a14, a15, a16, a17, a18, a19, a20, a21, a22, a23, a24 ) {
		return a24;
	}

	for ( i = 1; i <= 500; i++ ) {
		wide( 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24 );
	}
</cfscript>
