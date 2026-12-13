<cfscript>
	// dynamic + literal named args — the realistic shape.
	// Two literal names (safe), two dynamic (unsafe) — the whole call is unsafe.
	// The merge path handles all four.
	arg = application.args;
	name1 = "a1";
	name2 = "a2";
	for ( i = 1; i <= 200; i++ ) {
		arg.untyped8( "#name1#" = "v1", "#name2#" = "v2", a3 = "v3", a4 = "v4" );
	}
</cfscript>