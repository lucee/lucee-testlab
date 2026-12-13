<cfscript>
	// plain callee, AC only, java.util.List — the List branch.
	// Keys are ArgumentIntKey.init(++index), values are the list elements.
	arg = application.args;
	lst = createObject( "java", "java.util.ArrayList" ).init();
	lst.add( "v1" ); lst.add( "v2" ); lst.add( "v3" ); lst.add( "v4" );
	lst.add( "v5" ); lst.add( "v6" ); lst.add( "v7" ); lst.add( "v8" );
	lst.add( "x9" ); lst.add( "x10" ); lst.add( "x11" ); lst.add( "x12" );
	for ( i = 1; i <= 200; i++ ) {
		arg.untyped8( argumentCollection = lst );
	}
</cfscript>
