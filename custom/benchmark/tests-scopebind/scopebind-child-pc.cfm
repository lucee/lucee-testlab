<cfscript>
	// the PC shape: parallel=true clones the parent PageContext per dispatch, so children are created and the
	// parent is refused at release with reject=4 (still referenced by children). Nothing else in this dir touches it.
	// Dispatches are 5 — each one builds threads, and under a recording they are very expensive.

	function childWork( value ) {
		return value + 1;
	}

	function dispatch() {
		var items = [ 1, 2, 3, 4, 5, 6, 7, 8 ];
		arrayEach( items, childWork, true );
		// the total is the sum of (value + 1): arraySum 36 + arrayLen 8 = 44
		return arraySum( items ) + arrayLen( items );
	}

	for ( i = 1; i <= 5; i++ ) {
		dispatch();
	}
</cfscript>
