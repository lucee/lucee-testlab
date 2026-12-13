<cfscript>
	// positional, untyped — the LDEV-5933 fast-path cell ( no cast, no merge )
	arg = application.args;
	for ( i = 1; i <= 200; i++ ) {
		arg.untyped8( "v1", "v2", "v3", "v4", "v5", "v6", "v7", "v8" );
	}
</cfscript>
