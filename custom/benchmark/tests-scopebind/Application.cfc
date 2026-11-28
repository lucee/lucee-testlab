component {

	this.name = "bench-scopebind";
	this.sessionManagement = false;

	function onApplicationStart() {
		systemOutput( "scopebind benchmark: no fixtures needed, the shapes are pure scope access", true );
	}

}
