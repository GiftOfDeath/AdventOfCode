

function day09_input( file ) {
	var input = input_array(file);
	
	var _l = array_length( input ),
		_rl = string_length( input[0] );
	for( var i = 0; i < _l; i++ ) {
		var _row = [];
		
		for( var j = 1; j <= _rl; j++ ) {
			array_push( _row, string_byte_at( input[i], j ) );
		}
		
		input[i] = _row;
	}
	
	return input;
}

function day09_part1( input ) {
	var _possible_traces,
		_fixed_traces = 1,
		_h = array_length( input ),
		_w = array_length( input[0] ),
		_neighbours;
		
	while( _fixed_traces > 0 ) {
		_fixed_traces = 0;
		for( var i = 0; i < _h; i++ ) {
			for( var j = 0; j < _w; j++ ) {
				if( input[i][j] != ord(".") || input[i][j] == ord("#") ) {
					continue;
				}
				
				_neighbours[0] = ( i > 0 )    ? input[i-1][j] : ord("#");
				_neighbours[1] = ( j < _w-1 ) ? input[i][j+1] : ord("#");
				_neighbours[2] = ( i < _h-1 ) ? input[i+1][j] : ord("#");
				_neighbours[3] = ( j > 0 )    ? input[i][j-1] : ord("#");
				
				// If more than 2 neighbours are blocked, can't have a trace
				var _blocked = 0;
				for( var k = 0; k < 4; k++ ) {
					if( _neighbours[k] == ord("#") ) _blocked++;
				}
				
				if( _blocked > 2 ) continue;
				
				
				// Check for traces that *can* but present
				if( ( _neighbours[0] == ord( "F" ) || _neighbours[0] == ord( "7" ) || _neighbours[0] == ord( "|" ) ) && ( _neighbours[1] == ord( "7" ) || _neighbours[1] == ord( "J" ) || _neighbours[1] == ord( "-" ) ) ) {
					input[i][j] = ord( "L" );
					_fixed_traces++;
					continue;
				} else
				if( ( _neighbours[1] == ord( "7" ) || _neighbours[1] == ord( "J" ) || _neighbours[1] == ord( "-" ) ) && ( _neighbours[2] == ord( "L" ) || _neighbours[2] == ord( "J" ) || _neighbours[2] == ord( "|" ) ) ) {
					input[i][j] = ord( "F" );
					_fixed_traces++;
					continue;
				} else
				if( ( _neighbours[2] == ord( "L" ) || _neighbours[2] == ord( "J" ) || _neighbours[2] == ord( "|" ) ) && ( _neighbours[3] == ord( "L" ) || _neighbours[3] == ord( "F" ) || _neighbours[3] == ord( "-" ) ) ) {
					input[i][j] = ord( "7" );
					_fixed_traces++;
					continue;
				} else
				if( ( _neighbours[3] == ord( "L" ) || _neighbours[3] == ord( "F" ) || _neighbours[3] == ord( "-" ) ) && ( _neighbours[0] == ord( "F" ) || _neighbours[0] == ord( "7" ) || _neighbours[0] == ord( "|" ) ) ) {
					input[i][j] = ord( "J" );
					_fixed_traces++;
					continue;
				} else 
				if( ( _neighbours[0] == ord( "F" ) || _neighbours[0] == ord( "7" ) || _neighbours[0] == ord( "|" ) ) && ( _neighbours[2] == ord( "L" ) || _neighbours[2] == ord( "J" ) || _neighbours[2] == ord( "|" ) ) ) {
					input[i][j] = ord( "|" );
					_fixed_traces++;
					continue;
				} else
				if( ( _neighbours[1] == ord( "7" ) || _neighbours[1] == ord( "J" ) || _neighbours[1] == ord( "-" ) ) && ( _neighbours[3] == ord( "L" ) || _neighbours[3] == ord( "F" ) || _neighbours[3] == ord( "-" ) ) ) {
					input[i][j] = ord( "-" );
					_fixed_traces++;
					continue;
				}
				
				
				// Deduct possible traces until one left
				_possible_traces = [ord("F"),ord("7"),ord("J"),ord("L"),ord("-"),ord("|")];
				
				// Top
				if( _neighbours[0] == ord( "#" ) || _neighbours[0] == ord( "J" ) || _neighbours[0] == ord( "L" ) || _neighbours[0] == ord( "-" ) ) {
					_possible_traces[2] = 0; 
					_possible_traces[3] = 0; 
					_possible_traces[5] = 0; 
				}
				
				if( _neighbours[0] == ord( "F" ) || _neighbours[0] == ord( "7" ) || _neighbours[0] == ord( "|" ) ) {
					_possible_traces[0] = 0; 
					_possible_traces[1] = 0; 
				}
				
				// Right
				if( _neighbours[1] == ord( "#" ) || _neighbours[1] == ord( "L" ) || _neighbours[1] == ord( "F" ) || _neighbours[1] == ord( "|" ) ) {
					_possible_traces[0] = 0; 
					_possible_traces[3] = 0; 
					_possible_traces[4] = 0; 
				}
				
				if( _neighbours[1] == ord( "7" ) || _neighbours[1] == ord( "J" ) || _neighbours[1] == ord( "-" ) ) {
					_possible_traces[1] = 0; 
					_possible_traces[2] = 0; 
				}
				
				// Bottom
				if( _neighbours[2] == ord( "#" ) || _neighbours[2] == ord( "F" ) || _neighbours[2] == ord( "7" ) || _neighbours[2] == ord( "-" ) ) {
					_possible_traces[0] = 0; 
					_possible_traces[1] = 0; 
					_possible_traces[5] = 0; 
				}
				
				if( _neighbours[2] == ord( "J" ) || _neighbours[2] == ord( "L" ) || _neighbours[2] == ord( "|" ) ) {
					_possible_traces[2] = 0; 
					_possible_traces[3] = 0; 
				}
				
				// Left
				if( _neighbours[3] == ord( "#" ) || _neighbours[3] == ord( "J" ) || _neighbours[3] == ord( "7" ) || _neighbours[3] == ord( "|" ) ) {
					_possible_traces[1] = 0; 
					_possible_traces[2] = 0; 
					_possible_traces[4] = 0; 
				}
				
				if( _neighbours[3] == ord( "F" ) || _neighbours[3] == ord( "L" ) || _neighbours[3] == ord( "-" ) ) {
					_possible_traces[0] = 0; 
					_possible_traces[3] = 0;
				}
				
				var _count = 0,
					_trace;
				for( var k = 0; k < 6; k++ ) {
					if( _possible_traces[k] != 0 ) {
						_count++;
						if( _count > 1 ) break;
						_trace = _possible_traces[k];
					}
				}
				
				if( _count == 1 ) {
					input[i][j] = _trace;
					_fixed_traces++;
				} 
			}
		}
	}
	
	var _print_times = ds_map_create();
	_print_times[? ord("|")] = 2;
	_print_times[? ord("-")] = 3;
	_print_times[? ord("F")] = 5;
	_print_times[? ord("7")] = 7;
	_print_times[? ord("L")] = 11;
	_print_times[? ord("J")] = 13;
	
	var _print_time = 0;
	for( var i = 0; i < _h; i++ ) {
		for( var j = 0; j < _w; j++ ) {
			if( input[i][j] == ord(".") || input[i][j] == ord("#") ) continue;
			
			_print_time += ( 1 + i + ( j * 1000 ) ) * _print_times[? input[i][j]];
		}
	}
	
	ds_map_destroy( _print_times );
	
	return _print_time;
}

