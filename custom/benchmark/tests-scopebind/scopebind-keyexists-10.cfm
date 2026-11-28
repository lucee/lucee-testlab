<cfscript>
	// trigger 2a on a 10-key local: the upper end of the measured Wheels local sizes
	function keyExists10() {
		local.k1 = 1;
		local.k2 = 2;
		local.k3 = 3;
		local.k4 = 4;
		local.k5 = 5;
		local.k6 = 6;
		local.k7 = 7;
		local.k8 = 8;
		local.k9 = 9;
		local.k10 = 10;
		StructKeyExists( local, "k10" );
	}

	for ( i = 1; i <= 500; i++ ) {
		keyExists10();
	}
</cfscript>
