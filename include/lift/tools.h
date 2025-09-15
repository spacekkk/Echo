#pragma once
#include "lift/llvm_common.h"

#include <map>
#include <regex>
#include <string>
#include <ostream>
#include <sstream>
#include <iostream>
#include <unordered_map>

#include <pybind11/pybind11.h>
#include <pybind11/stl.h>

namespace py = pybind11;

using namespace std;
using namespace llvm;

namespace lift {

class LiftTools {
private:
    LLVMContext context;
    SMDiagnostic err;
    unique_ptr<llvm::Module> mod;
    vector<Function*> functions;

    string func_string;
    PassBuilder PB;
    FunctionAnalysisManager FAM;
    LoopAnalysisManager LAM;
    CGSCCAnalysisManager CGAM;
    ModuleAnalysisManager MAM;

private:

public:
    LiftTools(string code) {
        unique_ptr<llvm::MemoryBuffer> buffer = llvm::MemoryBuffer::getMemBuffer(code);
        mod = llvm::parseAssembly(*buffer, err, context);
        func_string = code;

        if (mod != nullptr) {
          for (auto &F : *mod) {
            if (F.isDeclaration()) continue;
            functions.push_back(&F);
          }
          if (functions.size() != 1) throw runtime_error("Expect one non-intrinsic funcs");
        }

      // Set up analysis manager
      PB.registerModuleAnalyses(MAM);
      PB.registerFunctionAnalyses(FAM);
      PB.registerLoopAnalyses(LAM);
      PB.crossRegisterProxies(LAM, FAM, CGAM, MAM);
    }

    string get_string() {
        return func_string;
    }

    string gen_location();
}; 

PYBIND11_MODULE(lift_tools, m) {
    py::class_<LiftTools>(m, "LiftTools")
        .def(py::init<string>())
        .def("get_string", &LiftTools::get_string)
        .def("gen_location", &LiftTools::gen_location)
        ;
}
}