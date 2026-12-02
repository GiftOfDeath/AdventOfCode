

function day05_input( file ) {
	var _fresh = [],
		_ingredient = [],
		_line,
		_pos = 0;
	
	var _file = file_text_open_read( file );
	
	while( !file_text_eof( _file ) ) {
		_line = string_strip( file_text_readln( _file ), ["\r","\n"] );
		
		if( _line == "" ) {
			_pos++;
			continue;
		}
		
		if( _pos == 0 ) {
			array_push( _fresh, string_split_numbers( _line, "-" ) );
		} else {
			array_push( _ingredient, real( _line ) );
		}
	}
	
	file_text_close( _file );
	
	return [ _fresh, _ingredient ];
}

function day05_part1( input ) {
	var _freshness = input[0],
		_ingredient = input[1],
		_total = 0;
		
	var _l1 = array_length( _ingredient ),
		_l2 = array_length( _freshness );
	for( var i = 0; i < _l1; i++ ) {
		for( var j = 0; j < _l2; j++ ) {
			if( in_range( _ingredient[i], _freshness[j][0], _freshness[j][1] ) ) {
				_total++;
				break;
			}
		}
	}
	
	return _total;
}

function day05_part2( input ) {
	var _freshness = input[0],
		_new_fresh = [],
		_total = 0;
	
	// Combine ranges that overlap
	array_sort( _freshness, function( a, b ) { return ( a[0]-b[0] < 0 ) ? -1 : 1; } );
	
	var _l1 = array_length( _freshness ),
		_l2,
		_push; 
	for( var i = 0; i < _l1; i++ ) {
		
		_l2 = array_length( _new_fresh );
		_push = true;
		for( var j = 0; j < _l2; j++ ) {
			var _min1 = _freshness[i][0],
				_max1 = _freshness[i][1],
				_min2 = _new_fresh[j][0],
				_max2 = _new_fresh[j][1];
				
			if( ( in_range( _min1, _min2, _max2 ) || in_range( _max1, _min2, _max2 ) ) ||
				( in_range( _min2, _min1, _max1 ) || in_range( _max2, _min1, _max1 ) )) {
				
				_new_fresh[j] = [ min( _min1, _min2 ), max( _max1, _max2 ) ];
				_push = false;
				break;
			}
		}
		
		if( _push ) array_push( _new_fresh, _freshness[i] );
	}
	
	_l2 = array_length( _new_fresh );
	var _range;
	for( var i = 0; i < _l2; i++ ) {
		_range = _new_fresh[i][1] - _new_fresh[i][0];
		_total += _range+1;
	}
	
	return _total;
}