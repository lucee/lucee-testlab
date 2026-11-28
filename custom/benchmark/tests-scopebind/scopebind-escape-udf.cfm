<cfscript>
	// control-escape: a bare scope handed to a UDF genuinely escapes — must keep binding
	function take( s ) {
		return s.a1;
	}

	function escapeUdf( a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13 ) {
		take( arguments );
	}

	for ( i = 1; i <= 500; i++ ) {
		escapeUdf( 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13 );
	}
</cfscript>
