function input_string(file){
	var _b = buffer_load(file);
	var _str = buffer_read(_b,buffer_string);
	buffer_delete(_b);
	return _str;
}

function input_array( file, type = type_string ) {
	return string_split( string_strip( input_string( file ), "\r" ), "\n", type );
}

function input_2d_array( file, type = type_string ) {
	var _array = string_split( string_strip( input_string( file ), "\r" ), "\n", type ),
		_str;
	for( var i = 0; i < array_length( _array ); i++ ) {
		_str = _array[i];
		_array[i] = [];
		for( var j = 1; j <= string_length( _str ); j++ ) {
			array_push( _array[i], string_char_at(_str, j) );
		}
	}
	
	return _array;
}
