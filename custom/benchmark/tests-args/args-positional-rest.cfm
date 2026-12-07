<cfscript>
	// rest callee, positional caller, surplus — 10 positionals into 7 declared + rest
	// surplus gathers into rest array (V1: gather)
	for ( i = 1; i <= 200; i++ ) {
		application.args.rest8( "v1", "v2", "v3", "v4", "v5", "v6", "v7", "t8", "t9", "t10" );
	}
</cfscript>
