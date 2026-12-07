<cfscript>
	// named call to a template-local UDF — named path with a scope-chain callee lookup
	function localUntyped8( a1, a2, a3, a4, a5, a6, a7, a8 ) {
		return a1;
	}
	for ( i = 1; i <= 200; i++ ) {
		localUntyped8( a1 = "v1", a2 = "v2", a3 = "v3", a4 = "v4", a5 = "v5", a6 = "v6", a7 = "v7", a8 = "v8" );
	}
</cfscript>
