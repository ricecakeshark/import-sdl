module sdl.gamepad;

public import binding.sdl.gamepad;

import raw = binding.sdl.gamepad;
import util.util;

mixin(generate_enum_member!(raw.SDL_GamepadAxis)("SDL_GAMEPAD_AXIS_"));
//mixin(generate_enum_member!(raw.SDL_GamepadCapSenseType)("SDL_GAMEPAD_CAPSENSE_"));
mixin(generate_enum_member!(raw.SDL_GamepadButton)("SDL_GAMEPAD_BUTTON_"));