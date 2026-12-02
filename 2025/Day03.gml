

function day03_input( file ) {
	return input_array( file );
}

function day03_part1( input ) {
	var _joltage = 0,
		_turn_on;
	
	var _size = array_length(input);
	for( var i = 0; i < _size; i++ ) {
		var _battery_size = string_length( input[i] ),
			_biggest_l = 0,
			_biggest_r = 0,
			_stop;
		for( var j = 1; j < _battery_size; j++ ) {
			var _no = real( string_char_at( input[i], j ) );
			if( _no > _biggest_l ) {
				_biggest_l = _no;
				_stop = j;
				if( _no == 9 ) break;
			}
		}
		
		for( var j = _battery_size; j > _stop; j-- ) {
			var _no = real( string_char_at( input[i], j ) );
			if( _no > _biggest_r ) {
				_biggest_r = _no;
				
				if( _no == 9 ) break;
			}
		}
				
		_turn_on = _biggest_l * 10 + _biggest_r;
		
		_joltage += _turn_on;
	}
	
	return _joltage;
}

function day03_part2( input ) {
	var _joltage = 0,
		_batteries = 12;
	
	var _size = array_length(input);
	for( var i = 0; i < _size; i++ ) {
		var _battery_size = string_length( input[i] ),
			_biggest_l = 0,
			_turned_on = 0,
			_start = 1,
			_limit,
			_turn_on = 0;
		
		repeat( _batteries ) {
			_turn_on *= 10;
			_limit = _battery_size - _batteries + _turned_on + 1;
			
			for( var j = _start; j <= _limit; j++ ) {
				var _no = real( string_char_at( input[i], j ) );
				if( _no > _biggest_l ) {
					_biggest_l = _no;
					_start = j+1;
					if( _no == 9 ) break;
				}
			}
			
			_turn_on += _biggest_l;
			_biggest_l = 0;
			_turned_on++;
		}
		
		_joltage += _turn_on;
	}
	
	return _joltage;
}