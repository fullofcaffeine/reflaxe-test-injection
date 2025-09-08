package testcompiler;

#if (macro || test_runtime)

import reflaxe.BaseCompiler;
import reflaxe.DirectToStringCompiler;
import haxe.macro.Context;
import haxe.macro.Type;

/**
 * Minimal test compiler to reproduce @:runtime inline issue
 */
class TestCompiler extends DirectToStringCompiler {
    public function new() {
        super();
    }

    public function compileClassImpl(c: ClassType, varFields: Array<ClassVarData>, funcFields: Array<ClassFuncData>): Null<String> {
        var result = 'class ${c.name} {\n';
        
        for (func in funcFields) {
            result += '  function ${func.field.name}() {\n';
            if (func.expr != null) {
                result += '    // Function body would be compiled here\n';
            }
            result += '  }\n';
        }
        
        result += '}\n';
        return result;
    }

    public function compileExpressionImpl(expr: TypedExpr, topLevel: Bool): Null<String> {
        return switch(expr.expr) {
            case TCall(e, el): {
                // Check if this is our injection function
                switch(e.expr) {
                    case TIdent("__test__"): {
                        // This would handle the injection
                        return "/* injected code */";
                    }
                    case _: "/* regular call */";
                }
            }
            case _: "/* other expression */";
        }
    }

    public function compileModuleTypeImpl(m: ModuleType): Null<String> {
        return switch(m) {
            case TClassDecl(c): compileClass(c.get());
            case _: null;
        }
    }
}

#end