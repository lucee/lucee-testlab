component {

	this.name = "bench-args";
	this.sessionManagement = false;

	function onApplicationStart() {

		application.args = new utils();

		// K≈20 collection: 8 keys matching untyped8's declared names + 12 leftovers —
		// framework-realistic sizing ( wheels passes ~20-key scopes through ~8-arg helpers ),
		// deliberately NOT the hello.cfm floor shape
		var s = [:];
		for ( var i = 1; i <= 8; i++ ) s[ "a" & i ] = "v" & i;
		for ( var i = 1; i <= 12; i++ ) s[ "x" & i ] = "x" & i;
		application.struct20 = s;

		systemOutput( "args benchmark fixtures built (singleton CFC, 20-key struct)", true );
	}

}
