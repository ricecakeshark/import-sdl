# ImportC-sdl

## Overview

the project is abandoned.  
try to import SDL3 's header files with importC,
but there is duplicate COMDAT issue.

## Lisence

Mozilla Public License Version 2.0

## Usage

copy-paste SDL's '.../include/...' into external 
* SDL 3.0
* SDL_image
* SDL_mixer 
* SDL_ttf

need files examples is... '.../external/SDL3-3.4.22/include/SDL3/*.h'

dub.sdl
```SDL
dependency "importc-sdl" version="~>0.1.0"
```

dub.json
```JSON
"dependencies":{
	"import-sdl":"~>0.1.0"
}
```

import in D
```Dlang
import sdl;
```

## Copyright

Copyrights RiceShark. All Rights reserved.
