<cfscript>
	// dynamic argument name — the variable lookup is evaluated at runtime.
	// fromHash=true, callShape is unsafe (no CALLSHAPE_SAFE bit).
	// Exercises the merge path that dynamic names fall into.
	arg = application.args;
	name1 = "a1";
	name2 = "a2";
	for ( i = 1; i <= 200; i++ ) {
		arg.untyped8( "#name1#" = "v1", "#name2#" = "v2" );
	}
</cfscript>