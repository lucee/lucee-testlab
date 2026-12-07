<cfscript>
	// rest callee, positional caller, no surplus — 7 positionals into 7 declared + rest
	// argcCount <= funcArgs.length, no int keys past restIndex, rest is empty (V3: count gate)
	for ( i = 1; i <= 200; i++ ) {
		application.args.rest8( "v1", "v2", "v3", "v4", "v5", "v6", "v7" );
	}
</cfscript>
