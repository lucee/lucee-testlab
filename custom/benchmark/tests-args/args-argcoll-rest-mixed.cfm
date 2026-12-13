<cfscript>
	// rest callee, AC + named, surplus — the second-plus-rest cluster fucker.
	// Named arg a1 collides with AC's a1. Int key renames to a2 but a2 is already taken.
	// Rest boundary splits routing. Loop counter diverges from getIntKey().
	// Everything at once.
	arg = application.args;
	for ( i = 1; i <= 200; i++ ) {
		arg.restMixed(
			a1 = "v1", a2 = "v2", a3 = "v3", a4 = "v4", a5 = "v5", a6 = "v6", a7 = "v7",
			t1 = "t1", t2 = "t2", t3 = "t3"
		);
	}
</cfscript>
