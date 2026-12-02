
function day02_input( file ) {
	var _input = input_string( file );
	return string_split( _input, "," );
}

function day02_part1( input ) {
	
	var _l = array_length( input ),
		_pair,
		_total = 0;
	for( var i = 0; i < _l; i++ ) {
		_pair = string_split( input[i], "-" );
		
		var _last = real( _pair[1] ),
			_digits;
			
		if( string_length( _pair[0] ) % 2 == 1 && string_length( _pair[0] ) == string_length( _pair[1] ) ) {
			//log( "Range " + string( _pair ) + " is all valid." );
			continue;
		}
		
		for( var j = real( _pair[0] ); j <= _last; j++ ) {
			_digits = digit_count( j );
			if( _digits % 2 == 1 ) {
				// skip to where IDs are even number in length as every odd number length ID is valid (non repeating)
				j = ( power( 10, _digits ) );
			} else {
				var _id = string( j ),
					_n = _digits / 2;
				if( string_copy( _id, 1, _n ) == string_copy( _id, _n + 1, _n ) ) {
					_total += j;
					//log( "In range " + string( _pair ) + ", ID " + string( j ) + " is invalid." );
				}
			}
		}
	}
	
	return _total;
}

function day02_part2( input ) {
	var _l = array_length( input ),
		_pair,
		_total = 0;
	
	// Separate ranges of different digit length
	var _id_ranges = [];
	for( var i = 0; i < _l; i++ ) {
		_pair = string_split( input[i], "-" );
		
		var _l1 = string_length( _pair[0] ),
			_l2 = string_length( _pair[1] );
		if( _l1 < _l2 ) {
			array_push( _id_ranges, _pair[0] + "-" + string_repeat( "9", _l1  ) );
			array_push( _id_ranges, "1"+string_repeat( "0", _l1 )+"-"+_pair[1] );
		} else {
			array_push( _id_ranges, input[i] );
		}
	}
	
	_l = array_length( _id_ranges );
	
	for( var i = 0; i < _l; i++ ) {
		var _valid_ids = [];
		_pair = string_split( _id_ranges[i], "-" );
		
		var _first = real( _pair[0] ),
			_last = real( _pair[1] ),
			_digits = digit_count( _first );
		
		// If the length of the ID is a prime, the only invalid ID could be a single repeated digit
		if( is_prime( _digits ) ) {	
			var number = _first,
				_add = real( string_repeat( "1", _digits ) ),
				_repeated = real( string_repeat( string_char_at( string(number), 1 ), _digits ) );
			
			while( _repeated <= _last ) {
				if( _repeated >= _first && _repeated <= _last ) {
					_total += _repeated;
					array_push( _valid_ids, _repeated );
					//log( "Range " + string(_pair) + " contains a prime length repeating ID: " + string(_repeated) );
				}
				_repeated += _add;
			}
		} else if( _digits > 1 ) {
			
			var number = _first;
			while( number < _last ) {
				var _repeated = real( string_repeat( string_char_at( string(number), 1 ), _digits ) );
				
				if( _repeated >= _first && _repeated <= _last ) {
					_total += _repeated;
					array_push( _valid_ids, _repeated );
				}
				
				if( _repeated >= _last ) break;
				
				number += power( 10, _digits-1 )-1;
			}
			
			for( var k = 2; k <= 6; k++ ) {
				if( k == _digits ) break;
				
				if( _digits % k == 0 ) {
					// Get first k numbers in the ID
					var multiplier = power( 10, ( _digits div k ) ),
						divider = power( 10, _digits - ( _digits div k ) ),
						start_point = _first div divider,
						whole_number = 0;
					
					while( whole_number < _last ) {					
						whole_number = 0;
						repeat( k-1 ) {
							whole_number += start_point;
							whole_number *= multiplier;
						}
						
						whole_number += start_point;
						
						if( whole_number >= _first && whole_number <= _last && !array_contains( _valid_ids, whole_number ) ) {
							_total += whole_number;
							array_push( _valid_ids, whole_number );
						} else if( whole_number >= _last ) { 
							break; 
						}
						
						start_point++;
					}
				}
			}
		}
			
		//log( string( _pair ) + " : " + string( _valid_ids ) );
	}
	
	return _total;
}