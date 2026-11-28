<cfscript>
	// trigger 2a: bare local as a positional BIF argument — read-only, still binds today
	function keyExists() {
		local.rv = "x";
		StructKeyExists( local, "rv" );
	}

	for ( i = 1; i <= 500; i++ ) {
		keyExists();
	}
</cfscript>
