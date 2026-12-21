#include "Bridge.h"

#include <llvm-c/Core.h>
#include <llvm/ADT/StringRef.h>
#include <llvm/Config/llvm-config.h>

std::string bridge::headerVersion() {
  return LLVM_VERSION_STRING;
}

std::string bridge::libraryVersion() {
  unsigned major, minor, patch;
  LLVMGetVersion(&major, &minor, &patch);
  return std::to_string(major) + "." + std::to_string(minor) + "." + std::to_string(patch);
}

std::string bridge::upper(const std::string& s) {
  return llvm::StringRef(s).upper();
}
