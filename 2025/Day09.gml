

function day09_input( file ) {
	var _input = [];
	
	var _file = file_text_open_read( file );
	
	while( !file_text_eof( _file ) ) {
		array_push( _input, string_split_numbers( string_strip( file_text_readln( _file ), ["\n","\r"] ), "," ) );
	}
	
	file_text_close( _file );
	
	return _input;
}

function day09_part1( input ) {
		
	var _l = array_length( input ),
		_largest = 0,
		_area;
	for( var i = 0; i < _l; i++ ) {
		for( var j = i+1; j < _l; j++ ) {
			_area = ( abs( input[i][0] - input[j][0] ) + 1 ) * ( abs( input[i][1] - input[j][1] ) + 1 );
			_largest = max( _largest,  _area );
		}
	}
	
	return _largest;
}

function day09_part2( input ) {
	
	return 0;
}