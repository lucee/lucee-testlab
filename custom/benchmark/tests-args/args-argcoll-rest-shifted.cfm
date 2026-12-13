<cfscript>
	// rest callee, AC forward, named keys in front of int keys — CHECK B fires.
	// Caller declares 6 (a1..a6), called with 6 named + 2 surplus positional.
	// The surplus int keys are at positions 7,8. Forwards to rest8 (7 declared + rest, restIndex=7).
	// Named keys shift the loop counter i past restIndex → i == restIndex → CHECK B fires.
	// The int key would rename to funcArgs[restIndex].getName() (the rest param's name) but stays positional.
	arg = application.args;
	function shiftedCaller( a1, a2, a3, a4, a5, a6 ) {
		return arg.rest8( argumentCollection = arguments );
	}
	for ( i = 1; i <= 200; i++ ) {
		shiftedCaller( a1 = "v1", a2 = "v2", a3 = "v3", a4 = "v4", a5 = "v5", a6 = "v6", a7 = "t7", a8 = "t8" );
	}
</cfscript>
