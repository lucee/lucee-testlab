<cfscript>
	// plain callee, AC only, java.util.Map — the Map branch.
	// No ArgumentIntKey routing, keys resolve via Caster.toKey in the merge.
	arg = application.args;
	m = createObject( "java", "java.util.HashMap" ).init();
	m.put( "a1", "v1" ); m.put( "a2", "v2" ); m.put( "a3", "v3" ); m.put( "a4", "v4" );
	m.put( "a5", "v5" ); m.put( "a6", "v6" ); m.put( "a7", "v7" ); m.put( "a8", "v8" );
	m.put( "x1", "x1" ); m.put( "x2", "x2" ); m.put( "x3", "x3" ); m.put( "x4", "x4" );
	m.put( "x5", "x5" ); m.put( "x6", "x6" ); m.put( "x7", "x7" ); m.put( "x8", "x8" );
	m.put( "x9", "x9" ); m.put( "x10", "x10" ); m.put( "x11", "x11" ); m.put( "x12", "x12" );
	for ( i = 1; i <= 200; i++ ) {
		arg.untyped8( argumentCollection = m );
	}
</cfscript>
