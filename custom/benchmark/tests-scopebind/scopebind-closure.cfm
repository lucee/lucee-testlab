<cfscript>
	// control-escape: a closure captures the enclosing local scope (ClosureScope.<init>) — must keep binding
	// body touches no scope: a closure's own arg/local/var shadow the enclosing ones (LDEV-2162)
	function closure( a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11, a12, a13 ) {
		local.rv = "x";
		var f = function () {
			return 1;
		};
		f();
	}

	for ( i = 1; i <= 500; i++ ) {
		closure( 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13 );
	}
</cfscript>
