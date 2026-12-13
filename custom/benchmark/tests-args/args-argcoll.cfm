<cfscript>
	// pure argumentCollection=arguments forward, K≈20 M≈8 — THE headline shape for the
	// zero-copy resolver ( wheels: 446 pure-forward sites )
	arg = application.args;
	for ( i = 1; i <= 200; i++ ) {
		arg.forward(
			a1 = "v1", a2 = "v2", a3 = "v3", a4 = "v4", a5 = "v5", a6 = "v6", a7 = "v7", a8 = "v8",
			x1 = "x1", x2 = "x2", x3 = "x3", x4 = "x4", x5 = "x5", x6 = "x6",
			x7 = "x7", x8 = "x8", x9 = "x9", x10 = "x10", x11 = "x11", x12 = "x12"
		);
	}
</cfscript>
