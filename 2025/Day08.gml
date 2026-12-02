

function day08_input( file ) {
	var input = [];
	
	function junction_box( x_pos, y_pos, z_pos ) constructor {
		xx = x_pos;
		yy = y_pos;
		zz = z_pos;
		box_name = string(xx)+","+string(yy)+","+string(zz);
		
		nearestPoint = undefined;
		nearestDist  = 10000000000;
		
		check_distance = function( distance, junction ) {
			if( distance < nearestDist ) {
				nearestPoint = junction;
				nearestDist = distance;
			}
		}
	}
	
	var _file = file_text_open_read( file ),
		_line,
		_junction_box;
	
	while( !file_text_eof( _file ) ) {
		_line = string_split_numbers( string_strip( file_text_readln( _file ), ["\n","\r"] ), "," );
		array_push( input, new junction_box( _line[0], _line[1], _line[2] ) );
	}
	
	file_text_close( _file );
	
	return input;
}

function day08_part1( input ) {
	var _boxes = array_length( input ),
		_circuits = [];
	
	var _distance,
		_junction1,
		_junction2;
	for( var i = 0; i < _boxes; i++ ) {
		_junction1 = input[i];
		
		for( var j = i+1; j < _boxes; j++ ) {
			_junction2 = input[j];
			
			_distance = sqr(_junction1.xx-_junction2.xx) + sqr( _junction1.yy-_junction2.yy ) + sqr( _junction1.zz-_junction2.zz );
			
			_junction1.check_distance( _distance, _junction2 );
			_junction2.check_distance( _distance, _junction1 );
		}
	}
	
	array_sort( input, function( a, b ) { return ( a.nearestDist < b.nearestDist ) ? -1 : 1; } );
	
	for( var i = 0; i < array_length( input ); i++ ) {
		log( input[i].box_name + " - " + string( input[i].nearestDist ) + " (" + input[i].nearestPoint.box_name + ")" );
	}
	log("");
	//array_push( _circuits, [input[0],input[1]] );
	
	var _add_new,
		i = 0,
		_connections = 0,
		_made_connections = ds_map_create();
		
	while( _connections < 10 ) {
		_add_new = true;
		
		for( var j = 0; j < array_length( _circuits ); j++ ) {
			var _hasBox1 = array_contains( _circuits[j], input[i] ),
				_hasBox2 = array_contains( _circuits[j], input[i].nearestPoint );
			
			if( !_hasBox1 && !_hasBox2 ) continue;
			
			_add_new = false;
			
			if( (_hasBox1 && _hasBox2 )  ) { // && ds_map_find_value( _made_connections, input[i].box_name+"-"+input[i].nearestPoint.box_name ) == true
				break;
			}
			
			ds_map_add( _made_connections, input[i].box_name+"-"+input[i].nearestPoint.box_name, true );
			ds_map_add( _made_connections, input[i].nearestPoint.box_name+"-"+input[i].box_name, true );
			_connections++;
			
			if( !_hasBox1 ) {
				array_push( _circuits[j], input[i] );
			} else {
				array_push( _circuits[j], input[i].nearestPoint );
			}
			
			break;
		}
		
		if( _add_new ) {
			array_push( _circuits, [input[i], input[i].nearestPoint] );
			ds_map_add( _made_connections, input[i].box_name+"-"+input[i].nearestPoint.box_name, true );
			ds_map_add( _made_connections, input[i].nearestPoint.box_name+"-"+input[i].box_name, true );
			_connections++;
		}
		
		i++;
	}
	
	for(; i < array_length(input); i++ ) {
		array_push( _circuits, [input[i]] );
	}
	
	ds_map_destroy( _made_connections );
	
	array_sort( _circuits, function( a, b ) { return array_length(a) < array_length(b) ? 1 : -1; } );
	
	for( var i = 0; i < array_length( _circuits ); i++ ) {
		var _line = "";
		for( var j = 0; j < array_length( _circuits[i] ); j++ ) {
			_line += _circuits[i][j].box_name+"  ";
		}
		
		log( _line );
	}
	
	return 0;
}

function day08_part2( input ) {
	
	return 0;
}