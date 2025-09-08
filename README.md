# Reflaxe Test: Inline Methods with Target Code Injection

This repository demonstrates a fundamental limitation in custom Reflaxe targets: **inline methods cannot use target code injection functions in @:coreApi classes**.

## The Issue

Custom Reflaxe targets (like Reflaxe.Elixir, Reflaxe.Go, etc.) define injection functions (e.g., `__elixir__()`, `__go__()`) for inserting target-language code. However, these functions cannot be used in inline methods because:

1. Inline methods are typed when the class is imported
2. Injection functions are registered AFTER the typing phase
3. This results in "Unknown identifier" errors

## Reproduction Steps

1. **Install dependencies**:
   ```bash
   npm install -g lix
   lix install haxe 4.3.7
   lix install gh:SomeRanDev/reflaxe
   ```

2. **Try to compile**:
   ```bash
   npx haxe build.hxml
   ```

3. **Observe the error**:
   ```
   std/Array.hx:13: characters 24-32 : Unknown identifier: __test__
   ```

## The Test Case

The `std/Array.hx` file contains:

```haxe
@:coreApi
class Array<T> {
    // FAILS: Inline method with injection
    public inline function map<S>(f: T -> S): Array<S> {
        return untyped __test__('Enum.map({0}, {1})', this, f);
    }
    
    // WORKS: Regular method with injection
    public function filter(f: T -> Bool): Array<T> {
        return untyped __test__('Enum.filter({0}, {1})', this, f);
    }
}
```

## Why This Matters

This limitation affects all custom Reflaxe targets that want to:
- Override Haxe's core types (Array, String, Map, etc.)
- Use efficient target-language implementations
- Maintain inline performance characteristics

## Comparison with Built-in Targets

Native Haxe targets like C++ and C# don't have this issue because:
- `__cpp__()` and `__cs__()` are built into the Haxe compiler
- They exist as "magic functions" during the typing phase
- Custom Reflaxe targets cannot add identifiers this early

## Potential Solutions

1. **Haxe Compiler Plugin**: Allow plugins to register identifiers early in compilation
2. **Reflaxe Enhancement**: Special handling for injection functions in @:coreApi classes
3. **Workaround**: Use regular (non-inline) methods and accept the performance overhead

## Related Issue

This reproduction is for: https://github.com/SomeRanDev/reflaxe/issues/41

## License

MIT
