<cfscript>
	// trigger 2a on a 5-key local
	function count5() {
		local.a = 1;
		local.b = 2;
		local.c = 3;
		local.d = 4;
		local.e = 5;
		structCount( local );
	}

	for ( i = 1; i <= 500; i++ ) {
		count5();
	}
</cfscript>
