module sdl.audio;

public import binding.sdl.audio;
//public import binding.sdl.audio;
import util.util;

import raw = binding.sdl.audio;

mixin(generate_enum_member!(raw.SDL_AudioFormat)("SDL_AUDIO_"));

unittest
{
	//import std.stdio;

	//generate_enum_member!(raw.SDL_AudioFormat)("SDL_AUDIO_", "SDL_AudioFormat").writeln;
}
