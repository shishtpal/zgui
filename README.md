# ZGUI - Zig GUI Application

A simple GUI application built with [Zig](https://ziglang.org/) using [raylib](https://www.raylib.com/) and [raygui](https://github.com/raysan5/raygui) for cross-platform desktop graphics.

## Features

- Contact Us form with Name, Email, and Message fields
- Console logging of submitted form data
- Clean, minimal GUI interface

## Requirements

- [Zig 0.16.0-dev](https://ziglang.org/download/) or later
- Windows, Linux, or macOS

## Build & Run

```bash
# Build and run
zig build run

# Build only
zig build

# Run tests
zig build test
```

## Project Structure

```
zgui/
├── build.zig          # Build configuration
├── build.zig.zon      # Package manifest
├── src/
│   └── main.zig       # Application entry point
├── zig-pkg/           # Dependencies (auto-downloaded)
└── zig-out/           # Build output
```

## Dependencies

- [raylib-zig](https://github.com/raylib-zig/raylib-zig) - Zig bindings for raylib

## Usage

1. Run the application with `zig build run`
2. Click on input fields to enter text
3. Click "Submit" to log form data to console
4. Close the window to exit

## Notes

This project uses the `devel` branch of raylib-zig with patches for Zig 0.16 compatibility. The following API adjustments were made:

- Color constants are accessed via `rl.Color.ray_white`, `rl.Color.black`, etc.
- GUI functions use snake_case: `gui.button()`, `gui.textBox()`, `gui.label()`
- String formatting uses `std.fmt.allocPrintSentinel()` with sentinel value `0`

## License

MIT
