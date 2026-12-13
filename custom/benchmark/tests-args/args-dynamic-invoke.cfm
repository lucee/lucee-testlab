<cfscript>
	// invoke() with an args struct — the dynamic dispatch route into defineArguments
	args = application.args;
	for ( i = 1; i <= 200; i++ ) {
		invoke( args, "untyped8", application.struct20 );
	}
</cfscript>
