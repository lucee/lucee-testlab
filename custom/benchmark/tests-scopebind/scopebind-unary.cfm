<cfscript>
	// control: LDEV-6539 — a unary op on a scoped key emits bind=false
	function unary() {
		local.i = 0;
		local.i++;
	}

	for ( i = 1; i <= 500; i++ ) {
		unary();
	}
</cfscript>
