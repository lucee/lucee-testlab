<cfscript>
	// trigger 2a on arguments: read-only BIF argument. Wheels binds ~96% here.
	function keyExistsArgs( a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13 ) {
		StructKeyExists( arguments, "a13" );
	}

	for ( i = 1; i <= 500; i++ ) {
		keyExistsArgs( 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13 );
	}
</cfscript>
