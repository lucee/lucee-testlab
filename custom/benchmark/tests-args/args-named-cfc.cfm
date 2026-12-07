<cfscript>
	// named call to a CFC method — static callee, the named→positional rewrite target
	for ( i = 1; i <= 200; i++ ) {
		application.args.untyped8( a1 = "v1", a2 = "v2", a3 = "v3", a4 = "v4", a5 = "v5", a6 = "v6", a7 = "v7", a8 = "v8" );
	}
</cfscript>
