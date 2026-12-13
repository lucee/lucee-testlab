<cfscript>
	// AC param + rest callee, AC forward — the cluster fucker.
	// Both special params: argumentCollection (declared param) AND ...rest.
	// LDEV-4287 (AC key might be real param) AND LDEV-6947 (surplus positionals stay positional).
	// The AC key could be the AC param's value OR a magic key to strip.
	arg = application.args;
	for ( i = 1; i <= 200; i++ ) {
		arg.acParamRestForward( "v1", "v2", "v3", "v4", "v5", "v6", "t7", "t8", "t9", "t10" );
	}
</cfscript>
