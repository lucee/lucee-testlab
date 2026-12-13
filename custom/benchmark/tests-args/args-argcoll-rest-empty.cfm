<cfscript>
	// rest callee, AC forward, no surplus — count gate via AC.
	// Caller declares 7, called with 7 positionals → no int keys. Forwards to rest8.
	// argcCount <= funcArgs.length, rest is empty, gather loop returns null immediately.
	arg = application.args;
	for ( i = 1; i <= 200; i++ ) {
		arg.restForward( "v1", "v2", "v3", "v4", "v5", "v6", "v7" );
	}
</cfscript>
