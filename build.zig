//! Builds the site with hyde, the version pinned in build.zig.zon:
//!
//!   zig build                         build the site into _site (and hyde
//!                                     into zig-out/bin)
//!   zig build serve -- --livereload   serve it, rebuilding on changes
//!   zig build check                   fail if any internal link is broken
//!
//! Arguments after `--` go to hyde (see `zig build hyde -- --help`).
const std = @import("std");

pub fn build(b: *std.Build) void {
    const hyde = b.dependency("hyde", .{
        // The host's OS and architecture, but a baseline CPU rather than the
        // host's exact model, so CI runners with different CPUs share the
        // cached build.
        .target = b.resolveTargetQuery(.{ .cpu_model = .baseline }),
        .optimize = .ReleaseSafe,
    }).artifact("hyde");

    // zig-out/bin/hyde, which CI caches.
    b.installArtifact(hyde);

    const site = runHyde(b, hyde, "build");
    b.default_step.dependOn(&site.step);
    b.step("site", "Build the site into _site").dependOn(&site.step);

    const serve = runHyde(b, hyde, "serve");
    b.step("serve", "Serve the site and rebuild it on changes").dependOn(&serve.step);

    const check = runHyde(b, hyde, "check");
    b.step("check", "Check the site for broken links").dependOn(&check.step);

    const run = runHyde(b, hyde, null);
    b.step("hyde", "Run hyde with the arguments after --").dependOn(&run.step);
}

fn runHyde(b: *std.Build, hyde: *std.Build.Step.Compile, command: ?[]const u8) *std.Build.Step.Run {
    const run = b.addRunArtifact(hyde);
    if (command) |c| run.addArg(c);
    run.addPassthruArgs();
    run.setCwd(b.path("."));
    // Always run: the build can't see which site files hyde reads.
    run.has_side_effects = true;
    return run;
}
