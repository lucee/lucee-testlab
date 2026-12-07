<cfscript>
	// named + typed + defaults + required — the full slow-path cost in one call
	for ( i = 1; i <= 200; i++ ) {
		application.args.fullSlow8( a1 = "v1", a3 = "v3", a5 = "v5" );
	}
</cfscript>
