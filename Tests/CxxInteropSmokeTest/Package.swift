// swift-tools-version:6.0

import PackageDescription

/// A Swift executable calling, through C++ interop, C++ code that uses LLVM's C++ and C APIs.
let package = Package(
  name: "CxxInteropSmokeTest",
  platforms: [.macOS(.v15)],
  targets: [
    .executableTarget(
      name: "Smoke",
      dependencies: ["Bridge"],
      swiftSettings: [.interoperabilityMode(.Cxx)]),

    // C++ code that exposes a header Swift can import without seeing LLVM's headers.
    .target(name: "Bridge", dependencies: ["CLLVM"]),

    // LLVM's compiler and linker flags, from the llvm.pc file installed by the action.
    .systemLibrary(name: "CLLVM", pkgConfig: "llvm"),
  ],
  cxxLanguageStandard: .cxx17)
