#pragma once

#include <string>

namespace bridge {

/// Returns the version of LLVM this code was compiled against.
std::string headerVersion();

/// Returns the version of the LLVM library this code is linked against.
std::string libraryVersion();

/// Returns `s` in upper case, using `llvm::StringRef::upper`.
std::string upper(const std::string& s);

}
