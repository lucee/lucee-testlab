<cfscript>
	// trigger 9: Elvis on a pure data-member chain — the in-tree precedent, must not bind
	function elvis( a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13 ) {
		var rv = arguments.a13 ?: "none";
	}

	for ( i = 1; i <= 500; i++ ) {
		elvis( 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13 );
	}
</cfscript>
