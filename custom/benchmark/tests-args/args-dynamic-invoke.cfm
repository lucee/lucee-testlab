<cfscript>
	// invoke() with an args struct — the dynamic dispatch route into defineArguments
	for ( i = 1; i <= 200; i++ ) {
		invoke( application.args, "untyped8", application.struct20 );
	}
</cfscript>
