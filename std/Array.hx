/**
 * Exact reproduction of GitHub issue #41
 * Testing @:runtime inline with injection in @:coreApi class
 */
@:coreApi
class Array<T> {
    public var length(default, null): Int;
    
    public function new(): Void {}
    
    // FAILS: inline with injection (even without @:runtime)
    // This will produce "Unknown identifier: __test__"
    public inline function map<S>(f: T -> S): Array<S> {
        return untyped __test__('Enum.map({0}, {1})', this, f);
    }
    
    // DOES NOT FAIL: Regular method with injection
    public function filter(f: T -> Bool): Array<T> {
        return untyped __test__('Enum.filter({0}, {1})', this, f);
    }
    
    // Required core Array methods (minimal implementation)
    public function push(x: T): Int { return 0; }
    public function pop(): Null<T> { return null; }
    public function shift(): Null<T> { return null; }
    public function unshift(x: T): Void {}
    public function slice(pos: Int, ?end: Int): Array<T> { return cast []; }
    public function sort(f: T -> T -> Int): Void {}
    public function splice(pos: Int, len: Int): Array<T> { return cast []; }
    public function concat(a: Array<T>): Array<T> { return cast []; }
    public function copy(): Array<T> { return cast []; }
    public function insert(pos: Int, x: T): Void {}
    public function remove(x: T): Bool { return false; }
    public function contains(x: T): Bool { return false; }
    public function indexOf(x: T, ?fromIndex: Int): Int { return -1; }
    public function lastIndexOf(x: T, ?fromIndex: Int): Int { return -1; }
    public function reverse(): Void {}
    public function toString(): String { return "[]"; }
    public function join(sep: String): String { return ""; }
    public function resize(len: Int): Void {}
    
    public inline function iterator(): haxe.iterators.ArrayIterator<T> {
        return new haxe.iterators.ArrayIterator(this);
    }
    
    public inline function keyValueIterator(): haxe.iterators.ArrayKeyValueIterator<T> {
        return new haxe.iterators.ArrayKeyValueIterator(this);
    }
}
