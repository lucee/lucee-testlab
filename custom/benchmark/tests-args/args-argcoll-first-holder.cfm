<cfscript>
	// AC first + named, HOLDER source - argcoll-first's shape with arguments instead of a map.
	// 98.9% of Wheels' and 94.7% of Preside's forwarded collections are a live holder (census).
	arg = application.args;
	for ( i = 1; i <= 200; i++ ) {
		arg.forwardFirst( a1 = "v1", a2 = "v2", a3 = "v3", a4 = "v4", a5 = "v5", a6 = "v6", a7 = "v7", a8 = "v8" );
	}
</cfscript>
