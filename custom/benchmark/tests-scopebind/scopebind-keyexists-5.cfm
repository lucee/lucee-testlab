<cfscript>
	// trigger 2a on a 5-key local: the array->map conversion has real work to do
	function keyExists5() {
		local.k1 = 1;
		local.k2 = 2;
		local.k3 = 3;
		local.k4 = 4;
		local.k5 = 5;
		StructKeyExists( local, "k5" );
	}

	for ( i = 1; i <= 500; i++ ) {
		keyExists5();
	}
</cfscript>
