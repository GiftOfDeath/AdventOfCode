

function day07_input( file ) {
	return input_2d_array( file );
}

function day07_part1( input ) {
	
	var _w = array_length( input[0] ),
		_h = array_length( input ),
		_startX,
		_total = 0;
	
	for( var i = 0; i < _w; i++ ) {
		if( input[0][i] == "S" ) {
			_startX = i;
			break;
		}
	}
	
	var _beams_cur = [_startX],
		_beams_next,
		_l,
		_splits;
	for( var i = 2; i < _h; i += 2 ) {
		_l = array_length( _beams_cur );
		_beams_next = [];
		for( var j = 0; j < _l; j++ ) {
			var _x = _beams_cur[j];
			if( input[i][_x] == "^" ) {
				if( !array_contains( _beams_next, _x-1 ) ) array_push( _beams_next, _x-1 );
				if( !array_contains( _beams_next, _x+1 ) ) array_push( _beams_next, _x+1 );
				array_delete( _beams_cur, j, 1 );
				_l--;
				j--;
				
				_total++;
			}
		}
		
		_splits = array_length( _beams_next );
		for( var j = 0; j < _splits; j++ ) {
			if( !array_contains( _beams_cur, _beams_next[j] ) ) array_push( _beams_cur, _beams_next[j] );
		}
	}
	
	return _total;
}

function day07_part2( input ) {
	
	var _w = array_length( input[0] ),
		_h = array_length( input ),
		_startX,
		_total = 1;
	
	for( var i = 0; i < _w; i++ ) {
		if( input[0][i] == "S" ) {
			_startX = i;
			break;
		}
	}
	
	var _beams_cur = [],
		_beams_next,
		_l,
		_beam,
		_x;
		
	array_push( _beams_cur, [_startX,1] );
	for( var i = 2; i < _h; i += 2 ) {
		_l = array_length( _beams_cur );
		_beams_next = array_create( _w, 0 );
		for( var j = 0; j < _l; j++ ) {
			_beam = _beams_cur[j];
			_x = _beam[0];
			if( input[i][_x] == "^" ) {
				_beams_next[_x-1] += _beam[1];
				_beams_next[_x+1] += _beam[1];
				
				array_delete( _beams_cur, j, 1 );
				_l--;
				j--;
				
				_total += _beam[1];
			}
		}
		
		for( var j = 0; j < _w; j++ ) {
			array_push( _beams_cur, [j,_beams_next[j]] );
		}
	}
	
	return _total;
}