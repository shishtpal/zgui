const std = @import("std");
const rl = @import("raylib");
const gui = @import("raygui");

pub fn main() !void {
    // Initialize window
    rl.initWindow(400, 200, "Counter App");
    defer rl.closeWindow();

    rl.setTargetFPS(60);

    var counter: i32 = 0;

    while (!rl.windowShouldClose()) {
        rl.beginDrawing();
        defer rl.endDrawing();

        rl.clearBackground(rl.Color.ray_white);

        // Draw a button
        if (gui.button(.{ .x = 150, .y = 80, .width = 100, .height = 40 }, "Increment")) {
            counter += 1;
        }

        // Draw counter text
        rl.drawText(
            std.fmt.allocPrintSentinel(std.heap.page_allocator, "Count: {}", .{counter}, 0) catch "Count error",
            160,
            140,
            20,
            rl.Color.black,
        );
    }
}
