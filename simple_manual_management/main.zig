const std = @import("std");

pub fn main() !void {
    const allocator = std.heap.page_allocator;

    const array = try allocator.alloc(u32, 5);

    for (array, 0..) |*item, index| {
        item.* = @intCast(index + 1);
    }

    for (array) |item| {
        std.debug.print("{} ", .{item});
    }

    std.debug.print("\n", .{});
}
