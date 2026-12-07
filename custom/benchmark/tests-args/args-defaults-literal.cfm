<cfscript>
	// 2 of 8 passed — 6 literal defaults filled per call ( pre-coerce target )
	for ( i = 1; i <= 200; i++ ) {
		application.args.defaults8( "v1", "v2" );
	}
</cfscript>
