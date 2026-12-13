<cfscript>
	// plain callee, named + AC second + named — AC is sandwiched, named on both sides.
	// values = {a1: "SYNTACTIC", argumentCollection: struct20, a2: "SYNTACTIC"}
	// probe strips argumentCollection, leaving {a1: "SYNTACTIC", a2: "SYNTACTIC"}, then AC keys pour in.
	arg = application.args;
	for ( i = 1; i <= 200; i++ ) {
		arg.untyped8( a1 = "SYNTACTIC", argumentCollection = application.struct20, a2 = "SYNTACTIC" );
	}
</cfscript>
