<cfscript>
	// trigger 2b: named BIF arguments — binds, and the key goes through Caster.str + the String overload
	function keyExistsNamed( a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13 ) {
		StructKeyExists( struct=arguments, key="a13" );
	}

	for ( i = 1; i <= 500; i++ ) {
		keyExistsNamed( 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13 );
	}
</cfscript>
