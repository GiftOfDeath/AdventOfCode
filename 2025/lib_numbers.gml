function hexdec( hexstr ){
	hexstr = string_upper(hexstr);
	var _l = string_length(hexstr);

	var _p = 0, _chr, _dec = 0;
	for( var i = 1; i <= _l; i++ ) {
		_chr = string_byte_at(hexstr,i);
	
		if( _chr < 58 )
			_chr -= 48;
		else
			_chr -= 55;
	
		_dec += _chr*power(16,_p);
		_p++;
	}

	return _dec;
}

// Converts a binary string to a decimal number
function bindec(binstr) {
	var _dec = 0,
		_len = string_length(binstr);
		
	for( var i = 0; i < _len; i++ ) {
		if( string_char_at(binstr, i+1) == "1" ) {
			_dec += 1 << (_len-1-i);
		}
	}
	
	return _dec;
}

// converts an int to a binary string
function decbin(dec) {
	var _bin_str = "";
	while( dec > 0 ) {
		_bin_str = string( dec & 1 ) + _bin_str;
		dec = dec >> 1;
	}
	
	return _bin_str;
}

function wrap( wmin, wmax, n ) {
	var _range = wmax-wmin;
	if( wmin > n ) return n+_range+1;
	if( wmax < n ) return n-_range-1;
	
	return n;
}

function in_range( n, rmin, rmax, inclusive = true ) {
	if( inclusive ) {
		return ( n >= rmin && n <= rmax );
	}
	
	return ( n > rmin && n < rmax );
}

function digit_count( number ) {	
	var _n = 1;
	
	while( number div 10 != 0 ) {
		_n++;
		number = number div 10;
	}
	
	return _n;
}

function copy_n_rightmost_bits( number, count ) {
	var _mask = 1;
	
	for( var i = 0; i < count; i++ ) {
		_mask = (_mask << 1) + 1;
	}
	
	return number & _mask;
}

function is_prime( n ) {
	var _primes = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97];
	
	return array_contains( _primes, n );
}