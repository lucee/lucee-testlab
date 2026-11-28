<cfscript>
	// trigger 2a: structCount on a bare scope — read-only, still binds
	function count() {
		local.a = 1;
		structCount( local );
	}

	for ( i = 1; i <= 500; i++ ) {
		count();
	}
</cfscript>
