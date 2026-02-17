# Raylib-Zig Zig 0.16 Compatibility Patch

This document explains the changes required to make raylib-zig (devel branch) compatible with Zig 0.16.0-dev.

## Background

Zig 0.16 introduced several breaking API changes that affect the raylib-zig build script. The raylib-zig `devel` branch hasn't been updated for these changes yet (as of Feb 2026).

## Files Modified

Only one file needs to be modified:
```
zig-pkg/raylib-5.6.0-dev-<hash>/build.zig
```

## Changes Summary

### 1. `std.mem.trimLeft` → `std.mem.trimStart`

**Line ~109 and ~111**

The `trimLeft` function was renamed to `trimStart` in Zig 0.16.

**Before:**
```zig
var flag = std.mem.trimLeft(u8, line, " \t");
flag = std.mem.trimLeft(u8, flag, " \t");
```

**After:**
```zig
var flag = std.mem.trimStart(u8, line, " \t");
flag = std.mem.trimStart(u8, flag, " \t");
```

---

### 2. `std.process.getEnvVarOwned` Removed

**Line ~451**

The `getEnvVarOwned` function was removed. The new environment variable API in Zig 0.16 uses `std.process.Environ.Map` which requires more complex setup. For the build script, we can simply use an empty string fallback.

**Before:**
```zig
.android_ndk = b.option([]const u8, "android_ndk", "specify path to android ndk")
    orelse std.process.getEnvVarOwned(b.allocator, "ANDROID_NDK_HOME") catch "",
```

**After:**
```zig
.android_ndk = b.option([]const u8, "android_ndk", "specify path to android ndk")
    orelse "",
```

---

### 3. `addIncludePath` Moved to `root_module`

**Line ~196 and ~227**

In Zig 0.16, include paths and other compilation settings are now added to the module, not directly to the compile step.

**Before:**
```zig
raylib.addIncludePath(b.path("src/external/glfw/include"));
raylib.addIncludePath(b.path("src/platforms"));
```

**After:**
```zig
raylib.root_module.addIncludePath(b.path("src/external/glfw/include"));
raylib.root_module.addIncludePath(b.path("src/platforms"));
```

---

### 4. Examples Build Disabled

**Line ~506-514**

The `addExamples` function uses `std.fs.cwd()` which was moved to `std.Io.Dir.cwd()` with a completely different API signature. Since examples are not needed for the main library, we disable them.

**Before:**
```zig
const examples = b.step("examples", "Build/Install all examples");
examples.dependOn(try addExamples("audio", b, target, optimize, lib));
examples.dependOn(try addExamples("core", b, target, optimize, lib));
// ... more examples
```

**After:**
```zig
// Examples disabled - not compatible with Zig 0.16 I/O API changes
```

---

## How to Apply the Patch

### Option A: Using Git Patch

```bash
cd zig-pkg/raylib-5.6.0-dev-whq8uL592gQ782dF95oci4S61qrNVYK3MhpUpNwFgZ1J
git apply ../../../patches/raylib-zig-0.16-compat.patch
```

### Option B: Manual Edit

Open `zig-pkg/raylib-5.6.0-dev-<hash>/build.zig` and make the following changes:

1. **Replace all occurrences** of `std.mem.trimLeft` with `std.mem.trimStart` (2 occurrences)

2. **Replace line 451** - Remove `std.process.getEnvVarOwned` call:
   ```zig
   .android_ndk = b.option([]const u8, "android_ndk", "specify path to android ndk") orelse "",
   ```

3. **Replace line 196** - Add `root_module`:
   ```zig
   raylib.root_module.addIncludePath(b.path("src/external/glfw/include"));
   ```

4. **Replace line 227** - Add `root_module`:
   ```zig
   raylib.root_module.addIncludePath(b.path("src/platforms"));
   ```

5. **Comment out lines 506-514** - Disable examples:
   ```zig
   // Examples disabled - not compatible with Zig 0.16 I/O API changes
   ```

---

## Verification

After applying changes, build should succeed:
```bash
zig build
```

---

## Related Issues

- raylib-zig GitHub: https://github.com/raylib-zig/raylib-zig
- Zig 0.16 changelog: Check Zig releases for API changes

---

## Future Updates

When raylib-zig releases a Zig 0.16 compatible version:
1. Update `build.zig.zon` to use the new version
2. Remove this patch
3. Delete the `patches/` directory