function day09_part2( input ) {
	var _possible_traces,
		_broken_traces = 10000000000,
		_h = array_length( input ),
		_w = array_length( input[0] ),
		_neighbours;
	
	function get_potential_traces( neighbours ) {
		var _potential_traces = [];
		
		// Check for traces that *can* but present
		if( ( neighbours[0] == ord( "F" ) || neighbours[0] == ord( "7" ) || neighbours[0] == ord( "|" ) ) && ( neighbours[1] == ord( "7" ) || neighbours[1] == ord( "J" ) || neighbours[1] == ord( "-" ) ) ) {
			_potential_traces[0] = ord( "L" );
		} else
		if( ( neighbours[1] == ord( "7" ) || neighbours[1] == ord( "J" ) || neighbours[1] == ord( "-" ) ) && ( neighbours[2] == ord( "L" ) || neighbours[2] == ord( "J" ) || neighbours[2] == ord( "|" ) ) ) {
			_potential_traces[0] = ord( "F" );
		} else
		if( ( neighbours[2] == ord( "L" ) || neighbours[2] == ord( "J" ) || neighbours[2] == ord( "|" ) ) && ( neighbours[3] == ord( "L" ) || neighbours[3] == ord( "F" ) || neighbours[3] == ord( "-" ) ) ) {
			_potential_traces[0] = ord( "7" );
		} else
		if( ( neighbours[3] == ord( "L" ) || neighbours[3] == ord( "F" ) || neighbours[3] == ord( "-" ) ) && ( neighbours[0] == ord( "F" ) || neighbours[0] == ord( "7" ) || neighbours[0] == ord( "|" ) ) ) {
			_potential_traces[0] = ord( "J" );
		} else 
		if( ( neighbours[0] == ord( "F" ) || neighbours[0] == ord( "7" ) || neighbours[0] == ord( "|" ) ) && ( neighbours[2] == ord( "L" ) || neighbours[2] == ord( "J" ) || neighbours[2] == ord( "|" ) ) ) {
			_potential_traces[0] = ord( "|" );
		} else
		if( ( neighbours[1] == ord( "7" ) || neighbours[1] == ord( "J" ) || neighbours[1] == ord( "-" ) ) && ( neighbours[3] == ord( "L" ) || neighbours[3] == ord( "F" ) || neighbours[3] == ord( "-" ) ) ) {
			_potential_traces[0] = ord( "-" );
		} else {
			// Deduct possible traces until one left
			var _possible_traces = [ord("F"),ord("7"),ord("J"),ord("L"),ord("-"),ord("|")];
				
			// Top
			if( neighbours[0] == ord( "#" ) || neighbours[0] == ord( "J" ) || neighbours[0] == ord( "L" ) || neighbours[0] == ord( "-" ) ) {
				_possible_traces[2] = 0; 
				_possible_traces[3] = 0; 
				_possible_traces[5] = 0; 
			}
				
			if( neighbours[0] == ord( "F" ) || neighbours[0] == ord( "7" ) || neighbours[0] == ord( "|" ) ) {
				_possible_traces[0] = 0; 
				_possible_traces[1] = 0; 
				_possible_traces[4] = 0; 
			}
				
			// Right
			if( neighbours[1] == ord( "#" ) || neighbours[1] == ord( "L" ) || neighbours[1] == ord( "F" ) || neighbours[1] == ord( "|" ) ) {
				_possible_traces[0] = 0; 
				_possible_traces[3] = 0; 
				_possible_traces[4] = 0; 
			}
				
			if( neighbours[1] == ord( "7" ) || neighbours[1] == ord( "J" ) || neighbours[1] == ord( "-" ) ) {
				_possible_traces[1] = 0; 
				_possible_traces[2] = 0; 
				_possible_traces[5] = 0; 
			}
				
			// Bottom
			if( neighbours[2] == ord( "#" ) || neighbours[2] == ord( "F" ) || neighbours[2] == ord( "7" ) || neighbours[2] == ord( "-" ) ) {
				_possible_traces[0] = 0; 
				_possible_traces[1] = 0; 
				_possible_traces[5] = 0; 
			}
				
			if( neighbours[2] == ord( "J" ) || neighbours[2] == ord( "L" ) || neighbours[2] == ord( "|" ) ) {
				_possible_traces[2] = 0; 
				_possible_traces[3] = 0; 
				_possible_traces[4] = 0; 
			}
				
			// Left
			if( neighbours[3] == ord( "#" ) || neighbours[3] == ord( "J" ) || neighbours[3] == ord( "7" ) || neighbours[3] == ord( "|" ) ) {
				_possible_traces[1] = 0; 
				_possible_traces[2] = 0; 
				_possible_traces[4] = 0; 
			}
				
			if( neighbours[3] == ord( "F" ) || neighbours[3] == ord( "L" ) || neighbours[3] == ord( "-" ) ) {
				_possible_traces[0] = 0; 
				_possible_traces[3] = 0;
				_possible_traces[5] = 0; 
			}
				
			for( var k = 0; k < 6; k++ ) {
				if( _possible_traces[k] != 0 ) {
					array_push( _potential_traces, _possible_traces[k] );
				}
			}
		}
		
		return _potential_traces;
	}
		
	function follow_trace( xx, yy, prev, trace ) {
		if( trace == ord("-") ) {
			xx += ( prev[0] < xx ) ? 1 : -1;
		} else
		if( trace == ord("|") ) {
			yy += ( prev[1] < yy ) ? 1 : -1;
		} else
		if( trace == ord("F") ) {
			if( prev[0] == xx ) {
				xx++;
			} else {
				yy++;
			}
		} else
		if( trace == ord("7") ) {
			if( prev[0] == xx ) {
				xx--;
			} else {
				yy++;
			}
		} else
		if( trace == ord("J") ) {
			if( prev[0] == xx ) {
				xx--;
			} else {
				yy--;
			}
		} else
		if( trace == ord("L") ) {
			if( prev[0] == xx ) {
				xx++;
			} else {
				yy--;
			}
		}
		
		return [xx,yy]
	}
	
	while( _broken_traces > 0 ) {
		_broken_traces = 0;
		
		for( var i = 0; i < _h; i++ ) {
			for( var j = 0; j < _w; j++ ) {
				if( input[i][j] != ord(".") || input[i][j] == ord("#") ) {
					continue;
				}
				
				_neighbours[0] = ( i > 0 )    ? input[i-1][j] : ord("#");
				_neighbours[1] = ( j < _w-1 ) ? input[i][j+1] : ord("#");
				_neighbours[2] = ( i < _h-1 ) ? input[i+1][j] : ord("#");
				_neighbours[3] = ( j > 0 )    ? input[i][j-1] : ord("#");
				
				var _potential_traces = get_potential_traces( _neighbours );
				
				var _count = array_length( _potential_traces );
				
				if( _count > 0 ) {
					if( _count == 1 ) {
						input[i][j] = _potential_traces[0];
					} else {
						var _x, _y,
							_prev
							
							
						var _checked_for_neighbour = false;
						
						// Find the other end of the path and check if a trace shape would cause a closed loop
						for( var k = 0; k < array_length( _potential_traces ); k++ ) {
							if( array_length( _potential_traces ) == 1 ) break;
							input[i][j] = _potential_traces[k];
							
							if( !_checked_for_neighbour ) {
								_prev = [j,i];
							
								if( _neighbours[0] == ord("7") || _neighbours[0] == ord("F") || _neighbours[0] == ord("|") ) {
									_x = j;
									_y = i-1;
								} else
								if( _neighbours[1] == ord("7") || _neighbours[1] == ord("J") || _neighbours[1] == ord("-") ) {
									_x = j+1;
									_y = i;
								} else
								if( _neighbours[2] == ord("L") || _neighbours[2] == ord("J") || _neighbours[2] == ord("|") ) {
									_x = j;
									_y = i+1;
								} else
								if( _neighbours[3] == ord("F") || _neighbours[3] == ord("L") || _neighbours[3] == ord("-") ) {
									_x = j-1;
									_y = i;
								} else {
									break;
								}
							
								var _trace, _pos;
								while( input[_y][_x] != ord(".") ) {
									_trace = input[_y][_x];
								
									_pos = follow_trace( _x, _y, _prev, _trace );
										_prev = [_x,_y];
										_x = _pos[0];
										_y = _pos[1];
								}
								_checked_for_neighbour = true;
							}
							
							// If the end of the path is a neighbouring tile
							if( abs( j-_x ) + abs( i-_y ) == 1 ) {
								_neighbours[0] = ( _y > 0 )    ? input[_y-1][_x] : ord("#");
								_neighbours[1] = ( _x < _w-1 ) ? input[_y][_x+1] : ord("#");
								_neighbours[2] = ( _y < _h-1 ) ? input[_y+1][_x] : ord("#");
								_neighbours[3] = ( _x > 0 )    ? input[_y][_x-1] : ord("#");
								
								var _potential_loop = get_potential_traces( _neighbours );
								if( array_length( _potential_loop ) == 1 ) {
									var _test_pos = follow_trace( _x, _y, _prev, _potential_loop[0] );
									if( _test_pos[0] == j && _test_pos[1] == i ) {
										array_delete( _potential_traces, k, 1 );
										k--;
									}
								}
							} else {
								break;
							}
						}
						
						if( array_length( _potential_traces ) == 1 ) {
							input[i][j] = _potential_traces[0];
						} else {
							input[i][j] = ord(".");
						}
					}
				}
				
				if( input[i][j] == ord(".") ) {
					_broken_traces++;
				}
			}
		}
	}
	
	var _print_times = ds_map_create();
	_print_times[? ord("|")] = 2;
	_print_times[? ord("-")] = 3;
	_print_times[? ord("F")] = 5;
	_print_times[? ord("7")] = 7;
	_print_times[? ord("L")] = 11;
	_print_times[? ord("J")] = 13;
	
	var _print_time = 0;
	for( var i = 0; i < _h; i++ ) {
		for( var j = 0; j < _w; j++ ) {
			if( input[i][j] == ord(".") || input[i][j] == ord("#") ) continue;
			
			_print_time += ( 1 + i + ( j * 1000 ) ) * _print_times[? input[i][j]];
		}
	}
	
	ds_map_destroy( _print_times );
	
	return _print_time;
}