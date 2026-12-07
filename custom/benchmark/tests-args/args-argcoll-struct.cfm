<cfscript>
	// plain struct collection — the Collection branch ( no ArgumentIntKey routing in the merge,
	// numeric-string keys resolve in the defineArguments probe instead )
	for ( i = 1; i <= 200; i++ ) {
		application.args.untyped8( argumentCollection = application.struct20 );
	}
</cfscript>
