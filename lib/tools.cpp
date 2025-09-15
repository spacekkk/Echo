#include "lift/tools.h"
#include "lift/llvm_common.h"

using namespace std;
using namespace llvm;

namespace lift {
  string LiftTools::gen_location() {
    if (functions.empty()) return "Empty";
    Module *OrigM = functions.front()->getParent();
    // === 1) Clone the original Module so we do NOT modify the original ===
    ValueToValueMapTy VMap;
    std::unique_ptr<Module> NewM = CloneModule(*OrigM, VMap);
    // Add module flags required for emitting DWARF debug info
    NewM->addModuleFlag(Module::Warning, "Debug Info Version", DEBUG_METADATA_VERSION);
    NewM->addModuleFlag(Module::Warning, "Dwarf Version", 4);
    // Create a DIBuilder to populate debug info metadata
    DIBuilder DIB(*NewM);
    // Treat this module as if it were compiled from a "synthetic.c" file
    auto DIF = DIB.createFile("synthetic.c", ".");
    auto CU  = DIB.createCompileUnit(
        dwarf::DW_LANG_C99,  // Pretend the source is C99
        DIF,                 // Associated file
        "LiftTools/gen_location", // Producer string
        /*isOptimized=*/false,
        /*Flags=*/"",
        /*RuntimeVer=*/0);

    // === 2) Iterate over all functions and assign DebugLoc to every instruction ===
    for (Function &F : *NewM) {
      if (F.isDeclaration()) continue; // Skip declarations

      // Create a DISubprogram for this function, and attach it to the function
      auto SubTy = DIB.createSubroutineType(DIB.getOrCreateTypeArray({}));
      auto SP = DIB.createFunction(
          DIF,                   // Scope (file)
          F.getName(),           // Function name
          F.getName(),           // Linkage name
          DIF,                   // File
          /*LineNo=*/1,          // Pretend it starts at line 1
          SubTy,                 // Function type
          /*ScopeLine=*/1,
          DINode::FlagZero,
          DISubprogram::SPFlagDefinition);
      F.setSubprogram(SP);

      // Instruction and basic-block counters for synthetic line/column
      unsigned bbIdx   = 0;
      unsigned instIdx = 0;

      for (BasicBlock &BB : F) {
        ++bbIdx; // Column number = basic block index
        for (Instruction &I : BB) {
          ++instIdx; // Line number = instruction index within function

          // Create a synthetic DILocation for this instruction
          auto *Loc = DILocation::get(NewM->getContext(),
                                      /*Line=*/instIdx,
                                      /*Column=*/bbIdx,
                                      SP);
          I.setDebugLoc(DebugLoc(Loc)); // Attach DebugLoc
        }
      }
    }
    // Finalize the DIBuilder so that all debug info metadata is fully emitted
    DIB.finalize();
    // === 3) Print the entire cloned Module (with debug info) into a string ===
    std::string out;
    raw_string_ostream OS(out);
    NewM->print(OS, nullptr);  // Print the whole Module (not just functions)
    OS.flush();
    // Return the IR string with synthetic debug locations
    return out;
  }

}
