# AGENTS.md

Project context for AI coding assistants working on this codebase.

## Project Overview

ZGUI is a Zig desktop GUI application using raylib and raygui. It currently implements a contact form that logs submissions to the console.

## Tech Stack

- **Language**: Zig 0.16.0-dev
- **GUI Framework**: raylib 5.6 + raygui
- **Bindings**: raylib-zig (devel branch)

## Build Commands

```bash
zig build          # Build the project
zig build run      # Build and run
zig build test     # Run tests
```

## Architecture

```
src/main.zig       # Main application with GUI loop
build.zig          # Build configuration, links raylib
build.zig.zon      # Dependency manifest
```

## Zig 0.16 API Compatibility Notes

This project uses Zig 0.16.0-dev which has breaking API changes from earlier versions. Key changes applied to dependencies:

### raylib build.zig fixes:
- `std.mem.trimLeft` → `std.mem.trimStart`
- `std.process.getEnvVarOwned` → removed (use empty string fallback)
- `raylib.addIncludePath()` → `raylib.root_module.addIncludePath()`
- Examples build disabled (incompatible with new I/O API)

### Application code patterns:
- Colors: `rl.Color.ray_white`, `rl.Color.black` (inside Color struct)
- GUI functions: snake_case naming (`gui.button()`, `gui.textBox()`)
- Null-terminated strings: `std.fmt.allocPrintSentinel(alloc, fmt, args, 0)`
- Return values from GUI functions must be discarded: `_ = gui.label(...)`

## raygui Widget Usage

```zig
// Text input - returns true when clicked (toggle edit mode)
if (gui.textBox(bounds, &buffer, buffer_size, edit_mode)) {
    edit_mode = !edit_mode;
}

// Button - returns true when clicked
if (gui.button(bounds, "Label")) {
    // handle click
}

// Label - discard return value
_ = gui.label(bounds, "Text");
```

## Common Tasks

### Adding a new input field:
1. Create a buffer: `var buffer: [SIZE:0]u8 = [_:0]u8{0} ** SIZE;`
2. Track edit state: `var editing: bool = false;`
3. Add textBox widget in the draw loop
4. Handle mutual exclusion with other fields

### Adding a new window:
1. Create new file in `src/`
2. Add executable in `build.zig` following the existing pattern
3. Import raylib and raygui modules

## Dependencies Location

Dependencies are downloaded to `zig-pkg/` directory. The raylib build file has been patched for Zig 0.16 compatibility.
