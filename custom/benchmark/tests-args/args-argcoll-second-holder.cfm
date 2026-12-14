<cfscript>
	// AC second, named on both sides, HOLDER source - argcoll-second's shape with arguments
	arg = application.args;
	for ( i = 1; i <= 200; i++ ) {
		arg.forwardSecond( a1 = "v1", a2 = "v2", a3 = "v3", a4 = "v4", a5 = "v5", a6 = "v6", a7 = "v7", a8 = "v8" );
	}
</cfscript>
