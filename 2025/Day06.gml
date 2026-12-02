

function day06_input( file ) {
	var _input = input_array( file );
	
	var _sections = [];
	
	var _operators = _input[ array_length( _input )-1 ],
		_l = string_length( _operators ),
		_start = 1;
	for( var i = 2; i <= _l; i++ ) {
		if( string_char_at( _operators, i ) != " " ) {
			array_push( _sections, [ _start, i-_start-1 ] );
			_start = i;
		}
	}
	
	array_push( _sections, [ _start, i-_start ] );
	
	_l = array_length( _input );
	
	var _ranges = array_length( _sections ),
		_row;
	for( var i = 0; i < _l; i++ ) {
		_row = [];
		for( var j = 0; j < _ranges; j++ ) {
			array_push( _row, string_copy( _input[i], _sections[j][0], _sections[j][1] ) );
		}
		
		_input[i] = _row;
	}
	
	return _input;
}

function day06_part1( input ) {
	var _total = 0;
	
	var _h = array_length( input ),
		_w = array_length( input[0] );
	for( var i = 0; i < _w; i++ ) {
		var _operator;
		
		switch( string_char_at( input[_h-1][i], 1 ) ) {
			case "+": _operator = 0; break;
			case "*": _operator = 1; break;
		}
		
		var _solution = real( string_digits( input[0][i] ) );
		
		for( var j = 1; j < _h-1; j++ ) {
			if( _operator == 0 ) {
				_solution += real( string_digits( input[j][i] ) );
			} else {
				_solution *= real( string_digits( input[j][i] ) );
			}
		}
		
		_total += _solution;
	}
	
	return _total;
}

function day06_part2( input ) {
	var _total = 0;
	
	var _h = array_length( input ) - 1,
		_w = array_length( input[0] ) - 1;
	
	for( var i = _w; i >= 0; i-- ) {
		var _columns = string_length( input[0][i] ),
			_operator = string_char_at( input[_h][i], 1 );
		
		var _solution = 0;
		for( var j = _columns; j > 0; j-- ) {
			var _number = "";
			for( var k = 0; k < _h; k++ ) {
				_number += string_char_at( input[k][i], j );
			}
			
			if( _solution == 0 ) {
				_solution = real( string_digits( _number ) );
			} else {
				if( _operator == "*" ) {
					_solution *= real( string_digits( _number ) );
				} else {
					_solution += real( string_digits( _number ) );
				}
			}
		}
		
		_total += _solution;
	}
	
	return _total;
}