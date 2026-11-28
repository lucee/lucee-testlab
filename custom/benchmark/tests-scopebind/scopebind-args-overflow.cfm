<cfscript>
	// sizing, not bind: declare two args, then put three more keys into arguments.
	// Wheels reads hint avg 2.3 landing on ~5 keys, so a scope presized to the hint resizes on the first extra key.
	function overflow( a1, a2 ) {
		arguments.k3 = 3;
		arguments.k4 = 4;
		arguments.k5 = 5;
		return arguments.k5;
	}

	for ( i = 1; i <= 500; i++ ) {
		overflow( 1, 2 );
	}
</cfscript>
