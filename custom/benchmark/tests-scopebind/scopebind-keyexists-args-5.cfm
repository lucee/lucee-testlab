<cfscript>
	// trigger 2a on a 5-argument arguments scope — the size a small UDF call binds
	function keyExistsArgs5( a1, a2, a3, a4, a5 ) {
		StructKeyExists( arguments, "a5" );
	}

	for ( i = 1; i <= 500; i++ ) {
		keyExistsArgs5( 1, 2, 3, 4, 5 );
	}
</cfscript>
