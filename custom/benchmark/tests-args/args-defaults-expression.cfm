<cfscript>
	// 4 expression defaults evaluated per call — getDefaultValue running CFML mid-fill
	arg = application.args;
	for ( i = 1; i <= 200; i++ ) {
		arg.defaultsExpr8( "v1", "v2", "v3", "v4" );
	}
</cfscript>
