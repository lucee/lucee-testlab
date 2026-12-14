<cfscript>
	// cached-within - every call after the first is a cache hit; Preside carries 141k of these scopes
	arg = application.args;
	for ( i = 1; i <= 200; i++ ) {
		arg.cachedFn();
	}
</cfscript>
