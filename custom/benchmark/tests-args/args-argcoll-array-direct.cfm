<cfscript>
	// direct-call callee (local closure), AC only, CFML array — the ArrayImpl bulk-copy branch.
	target = function( a1, a2, a3, a4, a5, a6, a7, a8 ) { return arguments; };
	arr = [ "v1", "v2", "v3", "v4", "v5", "v6", "v7", "v8", "x9", "x10", "x11", "x12" ];
	for ( i = 1; i <= 200; i++ ) {
		target( argumentCollection = arr );
	}
</cfscript>
