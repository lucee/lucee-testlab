<cfscript>
	// plain callee, AC only, scalar — the non-collection fallback.
	// value is not Argument/Collection/Map/List → setEL(_argumentCollection, value) re-stores it.
	for ( i = 1; i <= 200; i++ ) {
		application.args.untyped8( argumentCollection = "scalar" );
	}
</cfscript>
