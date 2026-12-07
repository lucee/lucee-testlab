<cfscript>
	// rest callee, AC forward, named keys but i != restIndex — CHECK B misses, int key renames.
	// Caller declares 6, called with 3 named + 3 surplus positional.
	// Fewer named keys → loop counter i doesn't reach restIndex → CHECK B misses → int key renames
	// to funcArgs[i].getName() (a declared param name, not the rest param's name).
	function shiftedRenameCaller( a1, a2, a3 ) {
		return application.args.rest8( argumentCollection = arguments );
	}
	for ( i = 1; i <= 200; i++ ) {
		shiftedRenameCaller( a1 = "v1", a2 = "v2", a3 = "v3", "t4", "t5", "t6" );
	}
</cfscript>
