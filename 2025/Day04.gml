

function day04_input( file ) {
	var raw_input = input_array( file );
	
	var grid = [];
	
	var _l = array_length( raw_input ),
		_cols = string_length( raw_input[0] );
	for( var i = 0; i < _l; i++ ) {
		
		for( var j = 1; j <= _cols; j++ ) {
			grid[i][j-1] = ( string_char_at( raw_input[i], j ) == "." ) ? 0 : 1;
		}
	}
	
	return grid;
}

function day04_part1( input ) {
	var _h = array_length( input ),
		_w = array_length( input[0] ),
		_neighbours,
		_movable_rolls = 0;
	
	for( var i = 0; i < _h; i++ ) {
		for( var j = 0; j < _w; j++ ) {
			_neighbours = 0;
			
			if( input[i][j] == 1 ) { // if the cell has a paper roll in it, check the neighbours
				if( i > 0 ) {
					if( j > 0 && input[i-1][j-1]	== 1 ) _neighbours++;
					if( input[i-1][j]				== 1 ) _neighbours++;
					if( j < _w-1 && input[i-1][j+1] == 1 ) _neighbours++;
				}
				
				if( j > 0 && input[i][j-1]    == 1 ) _neighbours++;
				if( j < _w-1 && input[i][j+1] == 1 ) _neighbours++;
				
				if( i < _h-1 ) {
					if( j > 0 && input[i+1][j-1]	== 1 ) _neighbours++;
					if( input[i+1][j]				== 1 ) _neighbours++;
					if( j < _w-1 && input[i+1][j+1] == 1 ) _neighbours++;
				}
				
				if( _neighbours <= 3 ) {
					_movable_rolls++;
				}
			}
		}
	}
	
	return _movable_rolls;
}

function day04_part2( input ) {
	var _h = array_length( input ),
		_w = array_length( input[0] ),
		_neighbours,
		_movable_rolls = 0,
		_moved;
	
	do {
		_moved = 0;
		for( var i = 0; i < _h; i++ ) {
			for( var j = 0; j < _w; j++ ) {
				_neighbours = 0;
			
				if( input[i][j] == 1 ) { // if the cell has a paper roll in it, check the neighbours
					if( i > 0 ) {
						if( j > 0 && input[i-1][j-1]	== 1 ) _neighbours++;
						if( input[i-1][j]				== 1 ) _neighbours++;
						if( j < _w-1 && input[i-1][j+1] == 1 ) _neighbours++;
					}
				
					if( j > 0 && input[i][j-1]    == 1 ) _neighbours++;
					if( j < _w-1 && input[i][j+1] == 1 ) _neighbours++;
				
					if( i < _h-1 ) {
						if( j > 0 && input[i+1][j-1]	== 1 ) _neighbours++;
						if( input[i+1][j]				== 1 ) _neighbours++;
						if( j < _w-1 && input[i+1][j+1] == 1 ) _neighbours++;
					}
				
					if( _neighbours <= 3 ) {
						input[i][j] = 0;
						_movable_rolls++;
						_moved++;
					}
				}
			}
		}
	} until ( _moved == 0 );
	
	return _movable_rolls;
}