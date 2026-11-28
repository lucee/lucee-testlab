<cfscript>
	// past the 16-slot scope capacity: the holder must grow, so this pins the growth policy.
	// 20 keys on a default capacity of 16 grows once (16 -> 32) or four times (17, 18, 19, 20).
	function local20() {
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
		local.k11 = 11;
		local.k12 = 12;
		local.k13 = 13;
		local.k14 = 14;
		local.k15 = 15;
		local.k16 = 16;
		local.k17 = 17;
		local.k18 = 18;
		local.k19 = 19;
		local.k20 = 20;
		return StructKeyExists( local, "k20" );
	}

	for ( i = 1; i <= 500; i++ ) {
		local20();
	}
</cfscript>
