

function day04_input( file ) {
	return input_array( file, type_string );
}


function day04_part1( input ) {
	var _instructions = 0;
	
	var _letters,
		_colours = ["r","o","y","g","b","v"],
		_l;
	
	var _n = array_length( input );
	for( var i = 0; i < _n; i++ ) {
		_letters = string_letters( input[i] );
		if( _letters == "" || string_contains( input[i], _colours, contains_one ) ) {
			_instructions++;
			continue;
		}
		
		var _l = string_length( input[i] ),
			_chr,
			_next = "",
			_test = 1,
			_k,
			_barcode;
		
		for( var j = 1; j <= _l; j++ ) {
			_barcode = input[i]
			_chr = string_char_at( input[i], j );
			
			if( _chr != "?" ) {
				_k = 1;
				while( j + _test * _k <= _l ) {
					_next = string_char_at( _barcode, j + _test * _k );
					if( _next != "?" && _next != _chr ) {
						_test++;
						j = 0;
						break;
					} else {
						_barcode = string_set_byte_at( _barcode, j + _test * _k, ord(_chr) );
						_k++;
					}
				}
			}
		}
		
		_instructions += _test;
	}
	
	return _instructions;
}


function day04_part2( input ) {
	var _string = "",
		_l;
	
	_l = array_length( input );
	for( var i = 0; i < _l; i++ ) {
		_string += input[i];
	}
	
	var _chr,
		_next = "",
		_test = 1,
		_k,
		_barcode;
		
	var _l = string_length( _string);
	for( var i = 1; i <= _l; i++ ) {		
		_barcode = _string;
		_chr = string_char_at( _string, i );
		
		if( _chr != "?" ) {
			_k = 1;
			while( i + _test * _k <= _l ) {
				_next = string_char_at( _barcode, i + _test * _k );
				if( _next != "?" && _next != _chr ) {
					_test++;
					i = 0;
					break;
				} else {
					_barcode = string_set_byte_at( _barcode, i + _test * _k, ord(_chr) );
					_k++;
				}
			}
		}
	}
	
	return _test;
}