<cfscript>
	// named call with a duplicate literal name — a1=1, a2=2, a1=3.
	// last-write-wins on a1. Exercises the merge path that today pays commitReverse
	// and a dedupe scan because the pour cannot prove distinctness at compile time.
	// With T3's tag, distinct-name call sites blind-fill; this shape proves the
	// tag correctly withholds it when names collide.
	arg = application.args;
	for ( i = 1; i <= 200; i++ ) {
		arg.untyped8( a1 = "v1", a2 = "v2", a1 = "v3" );
	}
</cfscript>