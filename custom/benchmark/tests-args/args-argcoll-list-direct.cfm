<cfscript>
	// direct-call callee (local closure), AC only, java.util.List — the born-dup branch.
	// Mirrors args-argcoll-list.cfm's shape; the member-call suite enters via toFunctionValues
	// and never reaches resolveDrain, this one streams.
	target = function( a1, a2, a3, a4, a5, a6, a7, a8 ) { return arguments; };
	lst = createObject( "java", "java.util.ArrayList" ).init();
	lst.add( "v1" ); lst.add( "v2" ); lst.add( "v3" ); lst.add( "v4" );
	lst.add( "v5" ); lst.add( "v6" ); lst.add( "v7" ); lst.add( "v8" );
	lst.add( "x9" ); lst.add( "x10" ); lst.add( "x11" ); lst.add( "x12" );
	for ( i = 1; i <= 200; i++ ) {
		target( argumentCollection = lst );
	}
</cfscript>
