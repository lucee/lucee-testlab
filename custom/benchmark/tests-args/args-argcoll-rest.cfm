<cfscript>
	// rest callee, AC forward, surplus — the LDEV-6947 shape via AC.
	// Caller declares 6, called with 10 positionals → arguments has int keys [7]..[10].
	// Forwards to rest8 (7 declared + rest). Int keys past restIndex stay positional (CHECK A fires).
	arg = application.args;
	for ( i = 1; i <= 200; i++ ) {
		arg.restForwardSurplus( "v1", "v2", "v3", "v4", "v5", "v6", "t7", "t8", "t9", "t10" );
	}
</cfscript>
