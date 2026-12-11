

function day06_input( file ) {
	var _input = input_array( file );
	
	for( var i = 0; i < array_length( _input ); i++ ) {
		_input[i] = string_split_numbers( string_replace( _input[i], "-", "," ), "," );
	}
	
	return _input;
}

function day06_part1( input ) {
		
	// Insert lights that don't have a connections list
	var _l = array_length( input );
	for( var i = 0; i < _l; i++ ) {
		for( var j = 1; j < array_length( input[i] ); j++ ) {
			
			for( var k = 0; k < array_length( input ); k++ ) {
				if( input[k][0] == input[i][j] ) break;
				
				if( k == array_length( input )-1 ) {
					array_push( input, [input[i][j]] );
				}
			}
		}
	}
	
	var _length = array_length(input);
	
	// List all connections for every light
	for( var i = 0; i < _length; i++ ) {
		for( var j = 0; j < _length; j++ ) {
			if( j == i ) continue;
			
			if( array_contains( input[j], input[i][0] ) ) {
				if( !array_contains( input[i], input[j][0] ) ) {
					array_push( input[i], input[j][0] );
				}
			}
			
			if( array_length( input[i] ) == 5 ) break;
		}
	}
	
	// Sort them for funsies and create a grid for the lights
	array_sort( input, function( a, b ) { return array_length(a) - array_length(b); } );
	
	var _side = sqrt( _length ),
		_grid = [],
		_light,
		_connections;
	
	for( var i = _side-1; i >= 0; i-- ) {
		_grid[i] = array_create( _side, 0 );
	}
	
	var _placed = [];
	
	// Because of the sorting we know which 4 are the corners, pick the first one
	_grid[0][0] = input[0][0];
	_grid[0][1] = input[0][1];
	_grid[1][0] = input[0][2];
	
	array_push( _placed, _grid[0][0], _grid[0][1], _grid[1][0] );

	for( var i = 0; i < _side; i++ ) {
		for( var j = 0; j < _side; j++ ) {
			if( _grid[i][j] == 0 ) {
				for( var k = 0; k < _length; k++ ) {
					_light = input[k];
					
					if( array_get_index( _placed, _light[0] ) > -1 ) continue;
					
					_connections = array_length( _light );
					
					if( ( i == 0 && j == _side-1 ) || ( i == _side-1 && j == 0 ) || ( i == _side-1 && j == _side-1 ) ) { 
						if( _connections == 3 ) {
							var _x = (j == 0) ? 0   : j-1,
								_y = (j == 0) ? i-1 : i;
								
							if( array_contains( [_light[1],_light[2]], _grid[_y][_x] ) ) {
								_grid[i][j] = _light[0];
								array_push( _placed, _light[0] );
								break;
							}
						} else if( _connections == 4 ) {
							break;
						}
					} else
					if( j == 0 || j == _side-1 || i == 0 || i == _side-1 ) {
						if( _connections == 4 ) {
							var _x = (j == 0) ? 0   : j-1,
								_y = (j == 0) ? i-1 : i;
								
							if( array_contains( [_light[1],_light[2],_light[3]], _grid[_y][_x] ) &&
								( i == 0 || array_contains( [_light[1],_light[2],_light[3]], _grid[i-1][j] ) ) ) {
								_grid[i][j] = _light[0];
								array_push( _placed, _light[0] );
								break;
							}
						} else if( _connections == 5 ) {
							break;
						}
					} else if( i > 0 && i < _side-1 && j > 0 && j < _side-1 ) {
						if( _connections == 5 ) {
							if( array_contains( [_light[1],_light[2],_light[3],_light[4]], _grid[i-1][j] ) && 
								array_contains( [_light[1],_light[2],_light[3],_light[4]], _grid[i][j-1] ) ) {
									_grid[i][j] = _light[0];
									array_push( _placed, _light[0] );
									break;
							}
						}
					}
				}
			}
		}
	}
	
	/*var _str;
	for( var i = 0; i < _side; i++ ) {
		 _str = "";
		for( var j = 0; j < _side; j++ ) {
			_str += string_format( _grid[i][j], 4, 0 ) + " - ";
		}
		log( string_copy( _str, 1, string_length( _str )-3 ) );
	}*/
	
	array_push( input, _grid );
	
	return [_grid[_side div 2][_side div 2]];
}

function day06_part2( input ) {
	
	input = input[ array_length(input)-1 ];
	
	var _light_1,
		_light_2,
		_light_3,
		_light_2026;
	
	var _side = array_length(input);
	for( var i = 0; i < _side; i++ ) {
		for( var j = 0; j < _side; j++ ) {
			if( input[i][j] == 1 ) {
				_light_1 = [j,i];
			} else 
			if( input[i][j] == 2 ) {
				_light_2 = [j,i];
			} else
			if( input[i][j] == 3 ) {
				_light_3 = [j,i];
			} else
			if( input[i][j] == 2026 ) {
				_light_2026 = [j,i];
			}
		}
	}
	
	//The light with ID 1 goes at coordinates 47,30.
	//The light with ID 2 goes at coordinates 29,59.
	//The light with ID 3 goes at coordinates 56,35.
	var _displacement = [ 47-_light_1[0], 30-_light_1[1] ];
	_light_1 = [ 47, 30 ];
	
	_light_2[0] += _displacement[0];
	_light_2[1] += _displacement[1];
	
	_light_3[0] += _displacement[0];
	_light_3[1] += _displacement[1];
	
	_light_2026[0] += _displacement[0];
	_light_2026[1] += _displacement[1];
	
	// Lol just calculate the correct orientation by hand ¯\_(ツ)_/¯
	// I'll make a real solution soon I swear
	
	/*if( _light_2[0] == 29 ) {
		
	}*/
	
	log( _light_1 );
	log( _light_2 );
	log( _light_3 );
	log( _light_2026 );
	
	return 0;
}