<cfscript>
	// 5-key holder forward - Preside's average forwarded collection (5.0 keys, census)
	arg = application.args;
	for ( i = 1; i <= 200; i++ ) {
		arg.forward5( a1 = "v1", a2 = "v2", a3 = "v3", a4 = "v4", a5 = "v5" );
	}
</cfscript>
