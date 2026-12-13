<cfscript>
	// positional, typed — castToAndClone live on every slot
	arg = application.args;
	for ( i = 1; i <= 200; i++ ) {
		arg.typed8( "v1", 2, "v3", 4, "v5", 6, "v7", 8 );
	}
</cfscript>
