// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function day01_input( file ) {
	return input_array( file );
}

function day01_part1( input ) {
	var dial = 50,
		total = 0;
	
	
	for( var i = 0; i < array_length( input ); i++ ) {
		switch( string_char_at( input[i], 1 ) ) {
			case "L": dial -= real( string_digits( input[i] ) mod 100 ); break;
			case "R": dial += real( string_digits( input[i] ) mod 100 ); break;
		}
		
		dial = wrap( 0, 99, dial );
		if( dial == 0 ) total++;
	}
	
	return total;
}

function day01_part2( input ) {
	var dial = 50,
		total = 0,
		n;
	
	
	for( var i = 0; i < array_length( input ); i++ ) {
		
		/*var turns = real( string_digits( input[i] ) ),
			dir = ( string_char_at( input[i], 1 ) == "L" ) ? -1 : 1;
		
		while( turns > 0 ) {
			dial += dir;
			turns--;
			
			if( dial > 99 ) {
				dial = 0;
			} else if( dial < 0 ) {
				dial = 99;
			}
			
			if( dial == 0 ) total++;
		}*/
		var start_dial = dial;
		n = real( string_digits( input[i] ) );
		switch( string_char_at( input[i], 1 ) ) {
			case "L":
					total += n div 100;
					dial -= n mod 100; 
				break;
				
			case "R":
					total += n div 100;
					dial += n mod 100; 
				break;
		}
		
		if( dial < 0 || dial > 99 ) {
			total++;
		}
		
		dial = wrap( 0, 99, dial );
		
		log( string( start_dial ) + " turn " + input[i] + " = " + string( dial ) + "   (" + string(n div 100) + " full rotations)" );
	}
	
	return total;
}