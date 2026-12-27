module sdl.mouse;

public import binding.sdl.mouse;

import raw = binding.sdl.mouse;
import util.util;

//mixin(generate_enum_flags!(SDL_MouseButtonFlags)());

enum SDL_MouseButtonFlags : raw.SDL_MouseButtonFlags
{
	none = 0,
	left = (1u << 0),
	middle  = (1u << 1),
	right = (1u << 2),
	x1 = (1u << 3),
	x2 = (1u << 4),
}

unittest
{
	import std.stdio;

	//SDL_MouseButtonFlags.writeln;
}
