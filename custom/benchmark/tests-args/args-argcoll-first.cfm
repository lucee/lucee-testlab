<cfscript>
	// plain callee, AC first + named — AC is the first arg, then named args.
	// values = {argumentCollection: struct20, a1: "SYNTACTIC"}
	// probe strips argumentCollection, leaving {a1: "SYNTACTIC"}, then AC keys pour in.
	arg = application.args;
	for ( i = 1; i <= 200; i++ ) {
		arg.untyped8( argumentCollection = application.struct20, a1 = "SYNTACTIC" );
	}
</cfscript>
