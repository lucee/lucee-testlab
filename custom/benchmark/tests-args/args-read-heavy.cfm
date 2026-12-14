<cfscript>
	// reads after the fill - 9 holder reads per call: 8 named reads on arguments plus one miss.
	// The census cannot see read counts at all.
	arg = application.args;
	for ( i = 1; i <= 200; i++ ) {
		arg.readHeavy( "v1", "v2", "v3", "v4", "v5", "v6", "v7", "v8" );
	}
</cfscript>
