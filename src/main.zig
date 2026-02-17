const std = @import("std");
const rl = @import("raylib");
const gui = @import("raygui");

pub fn main() !void {
    // Initialize window
    rl.initWindow(500, 400, "Contact Us Form");
    defer rl.closeWindow();

    rl.setTargetFPS(60);

    // Input buffers
    var name_buffer: [64:0]u8 = [_:0]u8{0} ** 64;
    var email_buffer: [128:0]u8 = [_:0]u8{0} ** 128;
    var message_buffer: [256:0]u8 = [_:0]u8{0} ** 256;

    // Track which field is being edited
    var name_editing: bool = false;
    var email_editing: bool = false;
    var message_editing: bool = false;

    while (!rl.windowShouldClose()) {
        rl.beginDrawing();
        defer rl.endDrawing();

        rl.clearBackground(rl.Color.ray_white);

        // Title
        _ = gui.label(.{ .x = 190, .y = 20, .width = 120, .height = 30 }, "Contact Us");

        // Name field
        _ = gui.label(.{ .x = 50, .y = 70, .width = 80, .height = 30 }, "Name:");
        if (gui.textBox(.{ .x = 140, .y = 70, .width = 300, .height = 30 }, &name_buffer, 64, name_editing)) {
            name_editing = !name_editing;
            // Deselect others when this is selected
            if (name_editing) {
                email_editing = false;
                message_editing = false;
            }
        }

        // Email field
        _ = gui.label(.{ .x = 50, .y = 120, .width = 80, .height = 30 }, "Email:");
        if (gui.textBox(.{ .x = 140, .y = 120, .width = 300, .height = 30 }, &email_buffer, 128, email_editing)) {
            email_editing = !email_editing;
            if (email_editing) {
                name_editing = false;
                message_editing = false;
            }
        }

        // Message field (multi-line text box)
        _ = gui.label(.{ .x = 50, .y = 170, .width = 80, .height = 30 }, "Message:");
        if (gui.textBox(.{ .x = 140, .y = 170, .width = 300, .height = 120 }, &message_buffer, 256, message_editing)) {
            message_editing = !message_editing;
            if (message_editing) {
                name_editing = false;
                email_editing = false;
            }
        }

        // Submit button
        if (gui.button(.{ .x = 190, .y = 320, .width = 120, .height = 40 }, "Submit")) {
            // Log the form data to console
            std.log.info("=== Contact Form Submitted ===", .{});
            std.log.info("Name: {s}", .{&name_buffer});
            std.log.info("Email: {s}", .{&email_buffer});
            std.log.info("Message: {s}", .{&message_buffer});
            std.log.info("===============================", .{});

            // Clear the form after submission
            name_buffer = [_:0]u8{0} ** 64;
            email_buffer = [_:0]u8{0} ** 128;
            message_buffer = [_:0]u8{0} ** 256;
        }
    }
}
