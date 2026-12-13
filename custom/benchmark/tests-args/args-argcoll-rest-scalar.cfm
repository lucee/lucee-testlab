<cfscript>
	// rest callee, AC forward, named 'rest' key — rest populated by scalar, not gather.
	// The caller's arguments scope has a key named 'rest' → resolveValues casts and sets directly.
	arg = application.args;
	function scalarRestCaller( a1, a2, a3, a4, a5, a6, a7 ) {
		arguments.rest = [ "V3", "V4" ];
		return arg.rest8( argumentCollection = arguments );
	}
	for ( i = 1; i <= 200; i++ ) {
		scalarRestCaller( "v1", "v2", "v3", "v4", "v5", "v6", "v7" );
	}
</cfscript>
