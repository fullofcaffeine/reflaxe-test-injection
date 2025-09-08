package testcompiler;

#if (macro || test_runtime)

import reflaxe.ReflectCompiler;

class CompilerInit {
    public static function Start() {
        #if !eval
        Sys.println("CompilerInit.Start can only be called from a macro context.");
        return;
        #end

        // Register our test compiler with injection function
        ReflectCompiler.AddCompiler(new TestCompiler(), {
            fileOutputExtension: ".test",
            outputDirDefineName: "test-output",
            fileOutputType: FilePerClass,
            targetCodeInjectionName: "__test__",  // Our custom injection function
            reservedVarNames: [],
            trackUsedTypes: true
        });
        
        trace("Test compiler initialized with __test__ injection");
    }
}

#end