<cfscript>
	// trigger 2a: iteration over a bare scope — routes through keySet/keyIterator and binds
	function forIn( a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13 ) {
		for ( local.k in arguments ) {}
	}

	for ( i = 1; i <= 500; i++ ) {
		forIn( 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13 );
	}
</cfscript>
