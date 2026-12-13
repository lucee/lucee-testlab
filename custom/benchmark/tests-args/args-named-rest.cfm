<cfscript>
	// rest callee, named caller, surplus named keys — rest is empty because named surplus
	// doesn't produce ArgumentIntKey keys, surplus named keys become leftovers (V3: named)
	arg = application.args;
	for ( i = 1; i <= 200; i++ ) {
		arg.rest8( a1 = "v1", a2 = "v2", a3 = "v3", a4 = "v4", a5 = "v5", a6 = "v6", a7 = "v7", a8 = "t8", a9 = "t9" );
	}
</cfscript>
