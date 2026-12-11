

function day05_input( file ) {
	return string_split( input_string( file ), " " );
}

function day05_part1( input ) {
	var button = function ( number, a ) {
		
		if( string_length( a ) == 3 ) {
			return real( string( number ) + string_digits( a ) );
		}
		
		if( string_pos( "*", a ) > 0 ) {
			return number * real( string_digits( a ) );
		}
		
		if( string_pos( "/", a ) > 0 ) {
			if( number == 0 ) return 0;
			
			return floor( number / real( string_digits( a ) ) );
		}
		
		if( string_pos( "->", a ) > 0 ) {
			number = string( number );
			return real( string_replace_all( number, string_char_at( a, 2 ), string_char_at( a, 5 ) ) );
		}
		
		if( string_pos( "bksp", a ) > 0 ) {
			if( number < 10 ) return 0;
			
			number = string( number );
			return real( string_delete( number, string_length( number ), 1 ) );
		}
		
		if( string_pos( "oct", a ) > 0 ) {
			return octal( number );
		}
	}
	
	var _numbers = [],
		_number;
	
	var _inputs = array_length( input );
	for( var i = 0; i < _inputs; i++ ) {
		_number = 0;
		
		_number = button( _number, input[i] );
		
		if( array_get_index( _numbers, _number ) == -1 ) {
			array_push( _numbers, _number );
		}
		
		for( var j = 0; j < _inputs; j++ ) {
			_number = 0;
			_number = button( _number, input[i] );
			_number = button( _number, input[j] );
			
			if( array_get_index( _numbers, _number ) == -1 ) {
				array_push( _numbers, _number );
			}
			
			for( var k = 0; k < _inputs; k++ ) {
				_number = 0;
				_number = button( _number, input[i] );
				_number = button( _number, input[j] );
				_number = button( _number, input[k] );
			
				if( array_get_index( _numbers, _number ) == -1 ) {
					array_push( _numbers, _number );
				}
			}
		}
	}
	
	var _total = 0;
	for( var i = 0; i < array_length( _numbers ); i++ ) {
		_total += _numbers[ i ];
	}
	
	return _total;
}

function day05_part2( input ) {
		
	function d5_button ( number, a ) {
		if( string_length( a ) == 3 ) {
			return real( string( number ) + string_digits( a ) );
		}
		
		if( string_pos( "*", a ) > 0 ) {
			return number * real( string_digits( a ) );
		}
		
		if( string_pos( "/", a ) > 0 ) {
			if( number == 0 ) return 0;
			
			return floor( number / real( string_digits( a ) ) );
		}
		
		if( string_pos( "->", a ) > 0 ) {
			number = string( number );
			return real( string_replace_all( number, string_char_at( a, 2 ), string_char_at( a, 5 ) ) );
		}
		
		if( string_pos( "bksp", a ) > 0 ) {
			if( number < 10 ) return 0;
			
			number = string( number );
			return real( string_delete( number, string_length( number ), 1 ) );
		}
		
		if( string_pos( "oct", a ) > 0 ) {
			return octal( number );
		}
	}
	
	function presses( number, numbers, input ) {
		var _inputs = array_length( input );
	
		for( var i = 0; i < _inputs; i++ ) {
			var _next_number = d5_button( number, input[i] );
			
			if( _next_number > 9999 ) {
				continue;
			}
			
			if( array_get_index( numbers, _next_number ) == -1 ) {
				array_push( numbers, _next_number );
				presses( _next_number, numbers, input );
			}
		}
	}
	
	var _numbers = [];
	presses( 0, _numbers, input );
	
	var _total = 0;
	for( var i = 0; i < array_length( _numbers ); i++ ) {
		_total += _numbers[ i ];
	}
	
	return _total;
}