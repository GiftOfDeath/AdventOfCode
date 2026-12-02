

function day01_input( file ) {
	return input_array( file, type_real );
}

function day01_part1( input ) {
	var _count_contents = ds_map_create();
	
	var _l = array_length( input ),
		_a;
	for( var i = 0; i < _l; i++ ) {
		_a = _count_contents[? input[i]];
		
		if( _a == undefined ) {
			_count_contents[? input[i]] = 1;
		} else {
			_count_contents[? input[i]]++;
		}
	}
	
	var _arr = [[0,0], [0,0], [0,0]],
		_a;
	for( var i = ds_map_find_first( _count_contents ); i != undefined; i = ds_map_find_next( _count_contents, i ) ) {
		_a = _count_contents[? i];
		
		if( _a >= _arr[0][1] ) {
			_arr[2] = [_arr[1][0], _arr[1][1]];
			_arr[1] = [_arr[0][0], _arr[0][1]];
			_arr[0] = [real(i), _a];
		} else
		if( _a >= _arr[1][1] ) {
			_arr[2] = [_arr[1][0], _arr[1][1]];
			_arr[1] = [real(i), _a];
		} else
		if( _a > _arr[2][1] ) {
			_arr[2] = [real(i), _a];
		}
	}
	
	ds_map_destroy( _count_contents );
	
	//log( "The most numerous IDs: \n" +string(_arr[0][0] ) + " ("+ string( _arr[0][1] ) + ")\n" + string(_arr[1][0] ) + " ("+ string( _arr[1][1] ) + ")\n" + string(_arr[2][0] ) + " ("+ string( _arr[2][1] ) + ")" );
	
	return _arr[0][0] * _arr[1][0] * _arr[2][0];
}

function day01_part2( input ) {
	var _count_contents = ds_map_create();
	
	var _l = array_length( input ),
		_a;
	for( var i = 0; i < _l; i++ ) {
		_a = _count_contents[? input[i]];
		
		if( _a == undefined ) {
			_count_contents[? input[i]] = 1;
		} else {
			_count_contents[? input[i]]++;
		}
	}
	
	var _arr = [[0,100000], [0,1000000], [0,1000000]],
		_a;
	for( var i = ds_map_find_first( _count_contents ); i != undefined; i = ds_map_find_next( _count_contents, i ) ) {
		_a = _count_contents[? i];
		
		if( _a <= _arr[0][1] ) {
			_arr[2] = [_arr[1][0], _arr[1][1]];
			_arr[1] = [_arr[0][0], _arr[0][1]];
			_arr[0] = [real(i), _a];
		} else
		if( _a <= _arr[1][1] ) {
			_arr[2] = [_arr[1][0], _arr[1][1]];
			_arr[1] = [real(i), _a];
		} else
		if( _a < _arr[2][1] ) {
			_arr[2] = [real(i), _a];
		}
	}
	
	ds_map_destroy( _count_contents );
	
	log( "The least common IDs: \n" +string(_arr[0][0] ) + " ("+ string( _arr[0][1] ) + ")\n" + string(_arr[1][0] ) + " ("+ string( _arr[1][1] ) + ")\n" + string(_arr[2][0] ) + " ("+ string( _arr[2][1] ) + ")" );
	
	return _arr[0][0] * _arr[1][0] * _arr[2][0];
}