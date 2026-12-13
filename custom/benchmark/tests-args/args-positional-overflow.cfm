<cfscript>
	// 12 positionals into 8 declared slots — int-key tail production ( ArgumentIntKey leftovers )
	arg = application.args;
	for ( i = 1; i <= 200; i++ ) {
		arg.untyped8( "v1", "v2", "v3", "v4", "v5", "v6", "v7", "v8", "t9", "t10", "t11", "t12" );
	}
</cfscript>
