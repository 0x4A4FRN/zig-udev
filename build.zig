const std = @import("std");

pub fn build(b: *std.Build) void {
    _ = b.addModule("udev", .{
        .root_source_file = b.path("udev.zig"),
    });

    const tests = b.addTest(.{
        .root_source_file = b.path("udev.zig"),
    });
    tests.linkSystemLibrary("libudev");

    var test_step = b.step("test", "Run unit tests");
    const run_tests = b.addRunArtifact(tests);
    test_step.dependOn(&run_tests.step);
}
