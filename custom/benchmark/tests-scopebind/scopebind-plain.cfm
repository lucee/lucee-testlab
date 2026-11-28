<cfscript>
	// control: a plain local write never binds — the array store stays live
	function plain() {
		local.i = 0;
	}

	for ( i = 1; i <= 500; i++ ) {
		plain();
	}
</cfscript>
