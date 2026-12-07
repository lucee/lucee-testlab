<cfscript>
	// structDelete ahead of the forward — mutated scope with int keys [5]..[8] in play; they
	// must route by their own integer across the deleted-key hole ( the misroute fix's shape )
	for ( i = 1; i <= 200; i++ ) {
		application.args.deletedEntry( "v1", "v2", "v3", "v4", "v5", "v6", "v7", "v8" );
	}
</cfscript>
