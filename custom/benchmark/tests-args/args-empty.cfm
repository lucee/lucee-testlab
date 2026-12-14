<cfscript>
	// zero-arg call - the dominant fast-lane scope shape
	// (87.6% of Wheels' fast scopes and 52% of Preside's are zero-argument, census)
	arg = application.args;
	for ( i = 1; i <= 200; i++ ) {
		arg.noArgs();
	}
</cfscript>
