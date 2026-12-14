<cfscript>
	// 12-key holder forward - Wheels' average forwarded collection (12.0 keys, max 26, census)
	arg = application.args;
	for ( i = 1; i <= 200; i++ ) {
		arg.forward12(
			a1 = "v1", a2 = "v2", a3 = "v3", a4 = "v4", a5 = "v5", a6 = "v6",
			a7 = "v7", a8 = "v8", a9 = "v9", a10 = "v10", a11 = "v11", a12 = "v12"
		);
	}
</cfscript>
