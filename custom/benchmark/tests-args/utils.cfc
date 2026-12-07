component {

	// M=8 untyped — the 5933 fast-path shape ( no per-call cast )
	function untyped8( a1, a2, a3, a4, a5, a6, a7, a8 ) {
		return a1;
	}

	// M=8 typed — castToAndClone live on every slot
	function typed8( string a1, numeric a2, string a3, numeric a4, string a5, numeric a6, string a7, numeric a8 ) {
		return a1;
	}

	// literal defaults — pre-coerce target
	function defaults8( a1 = "d1", a2 = "d2", a3 = "d3", a4 = "d4", a5 = "d5", a6 = "d6", a7 = "d7", a8 = "d8" ) {
		return a1;
	}

	// expression defaults — getDefaultValue evaluates CFML per unfilled slot
	function defaultsExpr8( a1 = lcase( "D1" ), a2 = lcase( "D2" ), a3 = lcase( "D3" ), a4 = lcase( "D4" ), a5 = "d5", a6 = "d6", a7 = "d7", a8 = "d8" ) {
		return a1;
	}

	// required + typed + defaults — the full slow-path cost in one signature
	function fullSlow8( required string a1, numeric a2 = 2, string a3 = "d3", numeric a4 = 4, string a5 = "d5", numeric a6 = 6, string a7 = "d7", numeric a8 = 8 ) {
		return a1;
	}

	// K≈20 caller scope ( 8 declared + 12 leftovers ), pure forward — the headline shape
	function forward( a1, a2, a3, a4, a5, a6, a7, a8 ) {
		return untyped8( argumentCollection = arguments );
	}

	// 3-deep forwarding chain — wheels router/helper idiom
	function chainOuter( a1, a2, a3, a4, a5, a6, a7, a8 ) {
		return chainMid( argumentCollection = arguments );
	}

	function chainMid( a1, a2, a3, a4, a5, a6, a7, a8 ) {
		return chainInner( argumentCollection = arguments );
	}

	function chainInner( a1, a2, a3, a4, a5, a6, a7, a8 ) {
		return untyped8( argumentCollection = arguments );
	}

	// mixed named + collection — the resolver's fallback cell
	function mixedEntry( a1, a2, a3, a4, a5, a6, a7, a8 ) {
		return untyped8( a1 = "SYNTACTIC", argumentCollection = arguments );
	}

	// structDelete ahead of the forward — mutated scope. Declares only 4 of the callee's 8 args
	// and is called POSITIONALLY with 8, so the scope carries int keys [5]..[8] that must route
	// by their own integer across the deleted-key hole ( the misroute fix's shape )
	function deletedEntry( a1, a2, a3, a4 ) {
		structDelete( arguments, "a2" );
		return untyped8( argumentCollection = arguments );
	}

}
