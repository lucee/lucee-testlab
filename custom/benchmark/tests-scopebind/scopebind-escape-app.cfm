<cfscript>
	// control-escape: assigning the bare scope into a shared scope — must keep binding
	function escapeApp() {
		local.a = 1;
		application.spikeLocal = local;
	}

	for ( i = 1; i <= 500; i++ ) {
		escapeApp();
	}

	structDelete( application, "spikeLocal" );
</cfscript>
