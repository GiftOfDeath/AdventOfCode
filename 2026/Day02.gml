

function day02_input( file ) {
	return input_string( file );
}

function day02_part1( input ) {
	var _pattern = [ord("r"), ord("o"), ord("y"), ord("g"), ord("b"), ord("v"), ord("r"), ord("o"), ord("y"), ord("g"), ord("b"), ord("v")],
		_distance = 0;
		
	var _len = string_length( input ),
		_node = 0,
		_next_node;
		
	for( var i = 1; i <= _len; i++ ) {
		_next_node = array_get_index( _pattern, string_byte_at( input, i ), _node+1 ); 
		_distance += _next_node - _node;
		
		_node = ( _next_node > 5 ) ? _next_node - 6 : _next_node;
	}
	
	return _distance;
}

function day02_part2( input ) {
	var _pattern = ["r", "o", "y", "g", "b", "v", "r", "o", "y", "g", "b", "v"],
		_distance = 0;
		
	for( var i = 0; i < 6; i++ ) {
		_distance += ( string_count( _pattern[i], input ) - 1 ) * 6;
	}
	
	_distance += ( 5 * 5 ) + 6;
	
	return _distance;
}