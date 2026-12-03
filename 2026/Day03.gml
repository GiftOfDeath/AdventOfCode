

function day03_input( file ) {
	var _array = string_split( string_strip( input_string( file ), "\r" ), "\n" ),
		_str;
		
	for( var i = 0; i < array_length( _array ); i++ ) {
		_str = _array[i];
		_array[i] = [];
		for( var j = 1; j <= string_length( _str ); j++ ) {
			array_push( _array[i], string_byte_at(_str, j) );
		}
	}
	
	return _array;
}

function day03_part1( input ) {
	var _squares = 0;
	
	var _height = array_length( input ),
		_width = array_length( input[0] ),
		_k;

	for( var i = 0; i < _height; i++ ) {
		for( var j = 0; j < _width; j++ ) {
			if( input[i][j] == ord("#") ) {
				_k = 1;
				while( i+_k < _height && j+_k < _width ) {
					if( input[i+_k][j+_k] == ord( "#" ) && input[i+_k][j] == ord( "#" ) && input[i][j+_k] == ord( "#" ) ) {
						_squares++;
					}
					_k++;
				}
			}
		}
	}
	
	return _squares;
}

function day03_part2( input ) {
	var _squares = 0;
	
	var _height = array_length( input ),
		_width = array_length( input[0] ),
		_k, _l,
		_c1, _c2, _c3;
	
	for( var i = 0; i < _height; i++ ) {
		for( var j = 0; j < _width; j++ ) {
			if( input[i][j] == ord("#") ) {
				_k = 1;
				while( i+_k < _height && j+_k < _width ) {
					_l = 1;
					
					if( input[i+_k][j+_k] == ord( "#" ) && input[i+_k][j] == ord( "#" ) && input[i][j+_k] == ord( "#" ) ) {
						_squares++;
					}
					
					while( i + _k + _l < _height && j - _l >= 0 ) {
						
						_c1[0] = i + _l;
						_c1[1] = j + _k;
						
						_c2[0] = i + _k + _l;
						_c2[1] = j + _k - _l;
						
						_c3[0] = i + _k;
						_c3[1] = j - _l;
						
						if( input[_c1[0]][_c1[1]] == ord( "#" ) && input[_c2[0]][_c2[1]] == ord( "#" ) && input[_c3[0]][_c3[1]] == ord( "#" ) ) {
							_squares++;
						}
						
						_l++;
					}
					
					_k++;
				}
			}
		}
	}
	
	return _squares;
}