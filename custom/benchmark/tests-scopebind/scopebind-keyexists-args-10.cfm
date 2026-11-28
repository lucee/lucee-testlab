<cfscript>
	// trigger 2a on a 10-argument arguments scope — between the 13-key shape and Wheels' max of 26
	function keyExistsArgs10( a1, a2, a3, a4, a5, a6, a7, a8, a9, a10 ) {
		StructKeyExists( arguments, "a10" );
	}

	for ( i = 1; i <= 500; i++ ) {
		keyExistsArgs10( 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 );
	}
</cfscript>
