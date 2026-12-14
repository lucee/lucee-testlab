<cfscript>
	// one call site, four same-signature targets in rotation - real apps are polymorphic at the
	// site; every other suite here is monomorphic, which flatters inlining and type profiles.
	arg = application.args;
	fns = [ arg.megaA, arg.megaB, arg.megaC, arg.megaD ];
	for ( i = 1; i <= 200; i++ ) {
		fn = fns[ ( i % 4 ) + 1 ];
		fn( "v1", "v2", "v3", "v4", "v5", "v6", "v7", "v8" );
	}
</cfscript>
